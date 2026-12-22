# MyBillboard destructor thunks, blocked (tool limitation)

Source: `MyBillboardDestructorThunks.cpp`.

Targets (six thunks):

| Symbol | Address | Mode |
| --- | --- | --- |
| `_ZThn4_N11MyBillboardD1Ev` | 0x2de7d8 | ARM, 20 B |
| `_ZThn4_N11MyBillboardD0Ev` | 0x2de860 | ARM, 20 B |
| `_ZTv0_n24_N11MyBillboardD1Ev` | 0x2de841 | Thumb, 16 B |
| `_ZTv0_n12_N11MyBillboardD1Ev` | 0x2de851 | Thumb, 16 B |
| `_ZTv0_n24_N11MyBillboardD0Ev` | 0x2de8cd | Thumb, 16 B |
| `_ZTv0_n12_N11MyBillboardD0Ev` | 0x2de8dd | Thumb, 16 B |

All six match locally: the opcode diff is 0. measure gives
non_reloc_diff=0 for each. The harness gives no verdict, because no
unit shape the verifier accepts can carry them:

1. **Inline destructor** (`virtual __attribute__((used)) ~MyBillboard() {}`,
   weak like retail). GCC puts each _ZTv0_ thunk into the D1's or D0's
   function section. The verifier rejects this with "expected its own
   function section (selected symbols must tile their section from offset
   0)", because the D1/D0 cannot be selected. They call the local
   `CBillboardSceneNode D2 .clone.4`, which the model cannot reproduce.
2. **Out-of-line destructor** with `__attribute__((weak))`. Each thunk
   gets its own section. D1 and D0 become extra definitions and the D2 a
   discarded definition. The D1/D0/D2 bodies call ISceneNode's D2 (and D0
   calls `operator delete`), and use the MyBillboard vtable and VTT through
   the GOT. The verifier only counts relocations of selected sections as
   bindings, so it fails in one of two ways:
   - "discarded definitions import symbols outside the kept bindings";
   - after declaring those externals by hand, "declared external_functions
     are not all called".
   The variant that makes every base destructor inline instead overflows:
   the D1 extra grows past retail's 84 bytes and overlaps the thunk at
   0x2de840.

Unblock: either let extra definitions' relocations go through the
binding allowlist, or support a local-clone base-destructor call.
