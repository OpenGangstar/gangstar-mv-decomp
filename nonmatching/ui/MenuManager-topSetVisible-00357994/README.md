# MenuManager::topSetVisible(bool) — not credited

- Symbol `_ZN11MenuManager13topSetVisibleEb`, Thumb 0x357995, 68 bytes. GOT-free.
- Source `MenuManagerTopSetVisible.cpp` is the full family source from the
  `menu-manager-localization` experiment. Its updateLocalization and popAll are
  verified EXACT in `src/game/ui/MenuManagerLocalization.cpp`. Only topSetVisible
  is unmatched. It is adapted from WCH `src/game/ui/MenuManager.cpp:428`.
- Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions
  -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`.
  External functions: `_ZNK11MenuManager8getDepthEv` 0x354979,
  `_ZN6MenuFX15GetCurrentStateEv` 0x3b0b51, `_ZN7gameswf13free_internalEPvj` 0x377865
  (hashes from `symhash.py`).
- Miami inlines `gameswf::weak_ptr<character>::get_ptr()` on MenuFX::State+72/+76:
  m_proxy at +72, m_ptr at +76. The proxy holds a ref count at +0 and an alive byte at +4.
  It then stores the visibility byte at character+171.

## Attempts (full verifier)

| # | weak_ptr / drop_ref form | Result |
|---|---|---|
| 1 | `if (m_ptr && !alive)`, plain smart_ptr assign, `if (--rc == 0) delete this` | size 72 vs 68 |
| 2 | nested `if (m_ptr) { if (alive == false) ... }`, gameswf-style `set_ref` | 68 bytes, diff at +0xc |
| 3 | `&&` form with `set_ref` | size 72 vs 68 |
| 4 | nested `!alive`, `rc--; if (rc == 0) delete this` | 68 bytes, diff at +0xc |
| 5 | `&&` form, `if (--rc != 0) return; delete this;` | size 72 vs 68 |

## Remaining difference

This is a block-layout problem. Retail puts the whole not-alive path out of line after
the return: decrement, then `bne` over the `free_internal` call, then store zero to
+72/+76, then branch back. The `&&` form gets the outer layout right. It still moves the
free call into a separate tail block, which adds 4 bytes. The nested form keeps the
not-alive path inline.

## Next hypothesis

In retail the not-alive region seems to have zero estimated frequency, so the blocks stay
in source order. One cause could be an `assert` that is compiled in but noreturn, though
no call to one appears. Another could be a cold attribute or `__builtin_expect` in the
gameswf weak_ptr. A third could be the delete going through an inline `ref_counted` base
with a virtual destructor that was devirtualised. Try `__builtin_expect(!alive, 0)`
first.
