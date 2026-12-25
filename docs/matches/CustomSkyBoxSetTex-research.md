# CustomSkyBoxSceneNode::setTex (0x2dd154, 364 B): matched

## Update 2026-12-25: matched (r31-w6, attempts 15 and 16)

The function is now in `src/game/rendering/CustomSkyBoxSceneNode.cpp` and selected in `tu-custom-sky-box-scene-node`.

- The three wrap setters are one function of the engine, `ITexture::setWrap(E_TEXTURE_CLAMP)`. Retail has a clone of it at 0x4cc0f0 (`.clone.1`,
  CSkyBoxSceneNode.cpp), with the value 2 folded in.
- The cause was the estimate of the two reset blocks, not the frequency of the main path. Inlined early, the value is the constant 0 when the branches
  are estimated, and `x != 0` has no prediction (50%). If `setWrap` is still a call at that point, its own estimate of `field != wrap` (72%) stays. The two
  blocks then run at 2199 instead of 1527, and the texture pointer outweighs the flags word.
- `-finline-limit=72` allows 35 statements in a function that is inlined before the estimate. Attempt 15 (three plain updates) counts 30 and is inlined
  early: 364 bytes, 41 different. Attempt 16 updates the word in two steps and masks the value, which makes 36. The interprocedural
  constant pass then makes a clone with the value 0 folded in, which is local and has a single caller, so it is inlined after the estimate and leaves no symbol.
  (Without a constant argument a large COMDAT function stays a call, see `nonmatching/combat/WeaponShoot.md`.) All 364 bytes agree.
- The two steps and the mask are inferred. Any body of 36 or more counted statements with the same result would do.
- `__builtin_expect` in the texture pointer's destructor is not needed.

The standalone source of the earlier attempts was removed; the history below refers to it.

## Earlier research

Source: `CustomSkyBoxSetTex.cpp`. Externals:
- std::operator==(string, const char*) and string::_M_assign
- strlen (PLT)
- Application::GetInstance and CTextureManager::getTexture
- intrusive_ptr<CMaterial> D1
- CMaterialRenderer::getParameterID
- IMaterialParameters::setParameter<SColor/float/intrusive_ptr<ITexture>>
- IReferenceCounted::drop

Status: nonmatching, 6 of 6 attempts used. The kept attempt (6) compiles to 364 B with every
instruction, constant and branch in retail's place. The only difference is two exchanged registers in
the texture wrap resets (0x110 to 0x146): retail keeps the texture pointer in r3 and the flags word in
r2, ours the pointer in r2 and the flags in r3. This is an unlinked object comparison.

## Attempts

1. Unsigned-int and enum bitfields: byte access, where retail uses word access.
2. Explicit u32 masks through the intrusive_ptr: 364 B.
3. The same through a raw pointer: 356 B.
4. A third setter: 364 B. See below.
5. `if (skyNode && textureName != name) { ... }`: same bytes as 4.
6. Two separate early returns, and `__builtin_expect(px != 0, 0)` in the texture pointer's
   destructor: retail's block order, with the epilogue after the early exits.

## The third setter

`Map::setMap` (0x2bb218, now matched in `src/game/hud/Map.cpp`) calls the same setters with 2. The listing
there has a third store, to bits 24-26 with dirty bit 0x40, behind a test of bits 21-23. That test
fits a third setter that checks the second setter's field:

    if (((flags >> 21) & 7) != value) { ...bits 24-26 = value; dirty |= 0x40; }

With 0, as here, GCC removes the block after the shift and the dirty value have already been shared.
That gives retail's `lsrs #21; tst #7` and the zero-extended dirty value, which no two-setter form
produced.

## Register swap

In the IRA dump of attempt 5 the flags word (`prephitmp`) is taken from the colouring stack just before
the texture pointer, so it gets r3. Retail needs the opposite order. The cause was not found.

Recompiled unchanged with `-finline-limit=72` (see `docs/matches/MyBillboard-destructors.md`), attempts 4 and 6 give
the same instruction counts as without it.

## Diagnosis (r21-d10, 2026-12-24)

The register swap is a rounding effect in IRA. The texture pointer and the flags word are both trivially
colourable, so IRA orders them by their summed register frequency. With F the frequency of the main path and
f that of a reset block, the pointer has 2F + 6f and the flags word 3F + 4f. GCC computes each term as
`block frequency / 10`, rounded down. Here F = 3054 and f = 1527, so the sums are 610 + 912 = 1522 and
915 + 608 = 1523. The flags word is higher by one, is coloured first and gets r3.

When F / 10 is even, the sums are equal, and the higher allocno number is pushed first. The pointer is then
coloured first and gets r3, as in retail. The same happens if the second reset is more likely than 50%.

F comes only from the two early tests:
- two early returns, or nested ifs: 78.4% x 39.0% = 3054 (odd, attempt 6);
- one `&&` or `||` condition: 3898 (odd, attempts 4 and 5).

This explains why all of these forms show the swap. Retail needs another probability for one of the early
tests, for example 2722 or 3505. No natural form with such a value was found, so there is no proposal.

## Attempt count of setTex corrected to 11 (r21-d10)

One snippet file with five forms repeated the guards, the assignment and the call sequence of `setTex` to measure block frequencies. Each form is counted: 6 + 5 = 11. They exceed the limit of six and had no permission from the user.

Free recheck 2026-12-25 (not counted): `CustomSkyBoxSetTex.cpp` in today's `tu-custom-sky-box-scene-node`: 364/364 bytes, 13 differing bytes.

## Return visit 2026-12-25 (r29-w3): parked again, no new form (attempts so far: 11)

The saved form was rebuilt with dumps; the round 21 cause holds. The two resets add one reference more for the
pointer than for the flags word, so the pointer wins only if `f1/10 + f2/10 >= F/10` with F the frequency of the main
path. That needs an even F/10 (F = 2722, 2900 or 3505 would do; ours is 3054).
- 2722 needs a null test without the early-return estimate, 3505 one whose next block shows no call. Both need a block
  in front of the shared return or of the string compare, and retail has no trace of one.
- `skyNode` as an intrusive_ptr would change the first estimate, but the exact constructor stores it as a raw pointer.
- Attempt 6 changed two things at once: separate returns and `__builtin_expect` in the destructor. The final
  `bne; b` at 0x14c is only a far branch, so the hint may not be needed. This does not touch F.

## Round 30 (r30-w6, 2026-12-25): attempts 12 to 14, parked

All three add an inferred object for the whole function with an empty inline destructor (`FunctionScope`), which elsewhere removed the
early-return estimate. The saved source stays the best form.

| # | Form | Size | Differing | Main path frequency F |
| --- | --- | ---: | ---: | ---: |
| 12 | saved form plus the object | 364 | 13 | 3054, as before |
| 13 | one condition `skyNode && !(textureName == name)` plus the object | 364 | 253 | 3898; the epilogue moves to the end |
| 14 | nested `if` statements plus the object | 364 | 13 | 3054, as before |

The object leaves no trace here: the edges of both early tests still lead straight to the return block and keep the early-return estimate. In
attempt 13 the condition contains a call, so it becomes a joined bool; the first test then has 69.8% and the second 50%, but the test of the bool
gets 39% of 10000. If both nested tests lost the early-return estimate, F would be about 2025, which has the even F/10 that retail needs.
Attempts so far: 14.
