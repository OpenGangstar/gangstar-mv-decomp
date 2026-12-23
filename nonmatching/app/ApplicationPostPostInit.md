# Application::PostPostInit (0x287b94, 952 bytes)

`ApplicationPostPostInit.patch` holds the seventh and closest form. It applies to
`src/game/app/Application.cpp` and `config/android-arm.json` at the commit that adds it
(`git apply`). The unit links with it: `tryunit` reports 104 selected functions as exact, then
stops at PostPostInit, before it compares the static initializer, with a difference at +0x29e. The object has
952/952 bytes, 4 of them different outside relocations. No credit is claimed.
All seven attempts are used (the seventh was approved separately). Another attempt needs the
user's permission.

`ApplicationFrame.patch` still holds the sixth form of this function together with `_Draw`,
`UpdateAfterMovie` and the `displayNumberWithHUDSprite` template. It applies with `git apply` to
the unchanged source as well (one patch at a time) and drops the static initializer's selection,
because `tryunit --measure` cannot name that function. Those functions are not needed to compile PostPostInit: with the seventh form the unit's `.rodata` is the first 328 bytes of
retail's block and passes the declaration check.

## What still differs in form 7

Two neighbouring instructions before the call `target->setTarget(1, g_depthBuffer)` are swapped:

| Offset | Retail | Form 7 |
| --- | --- | --- |
| +0x29e | `ldr r3, [r3, #28]` | `adds r0, r6, #0` |
| +0x2a0 | `adds r0, r6, #0` | `ldr r3, [r3, #28]` |

The second scheduling pass makes this choice (`-fdump-rtl-sched2-details`). Both instructions are
ready in the same cycle with the same priority, 37. The listed dependents are the next tie-break
that separates them: the copy of `target` to r0 has four and the load of the method address has
three. One of the four exists because this copy is the last use of r6 before
`add r6, sp, #76` sets it again. With equal counts the original order would decide, and the load
comes first there, as in retail. What gives retail equal counts, or another priority, is not known. Retail
also sets r6 again with `add r6, sp, #76`, so the reuse of r6 alone does not explain it.

## What form 7 settled

Every difference of form 6 is gone, for the reasons predicted before compiling:

- The registers of the render target block follow from E = 2500 and R = 6100, which the plain
  helper `return a && b` gives. The `> 0` test planned here earlier would not have worked: at
  E = 3650 the model gives `size` a priority of 4982 against 4880 for the target pointer, so r6
  and r7 would have stayed swapped. The range "3500 to 4075" for E was wrong. With the
  member-wise `g_sourceRect` the retail order needs E between about 1750 and 3485 at R = 6100.
- The flag is a plain test (`driver->flags & 1`), which gives `tst` and a separate constant 1.
- `desc.format = 5` is stored by the function after the constructor, which does not set it. GCC
  then reuses a register that held zero for the 5, as retail does.
- The constant 1 is in r6, so its byte stores need no reload register, and the registers for the
  offsets of `g_colorTex` and `g_depthBuffer` are as in retail.

## Analysis after form 5

Two things were wrong in the render target block of form 5.

1. The last rectangle. Retail stores `size.Width` into `g_sourceRect` before it loads
   `size.Height`. The build loads the height first, because the rectangle constructor
   evaluates both arguments. Member-wise assignment from `size` gives retail's order (form 6).
2. Register allocation. GCC's allocator dump was modelled with a small script that
   reproduces the results of forms 4 and 5. In that model the registers depend on two block
   frequencies: E for the block from the screen size to `addTexture`, and R for the blocks
   after it. The function entry is 10000. The first version of the script gave a wrong
   range for E; the corrected one reproduces the order of forms 5 and 6 (see form 7 above).

| Form | E | R | Result |
| --- | --- | --- | --- |
| 3, plain `&&` in the `if` | 3721 | 3721 | guard in r9, `g_colorTex` and `g_depthBuffer` on the stack |
| 4, inline helper returning `a && b` | 2500 | 6100 | all as in retail, except that `size` is in r8 and the zero in r7 |
| 5, inline helper with an early `return false` | 6100 | 6100 | height in r9, `g_depthBuffer` on the stack, r6 and r7 swapped |

R = 6100 is the early-return prediction (61%) of a test on a merged flag. E = 3721 would be
61% of 61%: both conditions predicted that way, as they are inside a separate function that
is profiled before it is inlined. GCC's early inliner folds a small helper into the caller
before the profile is made, and then rates each condition at 50%. A `> 0` test on an `int`
returned by an inline function adds the 73% prediction for positive values, which gives E of
about 3650 and leaves R at 6100. Form 6 uses this; form 7 does not.

## Forms tried

1. Rectangles with four `int` members: 952 bytes, 364 differing. The size agrees only because
   the rectangle copies store their members in the wrong order, which costs four bytes.
2. Rectangles made of two points with a member-wise `operator=`: 948 bytes, 451 differing.
3. As 2 with the unit's real data definitions and shared class views: 952 bytes, 171.
4. As 3 with the condition in an inline helper `return a && b`: 948 bytes, 415. The registers
   are the closest to retail of all forms.
5. As 4 with `if (!a) return false; return b;`: 952 bytes, 140.
6. As 4 with `getFlag(1) > 0` for the second condition and `g_sourceRect` assigned member by member:
   952 bytes, 100 (`ApplicationFrame.patch`). Compiled and compared at object level only.
7. As 4 with `g_sourceRect` assigned member by member and `desc.format = 5` after the constructor:
   952 bytes, 4 (`ApplicationPostPostInit.patch`).

## Diagnosis r19-diag2 (saved form recompiled unchanged; no new form compiled)

The open question above ("What gives retail equal counts") has a likely answer: the return type of the virtual at
+0x1c. In the sched2 table the copy of `target` to r0 (insn 422) has the dependents 487, 479, 476 and 425, the
load (421) has 487, 428 and 425, and the constant 1 (423) also has three. Insn 479 is the next setter of r0. When
the call returns a value the call sets r0, and 422 loses 479. The counts become 3/3/3, and the original order
421, 422, 423 is retail's `ldr; adds r0; movs r1`.

Retail supports the return type. The vtable of `CRenderTargetBase` (0x671dc8) has
`addTarget(E_ATTACHMENT_TYPE, intrusive_ptr<IRenderBuffer> const&)` (0x50f5f8) at +0x1c and
`addTarget(E_ATTACHMENT_TYPE, intrusive_ptr<ITexture> const&, E_TEXTURE_CUBE_MAP_FACE, unsigned)` (0x50f570) at
+0x20. Both end in `setTargetInternal`, which leaves 0 or 1 in r0 on every path (0x50f5a2, 0x50f5d8, 0x50f5ea).

Proposal, not compiled: form 7 (`ApplicationPostPostInit.patch`) with only these two declarations in
`IRenderTarget` changed:

```cpp
    virtual bool setTarget(int index, const boost::intrusive_ptr<IRenderBuffer>& buffer); // +0x1c
    virtual bool setTarget(int index, const boost::intrusive_ptr<ITexture>& texture, int level, int face); // +0x20
```

Prediction: this covers the remaining 4 bytes. The change at +0x20 removes one dependent of insn 412, which is not
decided by a tie there. Confidence about 93%. The attempt count stays at 7.
