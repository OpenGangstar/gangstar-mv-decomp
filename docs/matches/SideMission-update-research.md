# SideMission::update(int) (0x2e3924, 804 B)

## Update 2026-12-25: matched

With both positions of the distance test written as temporaries the function matches: 804 bytes, linked bytes exact, in
`src/game/missions/SideMission.cpp` (`tu-side-mission`, now with `-fstack-protector`; all symbols exact). It was compiled once with
the user's permission. The sections below are the history from before the match; the saved source they name was removed.

General lesson: if retail stores a spill before it loads from a stack vector and our code loads first, the vector should be a
temporary and not a named local.

- Symbol: `_ZN11SideMission6updateEi`, Thumb entry 0x2e3925, 804 bytes
  (retail extent [0x2e3924, 0x2e3c48)).
- Source: `SideMissionUpdate.cpp` (prior C2, peer-approved
  `input_next_63/peer-side-update-c2`; only the license path in the header
  was changed). Adapted from pinned WCH `src/game/missions/SideMission.cpp`
  at 69988911f45f44aa0abe5305ed57be7161e1d984. The passenger-tracking
  prelude, the extra `Player` dispatch, `CHudManager::s_hudManager` and the
  achievement recorders before the reward test are Miami-only.
- Flags (GCC 4.4.0, android-ndk-r4b):
  `-O2 -march=armv5te -mthumb -fpic -ffunction-sections -fdata-sections
  -fno-rtti -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
  -mtune=xscale -fno-strict-aliasing -fstack-protector`
- External calls: updateTimer 0x2e3901, Character::turnToward 0x30d395,
  Message::setMessage(int,int,eText) 0x2bb435, Message::setMessage(const char*,int)
  0x2bb519, Application::GetInstance 0x282409, StringManager::getString 0x366971,
  ScriptManager::getInstance 0x308d89, unlockFrozenScripts 0x307831,
  AchievementManager::record{Taxi,Delivery,Ambulance}SideMission
  0x2cd46d/0x2cd455/0x2cd461, plus PLT sprintf, __aeabi_{fsub,fmul,fadd,f2d,d2f,
  i2f,fcmplt,fcmpgt}, sqrt, __stack_chk_fail (same entries as configured units).
- Reproduce: re-add the `sidemission-update` unit (source above, flags above) and run
  `python <pool>/tools/tryunit.py <worktree> sidemission-update --measure`.
  The function loads globals via the GOT, so only the diagnostic measure is
  available (no credit).

## Attempts (this worker, `--measure`, object vs retail, relocation fields excluded)

| # | Form | Size | Non-reloc diff bytes | First |
|---|------|------|----------------------|-------|
| prior C1 | explicit `previousReward` local | 800 vs 804 | 243 common-byte diffs | +0xaa |
| 1 (C2) | `reward += getMoneyReward()` (WCH line 316) | 804 = 804 | 8 | +0xaa |
| 2 | distance via inline `vector3d::getDistanceFrom` (Irrlicht form) | 804 | 8 | +0xaa |
| 3 | C2 without `-fno-strict-aliasing` | 804 | 49 | +0x80 |
| 4 | distance as anonymous expression (no named dx/dy/dz) | 804 | 8 | +0xaa |
| 5 | `(from - to).getLength()` via inline `operator-` | 804 | 8 | +0xaa |
| 6 (round 3) | positions read through an inline `Character::getPosition()` wrapper (the inline-accessor SSA hypothesis) | 804 | 8 | +0xaa |

The attempt budget (6) is used up. The checkpoint source is still C2.

C2 confirms the reward hypothesis: the old float at +16 is loaded before the
`getMoneyReward` dispatch, `i2f` result goes to r1 and the old reward to r0
before `fadd`, and the size gap closed (804 bytes, literal pool aligned, all
pool words and 7 switch entries in place).

## Remaining difference (8 bytes, two swapped instruction pairs)

```
        object                        retail
+0xaa   ldr  r1, [r3, #4]             str  r0, [sp, #12]
+0xac   str  r0, [sp, #12]            ldr  r1, [r3, #4]
+0xb8   ldr  r1, [r3, #8]             str  r0, [sp, #16]
+0xba   str  r0, [sp, #16]            ldr  r1, [r3, #8]
```

The spill of `dx` (and `dy`) after each `__aeabi_fsub` is scheduled after
the next `to.Y`/`to.Z` load in our object; retail keeps the spill first.
All three source forms of the distance (named locals, inline method,
anonymous expression, operator-) give the same bytes, so the choice is
made after reload (sched2), not by the tree form.

## Next hypothesis

sched2 may hoist the load above the spill only when alias analysis proves
the spill slot and `[r3,#4]` independent. Reload attaches the pseudo's
decl (MEM_EXPR) to a spill slot only for the decl's home pseudo, so the
retail spill was probably of a non-home pseudo (no MEM_EXPR, conservative
dependence). Look for a source form where the fsub result is a copy of a
user variable rather than its home pseudo — for example a position type
whose operator- returns through a non-inlined path, a `Position` taken
by value into an inline helper, or `from`/`to` held as references to
temporaries. A `-fdump-rtl-sched2` diagnostic compile through the harness
would confirm the dependence directly.

## Diagnosis r19-diag2 (saved form recompiled unchanged; no new form compiled)

The sched2 table confirms that the spill store (insn 50) and the next `to.Y` load (55) are independent and tied at
priority 242. The load has more dependents, so it goes first. The second pair (57 and 62) is the same case. Both
memory references carry a declaration (`%sfp` and `to`), which fits the idea above that GCC can tell them apart.
If the `to` operand were read through a pointer that GCC does not resolve to the local, the store would have to come
first. That is an inference from how the alias test works; the dump does not show it. No source form is known that
does this and keeps retail's stack copy of the position. There is no proposal.

Free recheck 2026-12-25 (not counted): SideMissionUpdate.cpp in today's tu-side-mission: 764/804, 572 differing bytes. The unit is built without `-fstack-protector`, which this form needs.

## Diagnosis r28-d1, 2026-12-25 (saved form recompiled unchanged: 8 bytes again; no new form compiled)

The spill store and the next load of `to` are independent in our sched2 table because `to` is a named local. In exact functions a spill store does
depend on the following load when the loaded vector is a compiler temporary. `Weapon::photo` shows both cases beside one store: store 109
(priority 682) has a dependence on `D.3849.Y` and none on the named `position.Y` (both 681). `NPC::requestToken`, written
`a->GetPosition().getDistanceFromSQ(b->GetPosition())`, has it on both loads and has retail's order. The dependence raises the store one above the loads.

This replaces the "Next hypothesis" above: the difference is in the loaded variable, not in the spill slot.

Form that matched: `actor->GetPosition().getDistanceFrom(npc->GetPosition()) < 5000.0f`, with both positions as temporaries.
In the merged unit it also needs `-fstack-protector`, the switch table in `.rodata` at 0x5bb848 and the format string at 0x5bb954.
Attempts used: 6.
