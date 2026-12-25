# RenderFX::UpdateInput

## Update 2026-12-26 (r45-w7): the reference is a `smart_ptr<const character>`

`current` is now a `smart_ptr<const gameswf::character>` that only holds the reference, and the function works with `focused`. The bytes are the same. The
const is inferred: it gives the reference an instantiation of its own, so that `UpdateCursor` can use the ordinary `smart_ptr<character>` without
stopping the early inlining of the destructor here. See `RenderFXUpdateCursor-research.md`.

## Update 2026-12-25 (r32-w7): matched

The function (0x3b3cf4, 840 bytes) is selected in `tu-menufx` and exact, with attempt 19. The rest of this file is the
history of the earlier attempts; the saved source has been removed.

Three things were open: the slots of the two weights, the order of the loop variables, and the operand order of two compares.

- **Weight slots.** They tie only when the block that sets the weights has another frequency than 185. The pointer is now tested and
  the function left *before* the `smart_ptr` is made (`if (!focused) return; smart_ptr current(focused);`). That return needs no
  clean-up, so GCC adds the early return estimate to the pointer estimate (90% instead of 85%), the block gets 195, and the slots tie.
- **Order of the loop variables.** The SSA names of the split fields come from a stack of released names (see round 30). A
  small script went through the declaration orders, both field orders and the number of released names. Retail's order
  needs eleven names from `forwprop1`: three before the origin matrix, three between it and the distance, five after the
  loop. It also needs the order `up`, `down`, `right`, `left` with the fields `{distance, character}`. The early names stay at three
  when pointers are read into locals and tested there. The others come from a named bool for each button test. Each such
  bool costs one name and no code.
- **`const bool` is not `bool` here.** `forwprop1` does not remove `const bool x = (buttons & 1) != 0`, because the conversion to
  the const type counts as a real one. A plain `bool` is removed.
- **Slot of `up.distance`.** With a struct for the current candidate, copyrename gives its distance the variable of `up.distance`,
  which then gets a new, lower pseudo. Plain locals for the candidate and its distance avoid that.

| Attempt | Change | Size | Result |
| ---: | --- | ---: | --- |
| 17 | locals and early returns, fields `{character, distance}`, five `const bool` button tests after the loop | 856 | `buttons & 2` is saved too early; only four late names |
| 18 | 17 with plain `bool`, each set just before its test | 840 | weights and compares right; `left.character` has the last name, so the zeros are stored first |
| 19 | fields `{distance, character}`, `right` declared before `left`, plain locals for the candidate | 840 | exact |

The named bools are inferred from this effect only. `"clicked"` is a named array, as the other strings of the unit are.

## Earlier attempts

Source (removed after the match): `RenderFXUpdateInput.cpp`, a fragment for the `tu-menufx` unit. The logic starts
from West Coast Hustle's menufx.cpp; Miami also skips the click animation while input behavior bit 0x40 is set.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN8RenderFX11UpdateInputEii` | 0x3b3cf4 | 840 | 840 B, 21 differing bytes outside relocations |

Sixteen attempts in all; see rounds 29 to 31 at the end for the present state. The text up to there describes the older plain
variable form (attempts 1 to 6). The control flow, the block order and nearly all registers equal retail.
Three differences remain, and the first shifts the code after it by a few bytes:

- The loop preheader sets the four pointers before the four distances; retail sets the distances first.
- The stack slots of `weightX` and `weightY` are swapped (12 and 16; retail 16 and 12).
- `originY` is loaded one instruction early, before the store of `originX`.

What the attempts showed:

- Early returns everywhere change the register priorities: `this`, `buttons` and `index` move to the stack (808 B).
  Nested `if` blocks give retail's registers.
- The weights must be conditional expressions. Assigning them with `if` swaps the operands of both products.
- The focus tests must be nested `if`s that return. `(buttons & 2) && down` tests the pointer first.
- The loop bound must use the inline `size()` getter; `m_size` swaps the compare.
- An early return for the consumed event, or declaring `weightY` first, gives identical bytes.
- West Coast Hustle's distance/character pair struct for left and right swaps more comparisons and slots.

