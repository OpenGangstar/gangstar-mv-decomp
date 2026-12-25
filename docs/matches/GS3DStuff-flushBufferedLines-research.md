# GS3DStuff::flushBufferedLines (0x293a54, 288 B): research record

Update 2026-12-25: matched in `src/game/rendering/GS3DStuff.cpp` (round 29, 2 attempts, 8 in total).

The matching form combines forms 5 and 6 below:
- The inline helper `getSolidMaterial`, used here and in `draw`, stays a call at the first inlining step.
- `resize` has STLport's full shape: a default value, `erase` for a smaller size and `insert` for a larger one. Retail proves the insert arm:
  the unit has clones of `_M_fill_insert_aux` for all three element types (0x291aa0, 0x29185c, 0x2919ac). `insert` and what it calls disappear here,
  because the count is zero. With this, sl and ip agree (form 7, 288 bytes, only r2 and r3 of the color vector exchanged).
- `erase` ends as in STLport: it copies the elements behind the hole and destroys the old tail, with `memmove` and no destroy
  step for `unsigned short`. All of it is folded away, but the released SSA names decide the order of the two names that partial
  redundancy elimination makes for the color vector, and so the last compare and the two registers (form 8, the match).

`SColor()` is an empty constructor, as in other units of this project. The names `getSolidMaterial`, `copyElements` and
`destroyRange` are ours.

# Earlier notes (the source files and patches they name were removed)

Status: 6 attempts, at the limit. The best form is `GS3DStuffFlushBufferedLines.patch`, which applies to
`src/game/rendering/GS3DStuff.cpp`. It compiles to 284 bytes. The blocks, their order and nearly all
instructions are those of retail. With the patch, `GS3DStuff::draw` compiles to the same listing as before.

## What is left

| value | retail | patch |
|---|---|---|
| number of queued colors, read again after the drawing block | sl | ip |
| the constant 0xaaaaaaab of the position count | ip | sl |
| end pointer of the color vector | r0 | r1 |
| start pointer of the position vector | r1 | r0 |

The two bytes that this saves twice and the literal offsets follow from the first two rows.

## The sixth form: a helper used by two functions

Retail calls createMaterialRenderer from two functions of this unit, `draw` and flushBufferedLines, and both use
the same sequence as engine functions elsewhere (test the stored id against 0xffff, create the renderer, get
the material). In the patch this sequence is an inline member of CMaterialRendererManager. Its name is inferred.

With two callers GCC's early inliner refuses it ("code size would grow by 17 insns"), so it is still a call
when branches are predicted. The block after the color test then contains a call, and GCC gives it 29%
instead of 50%. That lowers the weight of the driver pointer, and the allocator hands out the registers as in
retail: color offset r5, manager and position offset r7, index offset r8, driver sl. A helper that returns
only the renderer id is small enough to be inlined early, and has no effect.

The remaining swap of r0 and r1 depends on the weights of the two pointers. The end pointer is ahead of the
start pointer as long as the drawing block has more than about 21%. So retail's block may be rarer than 29%.
A second predictor of 39% on the same branch would give 20.7%, but no source for one is known. Whether this
also moves the color count to sl was not worked out.

## Earlier forms

- Forms 1 to 4: the sequence written out, with `clear()` as a size-checked erase, a signed `size()`, or a
  named material local. All have other registers.
- Form 5 gave `resize` the layering of STLport: a default value, `erase` that returns an iterator, and an
  `insert` arm. `resize` is then too large for the early inliner, the color test is followed only by calls
  and the return, and GCC expects it to be true (61%). It puts the drawing block in line, while retail has it at
  the end. Forms 5 and 6 were not combined.

West Coast Hustle has no counterpart.

## Attempt count (r21-d18)

Six attempts are used: the five earlier forms and the sixth described above. Ledger entries that say 5 are out of date.
