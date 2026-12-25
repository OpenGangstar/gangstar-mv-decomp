# CStreamTextureManager::Update(int) (0x2e1970, 488 B) - nonmatching

## Update 2026-12-25: matched (r31-w4, 3 more attempts, 17 in all)

The function is byte-exact in `src/game/rendering/CStreamTextureManager.cpp` (unit `tu-c-stream-texture-manager`). The rest of this
note is history; the nonmatching source it names was removed.

The last change to form 12 keeps the test of the second loop in a named bool:
`const bool outdated = texture->m_dayNightMode == 1 && texture->m_nightActive != night; if (outdated) {`.

| Form | Result |
| --- | --- |
| 15. Form 12 with one `texture` variable for both loops | 488, same 4 bytes, index name 186 |
| 16. Form 12 with the test in an inline member `needsSwitch(night)` | 488, same 4 bytes, index name 191 |
| 17. Form 12 with the test in a named bool | exact, index name 79 |

Cause, followed through the dumps (`copyprop2`, `vrp1`, `ch`, `dom1`, all with `-details-vops`):

- The index name that ivopts takes is the 26th name that `ch` pops from the free list: 24 for the first loop header, then the copy of `i`,
  then the memory PHI. The names at the end of that list are the ASSERT_EXPR names of vrp1, in block order, so the first
  asserts in the function (the `this` asserts, numbered from the copies in the last `erase`) decide the operand order.
- A bool that joins an `&&` leaves an extra join block with one PHI per memory tag. `mergephi2` releases those names, and that shifts the
  list by enough to reach a name below the size.
- The number of memory tags matters too. GCC groups them into one partition while the estimated virtual operands exceed 500. The
  inline member of form 16 reads `texture` once less, which gives exactly 500, one tag more, and undoes the shift.

The bool is inferred: it is the form that reproduces retail's order, and its own test leaves no instruction.
The pool vector's growth function is a specialization of the shared `_M_insert_overflow`, because retail has it inlined in `GetFreeTexture`.

Source: `CStreamTextureManagerUpdate.cpp`, a copy of the TU source with the
function added. Flags: those of unit `tu-c-stream-texture-manager`.

Status: 6 of 6 attempts used. Ours is 488 B, like retail. Layout, registers
and literals agree. The only difference is the operand order of the two size
tests of the loop over `m_textures`:

| Offset | Retail | Ours |
| --- | --- | --- |
| 0x178 | `cmp r5, r3`; `bcs` | `cmp r3, r5`; `bls` |
| 0x1ba | `cmp r5, r3`; `bcc` | `cmp r3, r5`; `bhi` |

## Attempts

| Form | Result |
| --- | --- |
| 1. Streamed branch first | 484 |
| 2. Start branch first, `--i` before the end test | 484, block order fixed |
| 3. `if (m_current && ...)` instead of a `continue` | 484, last branch fixed |
| 4. A shared index with the size on the left | 484, no change |
| 5. Three nested ifs for `m_current`, `isStreamed()` and `stream()` | 496, the first test gets 14% and the exit moves |
| 6. `if (m_current && !isStreamed())` with `stream()` nested (this file) | 488, only the two compares differ |

## Why

- Block order: the call of `memmove` in the last erase is out of line in
  retail because its region is cold. An if whose false edge goes to the loop
  header gets the loop branch heuristic (14%). With all three conditions in
  one `&&` this applies once; nesting only `stream()` applies it twice, which
  also gives retail's high registers.
- Compare order: GCC puts the lower SSA version first. ivopts rewrites the
  unsigned copy of the signed index as a new name (`i.4_476`), which is higher
  than the size (`D.3010_139`). In the first loop the index is not a simple
  induction variable, so the old name stays and the order is that of retail.

## Analysis of 2026-12-24 (one extra attempt allowed by the user, not used)

