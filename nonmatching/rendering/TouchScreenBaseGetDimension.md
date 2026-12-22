# TouchScreenBase::getDimension() const (0x36714c, 168 B), near match

- Unit shape: GOT (miami_got_generic_v1). `_ZTV3RctIsE` is a named RELATIVE slot.
  Four virtual bound calls (slots 3, 5, 4, 6), then an inline `Rct<short>(l, t, r, b)`
  whose `_validate()` is inlined.
- Source here: nested min/max written explicitly (`orderedLeft = right;
  orderedRight = left; if (!(right < left)) { orderedLeft = left; if (left < right)
  orderedRight = right; }`, same for top/bottom).
- Best result: 168 = 168 bytes, non_reloc_diff 64, first diff at +0x46.
  The control flow now matches retail. What differs is the scheduling of the
  initial ctor stores and the sign extends (retail stores the vtable last before
  the four `strh`; compiled stores it first).
- Attempts (6/6, round 13):
  1. WCH `Rct.h` `_validate` with reference `minimum`/`maximum`: 180 B. Jump
     threading duplicates the y block.
  2. Swap-based `_validate`: 136 B.
  3. WCH form with assignments reordered right/left/top/bottom: 180 B, no change.
  4. By-value `minimum`/`maximum`: 176 B.
  5. `maximum` computed before `minimum`: 180 B.
  6. Explicit nested form (this file): 168 B, size matches.
- Leads: keep form 6 and vary the ctor (body assignments instead of an
  init list, or `_validate` as a separate inline non-member), or load the
  four bounds into a `Rct` through a temporary.
