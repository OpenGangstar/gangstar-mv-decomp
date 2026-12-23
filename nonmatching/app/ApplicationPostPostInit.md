# Application::PostPostInit (0x287b94, 952 bytes): matched

Symbol: `_ZN11Application12PostPostInitEPN6glitch7IDeviceE`, Thumb 0x287b95. Status: matched with form 8. The user
allowed forms 7 and 8 separately. The source is in `src/game/app/Application.cpp`, unit `tu-application`.

`ApplicationFrame.patch` still holds the sixth form of this function together with `_Draw`, `UpdateAfterMovie` and
the `displayNumberWithHUDSprite` template, which are open. It applies with `git apply` only to the sources from
before this match (Git blobs c597729620eb for `src/game/app/Application.cpp` and 4cff221bfa39 for
`config/android-arm.json`). `tryunit --measure` cannot name the static initializer, so the patch drops its selection.

## What decided the match (form 8)

Form 7 differed only in two neighbouring instructions before `target->setTarget(1, g_depthBuffer)`: retail has
`ldr r3, [r3, #28]` before `adds r0, r6, #0`. In the second scheduling pass both had priority 37. The copy to r0 had
four dependents and the load three, so the copy went first.

The two target functions of `IRenderTarget` return `bool`, not `void`. A call that returns a value sets r0 itself,
so the copy no longer has the next setter of r0 as a dependent. With three dependents each, the original order
decides and the load goes first. Retail supports the type: the functions in the +0x1c and +0x20 slots of the
`CRenderTargetBase` vtable (0x50f5f8 and 0x50f570) leave 0 or 1 in r0 on every path.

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
   952 bytes, 4.
8. As 7 with both `setTarget` functions of `IRenderTarget` returning `bool`: exact.