## Round 21 (r21-d15): the unchanged form in the present unit

The saved body was measured again in the current `menufx.cpp`, unchanged. Attempts stay at 6. It is 840 of 840 bytes and
now has every instruction of retail at its place except these:

- the slots of `weightX` and `weightY` (12 and 16 here, 16 and 12 in retail);
- the slots of `leftDistance` and `rightDistance` (20 and 24 here, 24 and 20 in retail);
- the order of the zero and distance stores before the loop, and of the zero stores on the empty-list path;
- three instructions at +0xc8, where retail moves `buttons` to r0 and stores `originX` before it loads `originY`.

The preheader stores are emitted in the reverse order of the PHI nodes at the loop head. Here the PHI order is up, down,
left, right, upDistance, downDistance, rightDistance, leftDistance. Retail's stores mean: right, down, up, left,
leftDistance, downDistance, upDistance, rightDistance. The last PHI also gets slot 20 in both cases, so the second and
third points have one cause. GCC inserts PHI nodes in the order of a hash table keyed by the declaration number. That
order mostly follows the declarations in the function, but it can also change with unrelated declarations earlier in
the unit. This was seen on a neutral snippet, where 20 extra declarations moved one PHI from last to first.

Next step if more attempts are allowed: declare the variables in retail's order above. The two weights and the load of
`originY` stay unexplained, so there is no proposal.

Free recheck 2026-12-25 (not counted): RenderFXUpdateInput.cpp in today's tu-menufx: 840/840, 423 differing bytes.

## Round 29 (r29-w3, 2026-12-25): six more attempts, twelve in total, parked

The saved source is now attempt 7: 840 of 840 bytes, 29 bytes differ outside relocations (the old form has 369 by the
same count). The byte counts in this section compare position by position and leave out calls and literal words.

| Attempt | Form | Size | Differing |
| --- | --- | --- | --- |
| 7 | `{distance, character}` pair for all four directions and for the probe | 840 | 29 |
| 8 | West Coast Hustle's order: pairs for left and right only, all variables declared first | 840 | 370 |
| 9 | 7 with the fields swapped (`{character, distance}`), a union for the origin matrix, inline flag helper | 836 | 161 |
| 10 | 9 with plain `distance` and `candidate`, the origin matrix built by placement new, `buttons && !fourth` | 812 | 527 |
| 11 | 10 with early returns for `current` and `buttons`, and `const bool disabled` for the 0x40 test | 836 | 146 |
| 12 | 11 with `character` assigned before `distance`, `if (current.get())` around the body | 840 | 307 |

Confirmed causes:

- **Origin load at +0xc8.** Retail stores `originX` to its slot before it loads `originY`. The load must have a true
  dependence on the store, so the matrix has no usable MEM_EXPR. Placement new in `unsigned int storage[6]` gives
  exactly retail's order (attempts 10 and 11); a union does not. It is the construct of `GetLocalPosition`.
- **Order of the stores before the loop.** It is the reverse of the PHI order, and after loop header copying the PHI
  order is the order of the SSA versions. With pairs, `esra` creates the names and takes released versions from a stack:
  `ccp1` pushes the names that hold the address of a local, then `forwprop1` pushes bools and member addresses. Two
  names are taken for each scalar (join, then loop head), in the order up, down, left, right, last field first. The same
  versions decide the operand order of the four distance comparisons.
- Retail needs these versions at the loop head: distances left < down < 57 < up < right; characters right < down < up <
  left. Attempt 11 has all of these except one: right (26) must be below down (15).
- **Slots of the weights.** Spill slots are sorted by frequency, then by pseudo number. `weightX` has 204 and `weightY`
  203, because 93+93 and 46+139 round differently when they are divided by ten. Retail needs a tie, so its block with
  the weights does not have frequency 185. An early return for `current` does not change this number.

