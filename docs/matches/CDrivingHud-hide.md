# Driving HUD hide

Current status: full 312-byte raw and normally linked function verified exact against the pinned retail ELF; integration is coordinator-owned.

Selected Miami symbol `_ZN11CDrivingHud4hideEv`, Thumb `0x2b4c41`, has 312 retail bytes and 156 instructions. Fresh actual Ghidra MCP captured all bytes, disassembly, instruction references, decompilation and call/xref context. Its only 28 calls are indirect virtual dispatches; no direct caller was reported. No GOT access, embedded literal or direct-call dependency appears in the selected body. Evidence is in `build/driving-hud-hide/mcp.json`.

The source adapts the verified West Coast Hustle `src/game/hud/CDrivingHud.cpp` body at reference commit `69988911f45f44aa0abe5305ed57be7161e1d984`, retaining the reference license in `src/game/rendering/WCH-LICENSE.txt`. Reference source/header/config hashes are preserved in `build/driving-hud-hide/wch-source-pins.json`. Its matched configuration used GCC 4.2.1, Thumb ARMv5TE, xscale and PIC; Miami uses its separately verified GCC 4.4.0 toolchain. Similarity is a source lead, not byte evidence.

Miami writes visibility byte 4 and reloads the manager pointer at offset 16. Both fresh 48-byte constructors independently establish these offsets, and store two words at 8 and 12; the latter words' meanings are not claimed. WCH has one word before its manager at 12. Miami's 28 observed manager offsets, in call order, are 40, 48, 52, 44, 56, 64, 68, 60, 84, 88, 92, 96, 100, 104, 156, 208, 188, 160, 164, 168, 172, 180, 116, 120, 176, 192, 148, 124. The WCH accelerometer branch is absent from the complete Miami body and is omitted.

The declaration models only the observed IHud storage prefix and primary virtual interface prefix. Actual IHud and CDrivingHud 32-byte vtables contain show/hide at primary slots 0/4, followed by four predicates. The HudElement primary vtable has D1/D0 at slots 0/4, `update(double)` at 8 and `hide()` at 12; all selected calls load slot 12. These full raw retail tables and actual Ghidra reads are in `vtables.json`. Ghidra applies its image-base relocation to data pointers, so raw retail words are retained separately and remain authoritative. The HudElement constructor was independently captured as well. No interface instance, vtable, whole-class size or complete hierarchy is reconstructed.

The component helper uses byte offsets and pointer loads, preserving unknown component types. Shared production headers are unchanged. Source/flags and a scoped current-tool runner are in `build/driving-hud-hide`. The flags are the established Miami `-O2 -march=armv5te -mthumb -fPIC`, separate sections, no exceptions/unwind tables and `-mtune=xscale`.

The first candidate's 312 raw code bytes passed, but declaring only the derived `hide` method made it the class key function and emitted unwanted class metadata. Its normal link failed on unresolved runtime RTTI/pure-virtual support. This failure is preserved as `candidate-1`; it earns no independent result. The second candidate adds the actually observed `CDrivingHud::show()` declaration before `hide`, consistent with the reference header and retail vtable. Its external definition owns metadata; this isolated unit emits only the selected function, without runtime stubs or imported bindings. No instruction-affecting source or flags changed.

`python build/driving-hud-hide/verify_candidate.py candidate-2-show-key` reported:

```
OK _ZN11CDrivingHud4hideEv: 312 bytes at 0x2b4c41 (compiled and linked)
```

Actual objdiff 3.8.1 reports **100% raw and 100% linked**. Complete symbol-span SHA-256 is `5825d60dfe66faf71c5ea734fd0f655b3dae68021e6bd3824f4b9a3c45e64a95` in retail, object and normally linked ELF. The exact compiled source SHA-256 is `2433624afa745c30de9cf5f62e94b2de9ef45a8c05543524f044527b63e6062b`. Full outputs, records, source snapshot and comparisons are preserved under `build/driving-hud-hide/candidate-2-show-key`. This proves one function only, with no vtable, manager data, component object, source-unit completeness or whole-class credit.


## Coordinator production integration

The coordinator independently captured the selected functions through live
Ghidra MCP and reviewed original object, normal linked, namespace/source and
partial-interface evidence. All seven configured HUD visibility functions
reproduce 2,058 complete retail code bytes. Full repository record and rebuild
preserve all preceding 130 matches and reach 137/8,045 game functions and
6,920/918,742 code bytes. All 300 regression tests pass with required ARM
fixtures, plus repository and generated-progress checks. Data and complete
translation-unit credit remain zero; natural alignment tails are excluded.

Confirmed facts were appended to existing Ghidra instruction comments and
read back exactly; local capture is build/hud-visibility-mcp-annotations.json.
The show routines' logical 64-bit flag view is supported by matching code
and the observed words at 8/12, not a recovered original typedef or complete
class alignment. Actual declaration-only methods isolate selected bodies;
original metadata ownership and combined-program ODR remain unproved.
Walking show's known getTouchRegion slot declaration is corrected in the
current source and independently recompiled by the complete retail gates.

All preceding units/evidence and four context records remain unchanged.
Seven preserved near matches still earn zero credit. Clean-clone replay and
CI are the final publication gates for this batch.
