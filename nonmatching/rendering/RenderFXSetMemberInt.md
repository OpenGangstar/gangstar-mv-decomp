# RenderFX::SetMember(const char*, const char*, int) (nonmatching)

Source: [RenderFXSetMemberInt.cpp](RenderFXSetMemberInt.cpp), a fragment for the `tu-menufx` unit.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN8RenderFX9SetMemberEPKcS1_i` | 0x3b33c8 | 60 | 52 B, `non_reloc_diff=15` (`tryunit --measure`) |

Retail stores the converted double in an 8-aligned temporary at sp+16, then copies it word by word to
as_value+4 (sp+8). Every form tried here stores r0 and r1 straight into as_value+4, which saves the
temporary and four instructions. The rest of the function agrees.

Six attempts in total. Legacy worker legacy-c recorded four (inline constructor, union and memcpy forms).
Two more here gave identical bytes: a whole-struct copy of a double, and a whole-union copy of the payload.

Next step: find a payload type that GCC 4.4 does not scalarize.