Not explained: which source gives the block another frequency, and which released name puts right below down. Try next:
combine the placement-new origin with attempt 7 (fields `{distance, character}`, probe pair), with the origins declared
after the weights and `originY` last. That should leave the weight slots and the preheader order only.

## Round 30 (r30-w6, 2026-12-25): attempt 13, parked

13. Attempt 7 with the origin matrix built by placement new (`unsigned int storage[6]`), both origins declared after the
    weights: 840 of 840 bytes, 21 differ. The saved source is now this form. The origin loads and the store of `originX` are at
    retail's places. What is left: the slots of the two weights (6 bytes) and the PHI order of the loop (15 bytes,
    including the operand order of the comparisons for up and left).

The version stack was read from the dumps of attempt 13 (`ssa`, `ccp1`, `forwprop1`, `esra`):

- `ccp1` releases, in this order, 132 (`&current`), 26 and 25 (the storage address), 140, 134 and 144. `forwprop1` then releases
  7, 10, 13, 15, 18, 21, 36, 46 and 89: the addresses of `first`, `fourth` and `m_name`, the bools of `current.get()`, `fourth.get()`,
  `!event.consumed`, `buttons & 1` (twice) and `i < size()`.
- `esra` takes them last in, first out: join, then loop head, for up, down, left, right, last field first.

A search over this model (added or missing names, all orders of the four directions, both field orders) gives retail's order only
for the declaration order up, down, left, right with the fields `{character, distance}`, **eleven** names released by
`forwprop1`, and as fifth name from `ccp1` one that is smaller than the fourth smallest of those eleven (15 at present).
So retail's source takes the address of a local very early in the function, or it has at most three address or
bool names before the origin matrix. Two more bools after the origin (for example `isInputEnabled()`, which `SetFocus`
uses) would give the eleven. No construct for the early address is known, so no further form was compiled.
The frequency tie for the weight slots is also still open.

## Round 31 (r31-w8, 2026-12-25): attempts 14 to 16, parked

The saved source is still attempt 13 (21 bytes). All three forms start from it, with the fields `{character, distance}` and `isInputEnabled()` in the last test.

| Attempt | Further changes | Size | Differing | Names released by `forwprop1` |
| --- | --- | --- | --- | --- |
| 14 | `fabsf` through an inline function | 836 | 161 | 12 |
| 15 | locals for the two pointers taken from `controllers[index]` and tested, `if (event.consumed) return;`, `(buttons & 4) \|\| (buttons & 8)` | 840 | 354 | 9 |
| 16 | as 15, with `const bool` locals for `buttons & 4` and `buttons & 8` | 856 | 504 | 11 |

What the dumps show:

- A condition that contains a call (`get()`, `size()`) is first stored in a bool, which is one released name. A test of a local pointer has none.
  The early return for the consumed event has none either, while `if (!event.consumed)` has one. Attempt 15 keeps retail's
  block order, so these changes are free to use. It differs only in the order of the values of the loop and in what follows from it, and in the weight slots.
- `isInputEnabled()` gives three names, not one. They come from the inliner and are higher than the name of the address of `storage` (166 against 164 in
  attempt 16), so `up.distance` gets a higher version than `right.distance`. Retail needs the opposite. The inline
  function is therefore not the source of the missing names unless something else is released after it.
- The front end joins `(buttons & 4) || (buttons & 8)` to `buttons & 12` at once, with no name. With two bool locals the two tests stay apart,
  which retail excludes.
- The inline function around `fabsf` adds no name.

The eleven names are thus possible in this way: at most three before the origin matrix (the addresses of `first`, `fourth` and `m_name`, as in attempt 15),
at least three between the matrix and the computation of `probe.distance` (two are known: the weight test and `i < size()`), and at least two after it with versions
below the address of `storage`. The sources of the others are not known.
