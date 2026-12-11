# RenderFX Controller destructor

The installed GCC 4.4.0 workflow reproduces the complete 58-byte Miami Thumb D1 extent at 0x3b1dd1. Linked SHA-256 is e95c46a492c0b19eaa0ae597cdfd3184330638ff57cbb49d7a3e0fbb7ba39c6d. The local production record grants 58 game-code bytes to D1. Clean-clone and exact-commit CI remain pending.

Fresh read-only Miami Ghidra captured 110 responses and all 58 selected bytes at image bias 0x10000. The full listing, retail bytes and direct-call xrefs agree. The two enclosing RenderFX destructors walk four 40-byte Controllers in reverse order. Controller D1 releases nonnull members at offsets +32, +28, +24, +20 and +16, then returns its receiver under the ARM C++ ABI. Reset corroborates the smart-pointer fields. The four prefix member types remain provisional.

The [source](../../src/game/rendering/RenderFXControllerDestructor.cpp) adapts the WCH destructor and smart-pointer declarations at commit 69988911f45f44aa0abe5305ed57be7161e1d984. The preserved WCH link matches its 58-byte retail D1 at Thumb 0x3ed6a9. The 38 bytes outside the five direct call instructions are identical in the WCH and Miami retail spans. The adaptation retains the [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt).

The selected destructor is game-side RenderFX code from menufx.cpp. All five native calls resolve to the same pinned gameswf::ref_counted::drop_ref helper at Thumb 0x37b601, an 18-byte library dependency. The default Thumb verification mode validates the original selected section, five canonical Thumb call relocations, a zero-byte absolute helper binding and the full D1 bytes linked at the original address. The compiler emitted a separate weak D2, which the selected link discards. Miami retail exports only D1 for Controller. D2, the gameswf helper and diagnostic artifacts receive no game, data or dependency credit.

The GCC process returned zero after two recovered Cygwin fork diagnostics and left an empty stackdump. The original stop receipt and streams are retained. The offline audit rechecked the unchanged object after the coordinator proved native quiescence. GNU assembler and linker both returned zero with empty streams. Objdiff reported 98.958336% on both sides for the raw object and 100% on both sides for the normal link. The raw diagnostic stopped its wrapper when Objdiff emitted its ordinary output-path message. A separate approved continuation ran only the pending linked diagnostic. The diagnostic reference retained all 60 allocated bytes through its mapping-symbol normalization.

Local proof files under the RenderFX research packet include:

| Proof | SHA-256 |
| --- | --- |
| Fresh Miami MCP | 9b4c8a8f3136a53aeb6d73eccd7df5292d831fced7230ab5f7cdaa30aa9a6e50 |
| Original GCC object | 399b4c7d5a9fa6ab0b9c7b3025b752f4e0d8db583e54a2a9b7592cf182c06935 |
| Normal linked ELF | f61b43ba3331cb2e3cad4c3aec24a4254c10265951b9674dc9bd1f718be63f6b |
| Actual diagnostics audit | 5089c229281866bc490aca16dab4f2ee92a9f583a93a4b833534a705f1070b23 |
| Default Thumb profile replay | 3cac3437694596e93cc0605f6bbc129288c12b642dea33e0c5f25327eef7912c |

## Production verification

The full 152-unit record and rebuild produced byte-identical reports at SHA-256 d933c4fb38961059b7e53acd7194ff8842f58e4fa00ce76105310ffa4c6dbb22. The cohort has 219 matched game functions, 22,918 matched code bytes, 256 matched data bytes, 444 report groups and zero complete units. All 150 published specifications and evidence units and all 215 prior matched owners were preserved. Only four of the 8,045 function identities changed report owners.

The record, rebuild and installed retail-free replay printed:

```text
OK _ZN8RenderFX10ControllerD1Ev: 58 bytes at 0x3b1dd1 (object relocations validated; linked bytes exact)
```

The recorded, rebuilt and retail-free replay containers equal the private 1,424-byte GCC object and 4,254-byte normal-linked ELF. The production diagnostic target also equals the private target, so the actual 98.958336% raw and 100% linked Objdiff scores apply to the unchanged production inputs. The combined WarmUp and RenderFX retail-free replay forbade retail opens and passed all 13 captured native calls. The full suite passed 651 tests with zero skips and all 28 captured native calls succeeded.

A four-response primary refresh confirmed the pinned Miami image and all 58 selected bytes at Ghidra address 0x3c1dd0. The evidence comment at that address was installed and read back with no type changes. Prefix field types, the complete Controller layout and runtime behavior remain provisional. Compiler-only D2, dependency code, diagnostic artifacts and two exterior padding bytes receive zero credit.
