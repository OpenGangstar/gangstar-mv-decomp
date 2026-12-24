# TouchScreenBase::getDimension() const (0x36714c, 168 B)

## Update 2026-12-25: matched (r29-w5)

The function is in `src/game/input/TouchScreenBase.cpp`. Attempts: 8 (2 in this visit).

- Attempt 7: the saved form with two independent `if`s instead of the nested one. This gives retail's block order: the `right < left` path is threaded past
  the second test, whose taken edge then has 100 percent. The registers of the ordered values were still wrong.
- Attempt 8, exact: `_validate` with the `std::min` / `std::max` style helpers (WCH's `Rct.h`), and the four virtual calls written directly as the
  arguments of `Rct<short>(...)` in the return statement.

Why the named locals matter: GCC only gives two values the same register when leaving SSA form if they have the same base variable. With named
locals `left`, `top`, `right`, `bottom` the renaming pass refuses to merge two different user variables, so an ordered value could only share a register with
one of its two sources. Without named locals all values get one base variable, and the ordered left edge shares the register of the right one, as
in retail.

`Rct<short>` no longer needs its explicit instantiation, so its D2 destructor is not emitted and the `discarded_definitions` row is gone.

The older notes follow.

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

## Diagnosis, worker r21-d24 (no attempt used)

The saved form was rebuilt unchanged (168 of 168 bytes). Retail agrees with `std::min` and `std::max` semantics
(`b < a ? b : a` and `a < b ? b : a`) and with the evaluation order left, top, right, bottom. Both arms are in line there. In the
saved form two traces compete with an equal 50% edge, and the longer one wins, which puts the x arm out of line. The 12
extra bytes of the 180-byte forms are a copy of the y test that block reordering makes. The cause is probably which
values are merged when GCC leaves SSA form. No source form was found, so there is no proposal.

Free recheck 2026-12-25 (not counted): `TouchScreenBaseGetDimension.cpp` in today's `TouchScreenBase.cpp`: 168/168, 64 differing bytes.