- An `unsigned int` index in the second loop, converted to `int` for the element
  access, cannot match: the conversion there and back folds away. One index is
  left, and the copy in r6, which retail has, is lost.
- An accessor for the size does not help. The size already comes from the inline
  `size()`, and no name of the inlined code can be above the index name that
  ivopts makes.
- That index name is a recycled one. ivopts takes the last name that `dceloop1`
  freed: `MPT.437_476`, the dead memory PHI of the last block, which jump
  threading in `dom1` made for the edges that go straight to `isStreamed()`.
  Every form with this block order has that block. The test has retail's order
  if the PHI gets a name below the size (139). `ch` made the names 475 to 482
  and freed them again, and `dom1` took them. For lower names, about eight
  more names must be free when `ch` runs. No source form with that effect is
  known.

Free recheck 2026-12-25 (not counted): `nonmatching/rendering/CStreamTextureManagerUpdate.cpp` in today's `tu-c-stream-texture-manager`: 488/488, 4 differing bytes.

## Visit of 2026-12-25 (r29-w8): 2 attempts, 8 in total

Both changed only the vector helpers, to free more SSA names before `ch`. Both give 488 B with the same 4
differing bytes, so the visit stopped (three forms with identical bytes).

7. `erase(T*)` in STLport's real shape: `if (position + 1 != end()) copyPointers(position + 1, finish, position,
   __true_type())`, then `--finish` and `return position`.
8. Form 7 plus `operator[]` as `*(begin() + index)`, `push_back` through a placement `copyConstruct`, and an
   empty `destroy` call in `erase`.

The recycled index name does move: `i.4_476` in form 6, `i.4_177` in form 8. The size is `D.3160_142` there. So
the helpers do decide the name, and it has to come out below the size (142 or less). Next visit: count names in
the ivopts dump of a candidate first (`i.4_N = (unsigned int) i`), and look for helpers in the start loop that
leave one more low name free last.

## Visit of 2026-12-25 (r30-w4): 6 attempts, 14 in total, parked

The saved source is now form 12. The four differing bytes are the same as in form 6, but the index name is one step away from a low one.

| Form | Result |
| --- | --- |
| 9. Form 6 with one `texture` variable for both loops | 488, same 4 bytes, same names |
| 10. Form 6 with `continue` after `elapsed = 0` | 492, frame setup and tail change |
| 11. `if (!m_current && m_toStream.size() != 0) {...} else if (!m_current) {...}` | 496. Both size tests have retail's order (the freed name is 79), but the `&&` with a call is evaluated through a temporary, which changes the block frequencies and with them r6 to sl |
| 12. Form 6 with STLport's helpers (`_M_erase` with a tag, `__copy_ptrs`, `__copy_trivial`, `_Copy_Construct`, `operator[]` as `*(begin() + index)`) and `m_current->Start()` | 488, same 4 bytes; saved |
| 13. Form 12 with `m_textures[i]->` in both tests of the second loop | 500, both size tests have retail's order (name 85), but the store to `texture` forces two loads to be repeated |
| 14. Form 12 with an index variable per loop | 488, same 4 bytes, same names |

Confirmed in the dumps (`-fdump-tree-all-vops`):

- The index name is the memory PHI `MPT` of the last block. `dom1` makes that PHI from the names that `ch` used as
  temporaries, and `ch` takes them from the names freed by `copyprop2`. Those are the copies that `fre` leaves for
  redundant expressions (repeated loads, casts and address calculations).
- In form 12 the temporaries of `ch` are 126, 186, 188, 187, 177, 168, 167 and 438 (not all of this order is certain). The PHI gets the
  second one, 186. The size is 142, so the first one, 126, would give retail's order.

Next: form 12 with one more redundant expression in `Update` (a repeated load or cast that `fre` removes), without a
store in between. Check `copyprop2` and `ivopts` with `names` 126 and 186 in mind. Forms 11 and 13 show that the compare does turn.
