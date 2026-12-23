# NPC::NPC() C2 0x3269fc / C1 0x3269ac (80 B each): nonmatching

Source: [NPCConstructor.cpp](NPCConstructor.cpp). Use the base GOT flags.
No unit exists in config.

The layout matches retail:
- Character base: 976 B.
- IEventListener at +0x3d0.
- 102 primary vtable slots, which gives the secondary vptr at
  `_ZTV3NPC` + 0x1a8.
- Fields +0x6fc = 0, +0x708 = false, +0x70c = -1, +0x710 = -1.

Same size (35 instructions); 12 diff lines. All of them are instruction
scheduling of the two vptr stores:
- Retail computes and stores the primary vptr (`_ZTV3NPC + 8`) right after
  the GOT load, sets `r0 = this` early, and only then derives the secondary
  vptr from r3.
- Ours keeps a copy of the vtable base in r1 and stores the primary vptr
  last.

Tried:
- body assignments in member order
- an initializer list (same 12 lines)
- two other assignment orders (24 and 18 lines)
- a virtual destructor in IEventListener (12 lines)
- `-fno-schedule-insns` (12 lines) and `-fno-schedule-insns2` (18 lines)

Next hypothesis: the stores may depend on the true base list. NPC may have
another empty base, or Character's ctor may be inlined partly. Check the WCH
NPC.h base list together with the 102-slot vtable.

## Diagnosis, round 20 (2026-12-24, r20-regs2): cause found, nothing compiled

This note and its source come from the misc-2 worker. The attempt count stays at 6 or more (used up).

**Difference.** 35 of 35 instructions, 12 diff lines, all from the order of the two vptr stores.

**Cause.** The saved view derives NPC from Character *and* IEventListener. The implicit inline
IEventListener constructor then writes its own vptr at +0x3d0 inside `NPC::NPC`. That dead store is
removed only at RTL level, but the constant 976 it needed is already set up before the load of
`_ZTV3NPC`, so CSE keeps the vtable base in r1 and sched2 puts the primary store last. In
`src/game/ai/NPC.cpp` the receiver base belongs to Character (`class Character : public
CharacterBase, public IEventReceiver`) and NPC derives from Character alone. Character's constructor
is external, so NPC never writes the base's vptr and only rewrites both vptrs with its own table.

**Evidence.** Two snippets with unrelated classes. A leaf class that adds the second base itself gives
the saved form's wrong order exactly. A leaf class whose *middle* class has the second base gives
retail's order exactly: `adds r0,r4; ldr r3; adds r2,r3; adds r2,#8; str r2,[r4]; movs r2; lsls;
adds r3; str r3,[r4,r2]`.

**Proposed form (not compiled), in `src/game/ai/NPC.cpp`:** declare `Character();` and `NPC();`, split
`unobserved708[4]` into `bool unknown708; unsigned char unobserved709[3];`, give the unit the external
`_ZN9CharacterC2Ev` (0x312b28), and add after the destructor:

    NPC::NPC()
    {
        state = 0;          // +0x6fc
        unknown708 = false; // +0x708
        soundId = -1;       // +0x70c
        soundHandle = -1;   // +0x710
    }

**Prediction.** Both constructors equal at 80 bytes. Every difference is covered. Confidence about 95%.
