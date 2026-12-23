# SaveGame::MiniSaveLoad (0x2cb650, 124 B), nonmatching

Source: `SaveGameMiniSaveLoad.cpp`, which also contains the matched
MiniSaveSave (now in unit `tu-save-game`, src/game/persistence/SaveGame.cpp).
- Globals: `minisave` (GOT 0x675a4c) and `Player::s_player`.

Best result (local opcode diff only; the harness was not run): 51 against
51 instructions, with a 2-line diff. Before the
`Mission::startSilent(minisave.missionState)` call, retail loads the
argument (`ldr r1, [r4, #40]`) before `this` (`ldr r0, [r4, #36]`); we load
them in the opposite order.

Needed to reach this point:
- `Player::eContext` must be int-sized, so that -1 is passed rather than
  255;
- the -1 stores written as a chain:
  `mission->unknown24 = mission->unknown124 = -1`.

Tried, without effect:
- a mission pointer local;
- a state local;
- `startSilent(mission->state)`;
- `-f[no-]schedule-insns`.
