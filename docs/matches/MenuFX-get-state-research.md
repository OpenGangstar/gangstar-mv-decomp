# MenuFX::GetState research

The pending Miami game entry at Thumb 0x3b0dc1 covers all 68 bytes and 33 instruction starts. Live address 0x3c0dc0, retained listing and the pinned ELF agree. The integration had 127 verification units at capture, with no selected unit or research row for this function. Four distinct direct Thumb callers were verified across their full ELF bodies and actual branch anchors: MenuManager getState, draw and isCurrentState, and MenuFX SetMenu.

The signed registered-state count at MenuFX+264 is tested before loading the array pointer at +260. Each entry is a four-byte State pointer. The routine calls strcmp with state name at State+8 in r0 and the caller's const char* in r1. It returns the first matching State pointer, or null if the count is nonpositive or no match succeeds. No extra guards intervene before strcmp in the measured positive-count path. Valid State entries and C-string pointers are assumed on that path.

Fresh MenuFX C2 memory confirms registered-state words +260/+264/+268. Fresh RegisterState memory confirms the pointer record stride, append count and fallback to State+8. Fresh State C2 places the constructed name at +8 and the first weak-pointer words at +72/+76. WCH declares the 64-byte name over that observed interval. The standalone candidate consumes the array pointer/count and name address without supplying full class definitions.

The only call is Thumb BLX at +0x30 to the 12-byte ARM strcmp PLT entry at 0x27e85c, live 0x28e85c. The pinned PLT bytes, live readback, native instruction encoding and R_ARM_JUMP_SLOT at GOT 0x673d14 authenticate the import. The existing default retail binding validator returns precisely this dependency. No selected data or dynamic relocation remains.

Matched WCH menufx.cpp:538 at Thumb 0x3ecd89/60 provides the direct source lead, with the same signed indexed scan and first zero strcmp return. Pinned WCH source, declaration and manifests were checked against Git and the complete WCH ELF body.


## Original objects and raw comparison

One original GCC 4.4.0 invocation used the eleven default flags. It exited zero with empty stdout and 604 bytes of stderr reporting an internal Cygwin child-fork diagnostic. The parent invocation produced the preserved 1,048-byte ELF with a single allocated 64-byte Thumb function and no exterior bytes. There was no external retry.

The original and retail load the same signed registered-state count and array, call strcmp with the same State name and argument, and return the first matching State pointer or null. The pristine original has one canonical undefined strcmp relocation at +0x2c. Retail's call at +0x30 resolves to the verified ARM strcmp PLT. After an unsuccessful strcmp, the compiler advances the array address by four, whereas retail calculates the address from a stable base and the signed index. The first nonrelocated byte difference is at +0x0a. This pass ended after the original source attempt.

Three GNU commands produced an independent full 68-byte retail reference with verified selected bytes, zero whole relocation sections or records, and one final Thumb mapping at +0. Its SHA-256 is ``4d54369c97c7592d7cd0db2bdfc543654f802d053a12c2fe085c6f5520be5be0``. One actual objdiff invocation measured **83.63636% on the left and 83.63636% on the right**. All four diagnostic commands exited zero with empty streams.

The exact archived C1 source is ``nonmatching/ui/MenuFXGetState.cpp`` (Git blob ``bb4f7fd1ffbd7d8795c66440002e6abb494b954a``). Its original compiler path was ``src/game/ui/MenuFXGetState.cpp``, with identical LF bytes.

| Artifact | SHA-256 |
| --- | --- |
| Candidate 1 original LF source | ``93ddb069a92ba6e6bc1b77944284776c7a42beb2ef29000bf411dc30e90dfd4b`` |
| Original ELF container | ``34c3400f51a6ec94e5226b7c81c300923af15476fc2c43c65766b5c3837ef797`` |
| Original selected Thumb extent | ``4f8420c3dd0d4e64ab8a182b0e85f7bda84f68ad9f5c1dccf0e3c739a9970871`` |
| Actual C1 raw objdiff report | ``ae1fe6264df5838ad075e7d25c7dacde6dfc53d4c7163a24b58ed8a45bb38bc4`` |

To compile the archived source from the repository root, set ``ARM_EABI_GCC`` to the pinned legacy ARM GCC 4.4.0 executable and make its runtime DLLs available on ``PATH``.

```sh
mkdir -p build
"$ARM_EABI_GCC" -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c nonmatching/ui/MenuFXGetState.cpp -o build/menufx-get-state.o
```

Linked and production validation were unattempted. The inactive archive contributes zero game, data, dependency, and complete-unit credit.

## WCH Git provenance

All entries are from ``69988911f45f44aa0abe5305ed57be7161e1d984``.

| Relative path | Git blob | SHA-256 |
| --- | --- | --- |
| ``config/functions.tsv`` | ``914b980d90c56e53668dc27190ba6476e1e9a932`` | ``47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603`` |
| ``config/matches/menu-manager-helpers.json`` | ``626a9256ee063bc234cff755c6f3f9909d58a1b0`` | ``06892d7b2f6869c5123c0cd1f62827aa9641ed1444fe57bd5088a285ada2e1dc`` |
| ``config/matches/renderfx-animation.json`` | ``0b221087763b7a581ab2cf2c8cf84a11b0d3064e`` | ``b9068dc67335e0299550ef5fa01fa15b2e359dea36fbb32e4fc6e34a38b5ffde`` |
| ``src/game/rendering/menufx.cpp`` | ``d325dd177a4493333c4cd7456ff1dc316652ac80`` | ``c88f444a5feacfcf61b15ef0c6ed57b5f8572a39e1d686b1945b5df5ae6a8a4f`` |
| ``src/game/rendering/RenderFX.h`` | ``c42af178c0bed5eb05f1aa6d70487c07d062098b`` | ``95ba719b6a69f0e381f4f036f3b70ac1ba1c6be1cd48a6f701f11a49b2dc41ba`` |
| ``src/game/ui/MenuState.h`` | ``ff6fb003edf8d32e13a4f5c14898bc85f9fbcf38`` | ``e46ff8e0da1daaf76f45fa1537df35c4b041911c2bc32aca3b9c06ef9c52e7a0`` |
