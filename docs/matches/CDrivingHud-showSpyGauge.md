# CDrivingHud::showSpyGauge verification

The first GCC 4.4.0 object and the normal default link reproduce every selected retail byte. Raw and linked objdiff scored 100% on both sides. Coordinator live-retail and retail-free replay also reproduce the same object and linked ELF. Local recording, rebuild and regression tests pass; clean-clone and publication gates remain pending.

The Miami Thumb symbol `_ZN11CDrivingHud12showSpyGaugeEb` at `0x2b4d79` selects 60 bytes, SHA-256 `169a5ba2cbc6dd76ae4a5302e685faf519b6a780adaf723f3d9d2cdbad861ac1`. Its extent contains 54 executable bytes, the two-byte in-symbol `c046` alignment NOP at +54, and the four-byte mask at +56. Thumb and data mappings start at offsets 0 and 56. No exterior padding is credited.

## Native HUD behavior and offsets

The incoming bool in r1 selects one of two calls on the borrowed gauge. Native driver offset 16 supplies the manager, and manager offset 176 supplies the `SpyGauge` created by the native 160-byte allocation and constructor in `CHudManager::load`. The live full loader memory and its executable rows independently confirm the installation. Ghidra's incoming caller window is the direct call from `CHudManager::showSpyGauge(bool)`.

The full live 124-byte `SpyGauge` and `HudElement` tables agree with their pinned retail relocation data. The child receiver is the primary address point +8. Slot +12 is `HudElement::hide` at Thumb `0x2b82e1`, and +16 is `HudElement::show` at `0x2b82f1`. The virtual prefix preserves the two destructor entries and `update(double)` before those slots. No runtime child layout beyond the confirmed receiver and slots is required. All three consumed class prefixes match the corresponding established partial declarations in the verified `CDrivingHud::show` implementation. Full original class definitions and an ODR-consistent shared SDK header remain unestablished.

The selected native hide branch calls through the receiver before clearing bit `0x02000000`. The show branch calls through its receiver before setting the same bit. Each branch rereads the low flag word at driver offset 8 after the virtual call. The candidate uses the ordinary 64-bit visibility field shared by verified driving HUD show and throttle implementations, applying only the low flag bit. It preserves the upper flags and does not speculate on the original field declaration or compiler scheduling. No extra guard or direct helper body is introduced.

## Pinned WCH lead

The same-symbol WCH Thumb target at `0x322fa1` also selects 60 bytes and is recorded as matched. The pinned source lead is `src/game/hud/CDrivingHud.cpp` line 47, with closely corresponding branch and bit behavior. The source, headers, match metadata and ELF come from pinned WCH commit `69988911f45f44aa0abe5305ed57be7161e1d984` and the retained MIT notice. WCH live Ghidra was unavailable. The Miami table evidence independently establishes the copied virtual prefix.

## Original and normal proof

The original ELF SHA-256 is `df281ce33beb2a06c76085fc75cc7c50c3712beceeb9ab25f3b28fa626c60c0e` and the linked ELF SHA-256 is `dfebc5ecd8b312b46547e340e69523036a067963de4cbca647143bb9776f33ec`. The normalized reference ELF SHA-256 is `99d81ec0cd2e14e0efc1f2f308da8e69814a6f958fdc951bbad8c3de053e8bba`. All seven linker, reference and objdiff commands completed on the first invocation with empty stdout and stderr. The original and normal link each have one nonempty allocated 60-byte section and no relocation tables. All four reference stages also preserve the complete selected extent. The in-symbol NOP and mask belong to the selected game bytes. No separate literal, dependency or complete-unit credit is proposed.

## Production live and replay

The configured production verifier ran once with live retail and once from the frozen retail record. Both passes reproduced the same original object and normal ELF, including all 60 bytes, global symbol binding, Thumb and literal mappings, and zero relocations. The two compiler version checks, two compiles and two links completed on the first attempt with empty stderr. No external definitions or separate literal data earn credit. At the standalone 127-unit checkpoint, these 60 selected game bytes were the only accepted increment. The combined 129-unit verification below additionally covers the walking sibling and menu getter; full project gates and publication remain pending.

## Combined HUD and menu revalidation

The final combined production run also verified the driving SpyGauge object with live retail and with the frozen retail record. Both modes reproduced its earlier exact original and normal ELF. The separate walking SpyGauge and MenuFX outputs were verified in the same run.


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
