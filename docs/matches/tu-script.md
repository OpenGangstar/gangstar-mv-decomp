# tu-script: Script.cpp

TU unit for `Script.cpp` (file symbol 6563, Game/Scripts), source
`src/game/scripting/Script.cpp`.

24 of 26 selectable functions, 1,020 bytes:

- 13 functions (322 bytes) already verified on main. They come from script-accessors,
  script-destructor, script-peek-command, script-reset and script-set-state (absorbed whole),
  plus `addCommand`, `ended`, `lock`, `freeze` and `run`, trimmed from
  script-state-forwarders.
- 11 functions (698 bytes) of unintegrated pool work:
  - by the misc-1 worker (units script-command-flow, script-playback, script-rewind and
    script-manager-cutscene): `nextCommand`, `suspend`, `resume`, `rewind`, `rewindTo`,
    `playScript`, `setUpCheats`, `getMissionID`, `finalize`;
  - by the legacy-a worker (script-constructors): the C1/C2 constructors.

Open: `update` (208 bytes, checkpoint by the combat worker) and `findObject` (508 bytes).
`_GLOBAL__I_` (68 bytes) is matched; the TU needs `-fno-data-sections` for it.

Notes:

- Field names are unified: capacity +0, count +4, current +8, type +12, commands +16,
  target +20, state +24, parent +28, context +32.
- The ARM EABI toolchain uses short enums, so each enum is forced to word size.
- The constructor's source path is in this TU's .rodata (`.rodata.str1.4` local_rodata).
- Flags: the Vehicle.cpp TU set.

Verification: `tryunit tu-script script-state-forwarders` prints EXACT for all 26 symbols,
rc=0 (got-tools v3.7.5).
