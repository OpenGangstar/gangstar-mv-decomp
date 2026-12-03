# CWalkingHud::showSpyGauge verification

The first GCC 4.4.0 object and the normal default link reproduce every selected retail byte. Raw and linked objdiff scored 100% on both sides. Coordinator live-retail and retail-free replay reproduce the same exact object and linked ELF. Local recording, rebuild and regression tests pass; clean-clone and publication gates remain pending.

The game-only Thumb symbol `_ZN11CWalkingHud12showSpyGaugeEb` at Miami `0x2b7edd` has 60 selected bytes at SHA-256 `169a5ba2cbc6dd76ae4a5302e685faf519b6a780adaf723f3d9d2cdbad861ac1`. The complete target live memory matches the independently pinned retail ELF and the complete driving sibling symbol. Ghidra models 54 bytes over 27 executable instructions. The native Thumb mapping spans 56 bytes, including a `c046` alignment NOP at +54. One mask word, `0xfdffffff`, starts at +56 in the same selected extent. No selected byte is a trailing exterior pad.

## Native roles and layout

- The live target caller at `0x2c5d48` passes the manager's walking HUD at +8 and the original bool. The manager constructor independently allocates and installs its walking HUD at +8. The walking constructor writes the owner pointer at walking-object +16 and its flag words at +8 and +12.
- The actual manager loader installs the allocated `SpyGauge` at +176. The verified primary child vtables resolve hide at +12 and show at +16. Both computed sites are read back from live memory, with matching `BLX r3` at selected offsets +0x12 and +0x28. There are zero direct calls, caller GOT address calculations or selected relocation overlaps.
- The bool chooses the real virtual hide or show. Each branch reloads flags afterward and changes only bit `0x02000000`. The proposal reuses the matched walking HUD's compatible 64-bit flag representation, its actual partial receiver declarations, and the same operation order proven in the driving sibling. Complete original class definitions and original flag declaration remain unestablished. No receiver guard or synthetic helper is added.

## WCH provenance

The matched WCH function at Thumb `0x325951` also has 60 selected bytes. The exact source lead is `src/game/hud/CWalkingHud.cpp` line 80 at commit `69988911f45f44aa0abe5305ed57be7161e1d984`. WCH source, headers, match metadata and ELF are pinned. WCH live Ghidra was unavailable. The adapted source retains the MIT notice in `src/game/world/WCH-LICENSE.txt`.

## Original and normal proof

The original ELF SHA-256 is `5bb982e19557b0856354ba434baf2dd005a71543c12bdfe2e2b4ab9720d9f671` and the linked ELF SHA-256 is `58013d0ff07a68ed2bc6d2c409304994394a5ecaee5acb13c6d677df4a55cd41`. The normalized reference ELF SHA-256 is `eee46ba4fcf06519b840c97b9ad20ca485caf653dc8bfe2eb8866a2504960d32`. All seven linker, reference and objdiff commands completed on the first invocation with empty stdout and stderr. The original and normal link each have one nonempty allocated 60-byte section and no relocation tables. All four reference stages also preserve the complete selected extent. The in-symbol NOP and mask belong to the selected game bytes. No separate literal, dependency or complete-unit credit is proposed.

## Combined production live and replay

The batch verified the driving and walking SpyGauge functions and MenuFX GetCurrentState. The walking unit reproduced its pristine original and normal ELF in both modes with empty stderr. All 14 commands completed on their first top-level attempt, including two compiler version checks, six compiles and six links. The MenuFX replay compiler retained 1,815 stderr bytes from three recovered internal Cygwin fork events. The walking row accepts 60 selected game bytes for staging, with zero separate data, dependency and complete-unit credit.


## Full project gates

The 129-unit retail record and rebuild pass at 190 game functions,
19,562 code bytes and 256 data bytes. All 378 prior original, linked and
reference containers remain unchanged, and all nine new containers are
reproduced. The record retains three terminal Cygwin retries and the
rebuild four; each retry uses unchanged arguments and all diagnostics are
preserved. Both reports have SHA-256
`ca418c677d1ce9d463c04c8b85bc66e0b8f6c09d31aed57925477fd11138a799`.
All 600 regression tests pass in 23.809 seconds. Clean-clone and publication
gates remain separate.
