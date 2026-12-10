# AchievementManager::updateRule

The original GCC 4.4.0 C3 object reproduces the full 104-byte Miami retail
span in one normal GNU shared link. The Thumb symbol is
`_ZN18AchievementManager10updateRuleEi` at `0x2cd139` with code at
`0x2cd138` and a literal pool beginning at byte 96. The linker map attributes
the entire executable file-backed span to the selected compiler section.
The linked span SHA-256 is
`f411b720613153e56feb625f6c5298c00fc3d2b0c20502f676318b992d764f31`.

## Compiler and link

The 1,364-byte C3 object's SHA-256 is
`6f7d7646cbaba07d44f74fae60869a1c248de3e4ea97d42fafbe22f6f2087bc0`.
Its 88 bytes outside four canonical REL words match retail.

| Offset | Original relocation | Verified linked identity |
| ---: | --- | --- |
| 30 | `R_ARM_THM_CALL` | `evaluateRule` at Thumb `0x2ccc51` |
| 78 | `R_ARM_THM_CALL` | `checkAchievement` at Thumb `0x2cd0f5` |
| 96 | `R_ARM_BASE_PREL` | GOT origin `0x673b88` |
| 100 | `R_ARM_GOT_BREL` | Slot `0x675760` and `s_rules` at `0xaa54a8` |

Both calls resolve directly. The rules pointer lives in original writable
zero-fill storage. The isolated link uses a typed absolute symbol for that
identity. The replay verified the complete 14,000-byte GOT and 3,656-byte
PLT, including 3,497 GOT relocations, 310 dynamic imports and 3,194 named GOT
joins. Its native proof receipt has SHA-256
`54a3a70c00ad32af917577a29843e94563fdf064e8bb57317b4b38176e90445e`.

Objdiff on the untouched raw object exited 1 with
`Unsupported ARM implicit relocation 25`. The raw score is `null`.
Separate byte-preserving views of the retail and linked spans scored 100% on
both sides. The normal linked ELF supplies the original-address proof.

## Source and observed ABI

The C3 source adapts WCH `Achievements.cpp` at
`69988911f45f44aa0abe5305ed57be7161e1d984`. The implementation evaluates the
indexed rule, samples its achievement count once, and reloads the mutable
begin pointer when iterating. Miami's partial rule view uses a 28-byte
record and an inline STLport-style vector size calculation. The observed
fields and method signatures leave the complete manager instance layout
unresolved. [WCH license](../../src/game/meta/WCH-LICENSE.txt)

The private compile used source SHA-256
`909ffc789ed683199ffadb9fcebf8ba54b1c44db5aaa40019c40499f8b4bdfb2`.
The tracked checkpoint normalizes one CRLF, removes one trailing blank line,
and has SHA-256
`3b0ccce0f9ec072bec460f8bd0d9e38405c85d16ece45b933fabc7ad00f52fdb`.
The production source preserves the method bodies and puts the partial
declaration in a header shared with the four existing recorder methods.
The private proof alone granted zero game, data or dependency credit.
[Preserved C3 checkpoint](../../nonmatching/meta/AchievementUpdateRule.md),
[Achievement stat-event recorders](Achievement-recorders.md)

## Installed production record

The full retail record passed with the shared header. The entire 1,364-byte
compiler object remains byte-identical to C3, SHA-256
`6f7d7646cbaba07d44f74fae60869a1c248de3e4ea97d42fafbe22f6f2087bc0`.
The entire ordinary linked ELF also remains unchanged at SHA-256
`d628c74dfc224affd111d251b09616d68d59f9fa0d72b7fb7d8c4ffa14630cad`.
Its selected 104 bytes match retail at the original address. The four
existing recorder methods retain their accepted twelve-byte bodies.

The canonical source has SHA-256
`1d8da97d952e60e9ed0199abb8eaf7c7287a1be636a46538d005cac82fc60e2d`;
the shared partial header has SHA-256
`9266307a473c9cbdfe6b8e2b0295587bc508b29830a9db7a7ac9f2bd5643a62b`.
All 147 predecessor unit definitions and evidence records are preserved.
The production rebuild produced the identical full report. A fresh
record-only replay forbade opening the retail image and verified this
function, BufferStream::Write and all four recorder methods in sixteen
successful native calls without retry. The full suite passed 642 tests
with no skips. Independent clone and exact-commit CI are separate
publication gates. No data, dependency or complete-unit credit follows
from the function or its GOT context.
