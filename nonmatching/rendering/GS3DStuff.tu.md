# GS3DStuff.cpp TU unit: blocked on extra vtables in a shared .data.rel.ro

> Resolved on got-tools v3.7.7: shared plain .data.rel.ro referrers (C2),
> foreign_comdats (B) and kept_weak (E) let tu-gs3dstuff pass tryunit with
> world-misc-accessors, character-state and hud-manager-show. The notes below
> record the blocked state before that.

Unit `tu-gs3dstuff` (src/game/rendering/GS3DStuff.cpp, TU `GS3DStuff.cpp`,
file symbol index 1076) replaces 46 legacy units and trims
world-misc-accessors (`SSegmentExt::AddTarget`). ui-2 claims it as `blocked`.

## State

All 121 selections were compiled as one object with the unit's flags. The
standard Miami set plus `-fno-rtti -fno-data-sections -fstack-protector
-fno-short-enums`. Every `.text` section is the retail size and equals retail
with relocated words masked (`tryunit --measure`: non_reloc_diff 0 for each).
The two executable stand-ins are the exceptions, as expected: the
`SCustomBatchCompileCallback::operator()` key-function stub and the
`insertSceneNodeOverflow` local extra. This is a masked comparison only. It is
not a tryunit EXACT and earns no credit.

`tryunit tu-gs3dstuff world-misc-accessors` stops at:

    generic GOT: _ZTV19CCustomBatchMeshExt: extra definition needs its own
    allocated section matching the retail type/mode

got-tools v3.7.6 (pool overlay) fails at the same point. Its item C still
requires a referrer to be the only symbol of its section.

## Why the flags cannot change

- `-fno-data-sections`: retail reaches the updateStreaming statics and their
  two guard variables, plus streamingUpdate's `frameCount`, through one .bss
  anchor (0x681500, 20 bytes). With `-fdata-sections` the guards get their own
  sections, and updateStreaming (196 against 184 bytes) and streamingUpdate
  stop matching.
- With `-fno-data-sections`, GCC puts the three keyed vtables in one plain
  `.data.rel.ro`, in retail order: `_ZTV27SCustomBatchCompileCallback` at +0,
  `_ZTV9GS3DStuff` at +0x18, `_ZTV19CCustomBatchMeshExt` at +0x70. Retail has
  them at 0x642798, 0x6427b0 and 0x642808. The classes are defined in reverse
  order to get this.

## What the unit needs from the tools

Extra vtables (and the `_ZTV9GS3DStuff` COMDAT referrer) placed by symbol
inside one shared `.data.rel.ro` under `-fno-data-sections`, beyond v3.7.6
item C. The `comdat_referrers` digests are zero placeholders until a build
can print the real ones.

## Other rule items in the unit

- `local_extras` stand-in at 0x293b75 (LOCAL `_M_insert_overflow` clone,
  86 bytes): not a game function in config/tu.tsv.
- Extras `_ZN6glitch5scene23ISegmentCompileCallbackD0Ev` (0x283b84),
  `...D1Ev` (0x282334) and `_ZTVN6glitch5scene23ISegmentCompileCallbackE`:
  foreign COMDATs, which v3.7.6 item B covers as `foreign_comdats`.
- Strings: `./cityparts.array` and the GS3DStuff.cpp path come before strings
  of the open FindAMesh and setPerformanceType (0x5b83cc..0x5b8413). They are
  named arrays in `.rodata._ZL13cityPartsFile` (0x5b8378) and
  `.rodata._ZL15gs3dStuffSource` (0x5b838c), using a section attribute,
  because `-fno-data-sections` would otherwise anchor them together and
  change loadCityDesc. The remaining literals are `.rodata.str1.4` at
  0x5b8414 (244 bytes).
- Left in their legacy units: `Character::isInAVehicle` (character-state) and
  `CHudManager::isAnyMessageDisplayed` (hud-manager-show), which are
  retail-WEAK copies whose only callers in this TU are unmatched;
  `StateMachine::pushState<GSMainMenu>` (its string sits at 0x5b76dc, in
  another TU's run; `extern template` here); and `pushState<GSBustedMenu>`.
- Unmatched TU functions (not selected): load,
  checkForDespawn, checkPickableProximity, CleanNode, FindAMesh,
  setPerformanceType, SCustomBatchCompileCallback::operator() and
  CreateStaticBodies.

## Static initializer and .bss (round 8)

The unit now selects `_GLOBAL__I_` (0x291020, 392 bytes) and defines the whole
.bss of the file, 0x681500 to 0x9ed66c. Every address, size and name comes from
the retail symbol table; the constructors and their order come from the listing.

- The function-local statics of `updateStreaming` and `streamingUpdate` come
  first because GCC now emits the initializer after those functions. It does so
  once the initializer contains inlined constructors (vectors, maps, the
  `s_batchMesh` pointer). With only the four header statics it is emitted first,
  which moved them ahead of the function statics.
- `load`'s statics (`sAlreadyLoaded`, `sStoryBuffer`) are reserved with two
  `used` placeholders, declared `foreign`, until `load` is selected.
- The map header must set `_M_parent` before `_M_color`. The other order gives
  392 bytes with the two stores swapped.
- 4 forms were compiled for the initializer; the fourth is exact.

## Update 2026-12-26

`CreateStaticBodies` is matched; see docs/matches/GS3DStuff-CreateStaticBodies-research.md. The list of unmatched
functions above is the state at the time of the merge.
