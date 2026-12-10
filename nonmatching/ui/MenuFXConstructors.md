# MenuFX constructor research

The first private GCC 4.4.0 object produced separate 104-byte Thumb C1 and C2 sections with the expected mappings and relocations. Each body differs from Miami retail at 64 of the 88 bytes outside relocation fields. This candidate earns zero match credit.

| Symbol | Retail Thumb value | Retail SHA-256 |
| --- | --- | --- |
| `_ZN6MenuFXC1Ev` | `0x3b10e5` | `b93a748ff48495b678a4d8bcdf88e7d30698d424e4af979681d26b81fecfcb27` |
| `_ZN6MenuFXC2Ev` | `0x3b114d` | `6b0b57225d1da71eb76b93f22e42d1b70827272958638f671d0c0b24fad38d7f` |

Fresh read-only Ghidra MCP captures independently agree with both pinned 104-byte ELF spans. The modeled functions contain 94 instruction bytes followed by a two-byte Thumb alignment NOP and an eight-byte literal pool in the ELF. C1 has no modeled direct caller. C2 is called from `MenuManager::setup()` at `0x356fce` after allocation and zeroing of 292 bytes. Ghidra groups the call under a fragment of that same ELF function. Both constructors take and return the receiver in r0. `RenderFX::SetEventListener` stores the adjusted receiver pointer at primary base offset +252.

The constructors install the MenuFX vtable address points at receiver offsets +0 and +256. Their shared GOT slot `0x6757d8` points to the 80-byte `_ZTV6MenuFX` at `0x652f40`. The address points are vtable offsets +8 and +68. The registered state array begins at receiver +260 and the state stack at +276. Their three 32-bit fields are cleared. Byte flags at +272 and +288 are cleared, and their semantics remain unknown. The private source models only this constructor's verified layout. The full RenderFX layout, original complete class declarations, and interoperability with existing partial views remain unresolved.

## WCH source provenance

The [candidate](MenuFXConstructors.cpp) adapts the constructor from West Coast Hustle commit `69988911f45f44aa0abe5305ed57be7161e1d984`, `src/game/rendering/menufx.cpp:792`, with inheritance and member definitions from `src/game/rendering/RenderFX.h` and `src/game/ui/MenuState.h`. The constructor source blob is `d325dd177a4493333c4cd7456ff1dc316652ac80`. The pinned WCH matched linked ELF and retail agree across its 100-byte Thumb span at `0x3ed158`, shared by its C1 and C2 aliases. Its SHA-256 is `30dcbed24f1c5b1a203c62a58c5b2953a885f95d2fe599d5648ecf70fea48f40`. WCH places EventListener at +204 and emits a temporary EventListener vptr assignment. Miami places it at +256 and uses just the two final MenuFX vptr stores. [WCH license](../../src/game/rendering/WCH-LICENSE.txt).

## First object

The compile used Android NDK r4b GCC 4.4.0 with the established Miami MenuManager constructor flags. The exact 2,138-byte compiler input has SHA-256 `a1bfab912e79ee4a08de8f7a79c06204fa57942c092235d595e1a22c38efe15d`. The 2,137-byte canonical source has SHA-256 `96ce9bbece6338e5da681d8a8cb9101704ea18dd1d7ac18e4124cdb3a61891e2`. The repository normalizes the final CRLF to LF, preserving every source and comment line.

```text
-O2 -fpic -fno-rtti -fno-exceptions -fno-unwind-tables
-fno-asynchronous-unwind-tables -mthumb -march=armv5te -mtune=xscale
-ffunction-sections -fdata-sections -c MenuFXConstructors.cpp -o menufx-constructors.o
```

| Offset in each section | Relocation | Target | Implicit addend |
| --- | --- | --- | --- |
| +0x06 | `R_ARM_THM_CALL` (10) | `_ZN8RenderFXC2Ev` | −4 |
| +0x56 | `R_ARM_THM_CALL` (10) | `_ZN8RenderFX16SetEventListenerEPNS_13EventListenerE` | −4 |
| +0x60 | `R_ARM_GOTPC` (25) | `_GLOBAL_OFFSET_TABLE_` | 80 |
| +0x64 | `R_ARM_GOT_BREL` (26) | `_ZTV6MenuFX` | 0 |

The candidate stores the primary vptr at +0x1a and the secondary at +0x22. Miami stores the secondary vptr at +0x1a and the primary at +0x4c. The candidate forms the adjusted listener argument in r1 at +0x0e and +0x14, while Miami does so at +0x50 and +0x54. That changes register use and shifts the corresponding array and flag writes. The fixed-offset comparison records 64 differing bytes per body, starting at +0x0e. Each epilogue and two-byte alignment NOP agree with retail. Both emitted bodies have SHA-256 `9eacee9250ea46016070c244fac5e0e44929e5c3f15fef5b0026aa1ba6f000e3`. The full 1,580-byte object has SHA-256 `670cb6d6bb912b790d7535457a27e000b1ce2fa56ee0e8c87178656bee6787cd`.

GCC returned 0. The native wrapper stopped because Cygwin reported a recovered child fork failure with Win32 error 487 and created an empty stack dump. The 605-byte stderr stream has SHA-256 `141673e49733be0705cb063d8236654bfff56c5c2dbefc33b1826c3dc6d62d18`. After the coordinator checked that the driver and native descendants had exited, a pure Python audit revalidated the frozen inputs and measured the unchanged object. The original terminal receipt and stderr remain preserved. The audit report has SHA-256 `4086fdc4ce945a764b0670483b0d7897c9fde165bb007a1437c68a0473cd3d06` and lists every differing byte and relocation. No linked comparison was attempted.

A subsequent experiment would need evidence about what moves the primary vptr store and adjusted receiver calculation. The current comparison identifies the affected instructions but does not identify the responsible GCC pass.
