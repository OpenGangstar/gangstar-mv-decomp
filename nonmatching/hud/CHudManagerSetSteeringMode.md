# CHudManager::setSteeringMode

This inactive archive preserves candidate 1 after two probes produced identical complete compiler ELFs. Both original objects scored 90.85965% on each side of separate raw objdiff commands. No exact original, linked, or production proof was established. The archive adds zero game, data, dependency or complete-unit credit.

Miami retail Thumb `_ZN11CHudManager15setSteeringModeENS_12SteeringModeE` at `0x2c20b1` covers 248 bytes with SHA-256 `ad3440bd5238c8650bd1eaca73267dc368a077e392c47853eca2a29be4530c5d`. The live Miami capture covers all 106 instructions and agrees with retail on the 216 code bytes and 32 in-symbol literal bytes. The independent reference reproduced all 248 selected bytes across four relocation-free stages, with normalized Thumb and data mappings at 0 and 216. Its final ELF SHA-256 is `de72a2c785ec032a6f6d88c1979e0f4b39e13c020c79e54726535745d4fb9458`. All six reference and CLI commands completed successfully, with empty stdout and stderr.

WCH's same-symbol 244-byte Thumb body at `0x2ebd29` is recorded as matched. Its `src/game/hud/CHudManager.cpp` line 421 and supporting headers are pinned to commit `69988911f45f44aa0abe5305ed57be7161e1d984`. WCH live Ghidra was unavailable. The adapted source retains the [WCH MIT notice](../../src/game/world/WCH-LICENSE.txt).

## Miami behavior and limits

The steering setter reads the borrowed driving HUD from manager offset 12 and stores the mode at offset 28. It updates the low flags at driver offset 8 in separate OR and AND stores. The late steering tests retain the original input. The two actual throttle calls use the observed composite masks and native weak throttle definition. Visibility, hide and show use the confirmed primary address point and slots +8, +4 and +0. Live constructor bytes and loaded table slots agree with the independently verified retail constructor relocation, and the live capture includes all four caller windows. Automatic approval review blocked the supplemental capture. The complete submitted action and displayed rejection are retained locally. Direct live constructor GOT readback and complete live caller bodies remain unverified. The visible class declarations and enum names describe the consumed ABI, with complete original declarations unestablished.

## Source probes

Candidate 1 transfers the shared WCH control structure with Miami field offsets and mask values. Candidate 2 swaps only the operands of the first commutative AND in each throttle arm. Both selected bodies are 248 bytes, SHA-256 `323ce5eed11c78af13d3ffb9d94bb21eb10a6b7a6e68db088c2c24da2e8569d4`. Both containers are 1,372 bytes, SHA-256 `bcb37bc80916a319f91e0a36e333a57ffa8db26dbcef0d2a82908645ba2d5c27`. C1 retained 605 bytes of diagnostic stderr from an internal Cygwin child fork failure and exited successfully. C2 exited successfully with empty streams.

All eight literal words and three computed call positions match. Both direct calls retain the intended target. The candidate places the 12-byte non-high throttle call block at +0xa4, while retail places it at +0xcc. After aligning the block movement and decoding branch targets, literal loads and call roles, four instructions differ in which commutative AND operand is copied before masking. The two source spellings generate identical bytes, and the pass closed without further variants.

## Reproduction

From the repository root, with the configured Android NDK GCC 4.4.0 toolchain on PATH:

```sh
mkdir -p build
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c nonmatching/hud/CHudManagerSetSteeringMode.cpp -o build/hud-steering-mode.o
```

The original probes used the respective immutable candidate paths. The local preservation receipt pins both source and object histories, verified reference, actual raw reports, and the supplemental rejection.
