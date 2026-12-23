# MenuState.cpp#14947 staged merge (no credit)

These files have no match credit. They record the staged merge of the
MenuState.cpp legacy units into one `tu-menu-state` unit (`miami_tu_v1`). A
partial TU unit cannot be committed: check_repository refuses every legacy
selection left in a TU that has a TU unit. The work stays here until every
verified function builds in the one unit.

## Flag set

The flag experiment compiled each of the 79 legacy sources unchanged under
several flag sets and diffed them as objects (relocation fields ignored, no
credit). Use the standard set plus `-fno-rtti`:

- Retail Menus vtables hold 0 in the typeinfo slot, so the unit must be built
  with -fno-rtti.
- Under -fno-rtti, 217 of the 218 functions match.
  `Menus::ServiceMissions::GotFocus` matches once `int count;` is declared
  before `int index;`.
- `-fno-short-enums` changes nothing.

## Files

- `MenuStateStage1.cpp` and `tu-menu-state-stage1.json` (stage 1):
  - The source carries the full MenuFX::State / MenuState / Menus::* class
    hierarchy, with virtual slots copied from the retail vtables at
    .data.rel.ro 0x6502a0-0x650c90. In each class, the virtual that serves as
    its key function in the unit is declared first.
  - The unit selects 85 functions and emits 22 strong vtables, which are its
    `comdat_referrers`.
  - `python <pool>/tools/tryunit.py <worktree> tu-menu-state ui-menu-state-stubs menus-dtors-part2 menus-dtors-part4 menus-dtors-part5`
    gave rc=0: 85 EXACT in tu-menu-state, with the trimmed legacy units
    (6, 2, 4 and 2 EXACT) still passing.
  - Edits needed in those legacy units:
    - Drop `__attribute__((used))` from the destructors the TU absorbed.
    - Drop those destructors' D2 entries from `discarded_definitions`.
    - Drop external vtables that are no longer referenced.
    - Remove the absorbed hooks from MenuStateStubs.cpp.
- `MenuState.cpp` (stage 2 draft):
  - Adds the constructors (MenuState and every Menus class), the Splash,
    Minisave, CopBribe and CarRepair weak vtables, and the
    Infos/Options/Services GotFocus functions (the menu-focus-family profile;
    `build.py` lets a TU unit own them).
  - Object-only diff: all 182 emitted symbols (154 functions, 28 vtables)
    match. This was measured before `MenuState::~MenuState` was added. There
    is no linked tryunit run of stage 2.
  - It also adds `MenuState::~MenuState`, which emits the MenuFX::State
    vtable and its weak hooks. Two problems remain there:
    - `MenuState::~MenuState` (D1/D2, an open function) differs by 3 bytes:
      the inlined `gameswf::array<int>` destructor's loop guard is `beq` here
      but `bge` in retail, and retail reloads elements through the array's
      `this`.
    - `MenuFX::State::~State` D0 (verified) must call D1 (18 bytes), yet
      `~State` must still inline into `~MenuState`. At -finline-limit 80 or
      below neither inlines; at 84 or above both do.

## Still in legacy units

64 verified functions are not yet in the draft, mostly the larger
GotFocus/Notify/Update/OnFSCommand bodies, OptionGameSettings,
InfoAbout/OptionLanguage destructors, and the Android helpers in
android-platform-stubs / android-jni-forwarders / launch-twitter. The named
string arrays (`.rodata.<name>` under -fdata-sections) will need local_rodata
rows when the ctor units are absorbed.
