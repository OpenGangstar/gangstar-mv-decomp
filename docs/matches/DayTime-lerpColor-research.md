# DayTime color interpolation: bounded research

Status: **unmatched; zero reconstructed-function or byte credit**. No linked artifact was produced or accepted.

The selected symbol is `_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f`, retail Thumb address `0x31e14d`, extent 196 bytes. Original `STT_FILE` provenance is `DayTime.cpp`; the project classifies it as game rendering code. An actual comparison of all 17,703 West Coast Hustle function records using the repository's `normalize_namespace` (`irr` → `glitch`) found neither a normalized signature match nor a `lerpColor` basename match. This is an independently reconstructed Miami candidate, not a claimed WCH source reuse. No WCH body was copied.

Fresh Ghidra MCP evidence is in `build/lerp-color/mcp.json` and `mcp-related.json`. All 196 memory bytes agree with the pinned retail ELF; all 78 instructions, 20 calls and outgoing references were captured. Both callers were captured completely. There are no observed GOT accesses, local literals, stack guards or effective relocations in this body. Ghidra's display of an undefined `in_r3` and argumentless `__fixunssfsi` is not an ABI authority: incoming `r3` is the float factor, and each final conversion consumes float bits in `r0`.

The body writes four byte positions in order 3, 0, 1, 2. Each result computes first + factor × (second − first), with integer difference followed by float conversion. Two signed integer-to-float conversions, multiply, add and float-to-unsigned conversion occur per byte. The source's four-byte storage view records these observed accesses only; original field names, constructors and the full class declaration remain unknown. The by-reference signature does not reconstruct object allocation or class size usage.

Three ARM PLT entries (`__aeabi_i2f`, `__aeabi_fmul`, `__aeabi_fadd`) and the complete 84-byte defined ARM helper at `0x376e2c` were independently captured and retail-validated. The ordinary compiler import is `__aeabi_f2uiz`, a registered alias of the observed `__fixunssfsi` body. These external dependencies receive no reconstructed credit.

The authorized bounded experiment used current coordinator `tools/build.py` and `tools/thumb_calls.py`, including the mandatory defined-ARM post-link hook. The strict object-size check stopped each candidate before any normal linker invocation:

| Candidate | Change | Compiled size | Result |
| --- | --- | ---: | --- |
| 1 | Baseline GCC 4.4, ARMv5TE Thumb, PIC, xscale | 188 | Rejected versus retail 196 |
| 2 | Disable tree value-range propagation | 188 | Identical symbol bytes |
| 3 | Explicit signed integer promotion before first float conversion | 188 | Identical symbol bytes |

Every compiled symbol has SHA-256 `e9a67b7d67d11bf6cb99a7ae789924cc99126afadf926e7e2803c42f73cd2f91`. The three distinct hypotheses producing identical output triggered the bounded stop. Candidate 1 printed a Cygwin heap warning, but emitted the same complete valid object as the two subsequent clean terminal compilations; it was not treated as a missing-output retry.

Compared with retail, GCC selects `__aeabi_ui2f` for the first byte conversion, whereas retail calls `__aeabi_i2f`; GCC also passes the multiplication operands in the opposite register order, requiring one fewer move per component. The latter accounts for eight missing instruction bytes. No source padding, assembly, output rewriting, instruction forcing or helper-address substitution was attempted. A new compiler/source hypothesis supported by additional evidence is needed before another attempt.

Real objdiff 3.8.1 reports **79.23077%** for the raw candidate against the retail target. This score includes unresolved calls and is diagnostic only. There is no linked comparison, no ARM production-call proof for this candidate, and no matching credit. Full candidate copies, original-source snapshots, proposed flags, retail records and raw objdiff are retained under `build/lerp-color/candidate-*`; summary is `build/lerp-color/candidate-summary.json`. The source and proposed unit remain research artifacts; the proposed unit must not be activated as a matching unit.


## Coordinator preservation

The coordinator independently retrieved the complete selected function through
live MCP and reviewed the original object/call/namespace evidence. The source
is preserved as nonmatching/rendering/DayTimeLerpColor.cpp and is absent from
active build and objdiff units. All three original symbols are 188 bytes with
the same hash; none has linked proof. Research receives zero game credit.
Return/accessor types, complete class/ODR compatibility, valid factor/conversion
domain and original floating-point/compiler policy remain unproved. The next
attempt requires new independent type/accessor or compiler-lowering evidence.
