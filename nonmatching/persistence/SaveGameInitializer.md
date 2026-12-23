# SaveGame.cpp static initializer (0x2cbe88, 220 bytes)

Unit `tu-save-game`. Near match, not selected. `SaveGameInitializer.cpp` is the whole
`src/game/persistence/SaveGame.cpp` with the header statics and the globals of the file defined.
Build it with the flags of the unit, with `-fno-data-sections` in place of `-fdata-sections`.

Attempts: 1. The object has 220 bytes and the retail instructions, registers and literals. The only
differences are the offsets of the ten stores to `glitch::ps::vHalf` and the `gameloft::ai` tables:
each is 4 lower than in retail.

The cause is the order of `.bss`. Retail starts the block with `s_isEndGame` (1 byte, 0xaa53d8), and
`vHalf` follows at +4. GCC gives a static its place in the block when a function first uses it, and
the only function that uses `s_isEndGame` is `SaveGame::SampleAndSave` (0x2cb724), which is still
open. A `used` attribute keeps the variable but puts it after `vHalf`. The initializer should match
as it is here, without that attribute, once `SampleAndSave` is in the unit.

What the file shows:

- `s_carCollectibleSwitch` and `s_boatCollectibleSwitch` are `std::vector<bool, GameAllocator<bool>>`;
- `s_missionInterLockID` and `s_missionInterLockValue` are `std::vector<int, GameAllocator<int>>`;
- the default constructor of `minisave` clears the position and sets the rotation to (0, 0, 0, 1).
