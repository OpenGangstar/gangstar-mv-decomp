# GS3DStuff::PrintNodeProperties (0x29697c, 400 B), nonmatching

Source: `GS3DStuffPrintNodeProperties.cpp`, measured inside `tu-gs3dstuff`
with the unit's flags. 6 attempts in all, so the limit is reached.

Attempt 6 is 400 B against 400 B with 6 differing non-relocation bytes (184
of 184 instructions, first difference at 0x80). Everything else agrees: the
frame, the block order, both loops, the pool and the calls.

The only difference is one register swap:

| Value | Retail | Ours |
| --- | --- | --- |
| `count` | sl | r9 |
| end of the indentation text (begin + 2) | r9 | sl |

Measured again, unchanged, with the static initializer and `.bss` layout of
round 8, with and without `-fsigned-char`: still 400 B and 6 different bytes.
For this measurement the two neon maps of the unit were replaced by integer
arrays, because their `std::string` view conflicts with the one used here.

## What solved the earlier puzzle
- The child loop uses `SChildIterator`, whose `operator!=` is `!(a == b)`, so
  its header is not copied, while the plain `for` over `depth` is copied. No
  `-fno-tree-ch` is needed.
- The string is a real `std::string` view: the base constructor allocates 16
  bytes, `operator+=(const char*)` calls `_M_append(text, text + strlen(text))`.

## Lead
In the IRA dump the text end has priority 720 (cost 7928) and `count` has 633
(cost 8240). The higher one is coloured first and takes sl. Retail needs
`count` above the text end. The child loop runs at half the frequency of the
`depth` loop because `if (recursive)` is predicted at 50 %, so a form that
raises the frequency of the child loop, or shortens the live range of
`count`, should flip the pair.

## Earlier attempts (5)
1. WCH form plus `-fno-tree-ch`: 396 bytes, non_reloc_diff 199.
2. `while ((child = child->next) != end)`: 404 bytes, list loop copied.
3. `ChildLink` derived-hook iteration: 388 bytes.
4. Guarded do-while depth loop plus `-fno-tree-ch`: 400 bytes, non_reloc_diff 108.
5. `count` uninitialized: unchanged.

## Diagnosis r21-d5 (saved form recompiled unchanged; the proposed form is not compiled)

The two exchanged registers follow the allocation priority. Wrapping the depth loop in `if (depth > 0)` leaves no instruction, but raises the entry probability of the loop to 73 % and rescales the other frequencies. The predicted priorities then give retail's order. Confidence is medium.

Attempts: 6 compared with retail, plus 22 counted for reduced snippets that repeat part of this function (the counted loop and the end of the function). The limit is reached.

## Round 21: the approved extra attempt (attempts so far: 29)

The count is the 6 above, 22 snippets of round 21 that repeated statements of this function, and this one.
The user approved one compile of the saved body with `if (depth > 0)` around the depth loop. Patch against the
unit's source: `GS3DStuffPrintNodeProperties-29.patch`. As the approved text asks, the unit's existing `std::string` view is
used, with `operator+=` and `_M_append` added; the other selections of the unit keep their bytes.

Compiled inside `tu-gs3dstuff` with the unit's flags: 400 of 400 bytes, 103 bytes differ outside relocated fields. It is
further from retail than the saved form (6 bytes). The instructions and the block order agree, but the registers moved too far:

| Value | Retail | Saved form | This attempt |
| --- | --- | --- | --- |
| `count` | sl | r9 | r7 |
| indentation text (begin) | r7 | r7 | sl |
| end of the text (begin + 2) | r9 | sl | r9 |
| end of the child list | r7 | r7 | sl |

- `count` was expected to pass the text end only. It also passed the text begin, so it takes the low register r7. The
  high registers for the text cost extra moves (0xb4 to 0xc4), and the low `count` saves the same number.
- Two pairs around the inlined string constructor are also scheduled differently: `adds r0, r5` comes before
  `movs r1, #16` (0x9c), and the load of `depth` comes after the `strb` (0xae) instead of before it.
  The cause was not checked. The string view differs from the one of the saved measurement (the constructor goes
  through an allocator argument and `_STLP_alloc_proxy`), so that may be the reason.

The guard is therefore too strong or not in the original. The alternative named in the proposal (`if (recursive)` predicted
at 61 %) has not been tried.

## Round 24 (r24-d2, diagnosis, no attempt used)

`GS3DStuffPrintNodeProperties-29.patch` was rebuilt unchanged: 400 bytes. The six-byte form was not rebuilt. No proposal. For the six-byte form the open question is
still the priority of `count`, 633 where retail needs a value between those of the text end (720) and `depth` (825). A 61 % prediction of
`if (recursive)` would give about 757. GCC only makes that prediction if the other branch leads straight to a block that ends in the return, and here
the destructor of the string stands in between. No source form that removes it was found. The attempt count does not change.

Free recheck 2026-12-25 (not counted), `GS3DStuff::PrintNodeProperties` (0x29697c): `GS3DStuffPrintNodeProperties.cpp` in today's `tu-gs3dstuff`: 400/400, 6 differing bytes.

## Round 29 (2026-12-25, 3 attempts, total 32): parked

All forms were compiled in `tu-gs3dstuff` with a separate copy of the string view of the saved body.

| Form | Result |
| --- | --- |
| Saved body with `if (depth > 0)` around the depth loop (attempt 29 with this string view) | 400/400, `count` goes to r7 as in attempt 29, so the string view was not the reason |
| Saved body, string classes declared `extern template` | 400/400, 6 bytes, identical to the saved form |
| The same, with a user-written `~basic_string` that calls an empty `_M_destroy_range` | 400/400, 6 bytes, identical to the saved form |

Confirmed in the dumps: IRA gives `count` 633, the text end 720 and `depth` 825 in all three forms with 6 bytes. In the `profile`
dump, `if (recursive)` stays at 50 %, because the block with `_M_deallocate_block` and the block with `return` are still separated by a
label. The label is there whether the destructor is inlined early or late.

Next: a form that changes the cost of `count` or of the text end without a guard. The destructor and string-view
variants are exhausted.
