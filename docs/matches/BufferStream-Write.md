# BufferStream::Write

Miami's `BufferStream::Write(void const*, int)` has Thumb symbol 0x3692b5 and a complete 112-byte selection at [0x3692b4, 0x369324). The fresh read-only Ghidra capture at 0x3792b4 used the pinned Miami image and 0x10000 load bias. It identifies 47 instructions over 98 bytes, a two-byte alignment NOP, and twelve compiler-owned literal bytes. The complete extent has SHA-256 `4f640571d7c27933809a9b3ba5c43350c1bec51092f9960492f929b2f59a1944`.

## Source and observed ABI

The [isolated C++ body](../../src/game/persistence/BufferStreamWrite.cpp) uses the existing Stream and BufferStream layout model. The WCH reference is the matched 108-byte function at 0x34e53d, at lines 99â€“110 of `src/game/persistence/BufferStream.cpp` in commit `69988911f45f44aa0abe5305ed57be7161e1d984`. The [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt) applies. The proposed production source is byte-identical to the preserved candidate at SHA-256 `1e9a53d9b57a9eb308e5fa9c1825dec86d9890f16edcdb8007e9896d779c2294`.

Write compares the signed sum of position and count with the logical size and capacity. When the write grows past capacity and the stream owns the buffer, it calls ReserveBuffer and reloads position before assigning the size. It then copies count bytes into data plus position, advances position and returns count. The relevant field offsets are 0x40c for data, 0x410 for size, 0x414 for capacity, 0x418 for position and 0x41c for ownership. The literal consumers are +26 to +100, +34 to +104 and +54 to +108. The field layout and virtual slot evidence are scoped to the observed ABI. This isolated declaration does not establish complete class identities. The intended copy domain has a valid readable source, writable nonoverlapping destination and a nonnegative count with representable signed arithmetic.

## Compiler and original-address proof

GCC 4.4.0 with the eleven established per-unit flags and `--param max-grow-copy-bb-insns=5` reproduced all 104 non-relocated bytes. The [compiler analysis](BufferStream-Write-compiler-analysis.md) records the prior 124-byte body. In the narrowed-cap run, optimized GIMPLE through the pre-reorder RTL was unchanged and `.193r.bbro` explicitly rejected copying its 12-byte block. The original Thumb object is 112 bytes with its two canonical `R_ARM_THM_CALL` records at +64 and +88. The known option reproduces the layout with this toolchain. The historical retail options remain unknown.

The normal linker placed the object at the retail address and resolved +64 directly through the retail ARM `memcpy` PLT at 0x27ecac and +88 directly to the Thumb `ReserveBuffer` helper at 0x369169. The linked image contains one allocated 112-byte section and exactly matches the full retail selection. Both sides scored 98.72549% for the original object and 100% for the linked image in objdiff. The PLT, helper, and compiler-owned in-symbol literals add zero dependency or separate data credit.

| Private evidence | SHA-256 |
| --- | --- |
| Original diagnostic compiler object | `5616ad6a09c7fa1085fc5b07d1ad92d43c6c23fdbf2fc5e37c81fec93947b35d` |
| Original selected bytes | `0a29e0cffed95bd9e96dd934dcec03b8c43674a4bf0a845db7eb553bbff4c68e` |
| Normal linked ELF | `1fe06ff3af642ebe0e9cd66d0210a15407eab43672dbb4ff2a00550c705d61a4` |
| Full linked and retail selected bytes | `4f640571d7c27933809a9b3ba5c43350c1bec51092f9960492f929b2f59a1944` |
| Fresh Miami primary evidence | `a3462d6f5e577f84a2c8e812d1607da572016419fb409e081a1e37c0c7881ffb` |
| Independent original proof | `bc93b3b58a678dc036768ee239872038389eca054bd0458e531703b12bb2bfba` |
| Independent linked proof | `a7cc3729807d8f3225a57fb1a749e241aca2037476766f27dcb03ef71aa1191f` |

## Installed production record

The installed default linked-code unit uses the same source and code-generation settings and omits the diagnostic-only dump options. The full retail record passed. Its entire 1,184-byte compiler object and 1,492-byte linked ELF are byte-identical to the independently reviewed private artifacts above. The original object's two canonical call relocations and all 104 other bytes are preserved, and all 112 linked bytes match retail at the original address.

The same record preserves every predecessor unit specification and evidence record. Its report verifies 214 game functions and 22,480 code bytes, including Achievement updateRule. Both production records were independently reviewed. The retail rebuild produced the identical report. A fresh replay forbidding retail-image access verified both new functions and the four existing recorder methods with sixteen successful native commands and no retry. The full suite passed 642 tests with no skips. Independent clone and exact-commit CI are separate publication gates. This function contributes no separate data, dependency or complete-unit credit.
