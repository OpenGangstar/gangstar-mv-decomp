# Mission::update(int) (0x2e4f58, 648 B) - nonmatching

miami_got_generic_v1 candidate (got-tools v3.5.1). Unit flags as `side-mission-manager-update`.
The census row lists GOTOFF-rodata, RELATIVE-named and a jump table. The tools no longer block on
these. The 6-entry switch table is at 0x5bbbb8, and `CHudManager::s_hudManager` is reached through
a GOT slot.

Every case body has been reconstructed from the listing. The jump table targets are: 0 to the
tail, 1 at 0x2e4fe2, 2 at 0x2e508c, 3 at 0x2e5016, 4 at 0x2e50f2 and 5 at 0x2e4f9c.

The remaining difference is block layout:
- Retail emits `cmp #5; bls dispatch`, with the common tail (the `currentMessage`/timer check
  that calls `setTextToPrint(-1)`) as the fall-through.
- Retail lays the case bodies out in the order 5, 1, 3, 2, 4. The fail path of case 4 is
  cross-jumped into the tail's `setTextToPrint(-1)` block.
- GCC instead emits `bhi tail`, with the dispatch as the fall-through, and a different case
  order. It also duplicates the fail-path `setTextToPrint(-1)`.

The object is 652 B against 648 B retail; measure reports non_reloc_diff 402.

Attempts (5):
1. Natural case order, with `timer = duration = X`. The store order was also wrong; using
   separate `timer = X; duration = X;` statements fixed it.
2. Case labels reordered to 5, 1, 3, 2, 4 in the source.
3. `case 0:` dropped.
4. `default: break;` placed first.
5. `-fno-reorder-blocks` (644 B, still wrong).

None changed the dispatch/tail inversion. The next step is to find the source shape that makes
GCC 4.4's bb-reorder choose the tail as the hot fall-through.

`got_generic suggest` only works once the layout matches. With mismatched layout it maps a relocation onto the
wrong retail instruction ("0x2e4f84: not a Thumb BL/BLX").
