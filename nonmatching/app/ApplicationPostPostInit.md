# Application::PostPostInit (0x287b94, 952 bytes)

`ApplicationFrame.patch` applies to `src/game/app/Application.cpp` and
`config/android-arm.json` at the commit that adds it (`git apply`). It holds PostPostInit,
`_Draw`, `UpdateAfterMovie` and the `displayNumberWithHUDSprite` template with one set of
class views. It drops the static initializer's selection, because `tryunit --measure` cannot
name that function. Object-level result: 952/952 bytes, 100 differing outside relocations.
Nothing was linked and no credit is claimed. All six attempts are used; the patch holds the
sixth form. Another attempt needs the user's permission.

With the patch the unit's `.rodata` equals retail's layout for all 368 bytes. The version
format has no retail symbol. It is a literal with an inner NUL (`"%i.%i.%i\0"`), which keeps
it out of the merged strings, and it takes its place when PostPostInit is expanded. `_Draw`
has to be expanded after PostPostInit; the template instances it calls see to that.

## What still differs in form 6

Only registers r6 and r7, which are swapped in the render target block, and the test that causes
it. Form 6 writes the flag test as `driver->getFlag(1) > 0`, where `getFlag` returns
`flags & mask` as an `int`. GCC turns this into a comparison with 1, keeps the masked value
(`ands`) and uses it again as the constant 1. Retail discards the value (`tst`).
The stores to `g_sourceRect` and all other registers are as in retail.

## Next form (seventh, not compiled)

Put the sign test on the global flag and leave the driver flag as a plain test:

```cpp
static inline int renderTargetEnabled() { return g_enableRenderTarget; }

static inline bool canUseRenderTarget(const glitch::video::IVideoDriver* driver)
{
    return renderTargetEnabled() > 0 && (driver->flags & 1);
}
```

Everything else stays as in form 6. In a small test with unrelated types this order gave
`ldrb; cmp #0; beq`, then `movs #1; tst`, as in retail, with E at about 3650. That lies in the
range the allocator model needs (below). The test covers only the condition, not this function.

If it matches, the unit still needs the static initializer's selection back, only exact functions
selected (`_Draw`, `UpdateAfterMovie` and `displayNumberWithHUDSprite` are not known to be exact),
and a check of `.rodata`.

## Analysis after form 5

Two things were wrong in the render target block of form 5.

1. The last rectangle. Retail stores `size.Width` into `g_sourceRect` before it loads
   `size.Height`. The build loads the height first, because the rectangle constructor
   evaluates both arguments. Member-wise assignment from `size` gives retail's order (form 6).
2. Register allocation. GCC's allocator dump was modelled with a small script that
   reproduces the results of forms 4 and 5. In that model the registers depend on two block
   frequencies: E for the block from the screen size to `addTexture`, and R for the blocks
   after it. Retail's registers appear for R = 6100 with E between about 3500 and 4075 (the
   function entry is 10000), and for other pairs with nearly the same ratio.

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
about 3650 and leaves R at 6100. Form 6 uses this.

## Forms tried

1. Rectangles with four `int` members: 952 bytes, 364 differing. The size agrees only because
   the rectangle copies store their members in the wrong order, which costs four bytes.
2. Rectangles made of two points with a member-wise `operator=`: 948 bytes, 451 differing.
3. As 2 with the unit's real data definitions and shared class views: 952 bytes, 171.
4. As 3 with the condition in an inline helper `return a && b`: 948 bytes, 415. The registers
   are the closest to retail of all forms.
5. As 4 with `if (!a) return false; return b;`: 952 bytes, 140.
6. As 4 with `getFlag(1) > 0` for the second condition and `g_sourceRect` assigned member by member:
   952 bytes, 100 (the patch). Compiled and compared at object level only.
