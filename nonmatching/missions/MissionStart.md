# Mission::start (0x2e544c, 384 bytes)

Status: nonmatching (register allocation only). Source is in MissionStart.cpp.

Best result: right size, every relocation matches, 11 non-relocation bytes
different. With an 8-byte SaveGame the frame matches (`sub sp,#36`, the
object at `sp+24`). A 12-byte SaveGame gives a 44-byte frame.

The only difference is a rotation of three high registers:

| Value | Retail | Ours |
|---|---|---|
| `duration` | sl | r9 |
| `resume` | r8 | sl |
| `CHudManager::s_hudManager` | r9 | r8 |

Retail also stores the known-zero `resume` register into `retrying`.

These gave identical bytes:

- splitting the `hud` declaration from its load
- copying `duration` into a local
- `retrying = resume` instead of `false`
