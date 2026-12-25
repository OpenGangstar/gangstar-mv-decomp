# GS3DStuff::PrintNodeProperties (0x29697c, 400 bytes): research history

## Update 2026-12-25: matched (attempt 37, 2 attempts in this visit, r31-w3)

The type test is written the other way round: `if (type != A && type != B && type != C && type != D) { trace; count = 0; } else { count = 1; }`.
The rest is the saved body, on the unit's own `std::string` view. The exact source is in `src/game/rendering/GS3DStuff.cpp`.

Why it works. A condition that contains calls goes through a temporary bool, and vrp1 later threads the jumps over the block that tests
it. If all incoming edges are threaded, the target of the *first* incoming edge keeps the original block and the other targets get
new blocks at the end of the function. The original block then gets the frequency of one single edge, a new block gets the sum of its edges.
With `a || b || c || d` the first edge is one of the four "known type" edges, so the block with `count = 1` got 225 instead of 813. That made
`count` too cheap (cost 8240). With the negated `&&` form the single edge to the trace comes first, the four others are summed, and the cost of
`count` is 8720, inside the window that round 30 had computed (8590 to 9080).

Attempt 36 tested the cost alone: an else-if chain with `count = 1` in each arm also gives 838 + 62 and retail's sl and r9, but it puts the
`count = 0` block before the `count = 1` block, so the scratch registers rotate differently (18 bytes).

The older text below is kept as it was. The two files it names were removed; they are in Git history.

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

## Round 30 (2026-12-25, 3 attempts, total 35): parked

The saved body was rebuilt unchanged on today's unit: 400/400, 6 bytes. New forms, each a change of the saved body:

| Attempt | Form | Result |
| --- | --- | --- |
| 33 | `"  "` as a literal, not the named array | 400/400, the same 6 bytes |
| 34 | `if (!recursive) return count;` before the child loop | 400/400, the same 6 bytes; the test still has no prediction (50 %) |
| 35 | the indentation loop in an inline helper that starts with `if (depth <= 0) return;` | 400/400, 103 bytes; the guard is predicted at 81 % (positive opcode and early return), `count` goes to r7 as in attempt 29 |

What `pri` in the IRA dump is: cost / (conflicts left + 1), where the conflicts include five hard registers. The lowest is pushed first and
coloured last. This gives exact conditions, better than the window of 720 to 825 named above:

- At the moment `count` is pushed (633 = 8240 / 13) the text end stands at 7928 / 12 = 660, because the two conflict with each other.
  Retail needs the text end to go first and `count` next. So `count` needs a cost between about 8590 and 9080 where it now has 8240.
- One reference costs 8 times the frequency of its block (of 1000). The child loop holds 7280 of the 8240, the rest is the two assignments
  and the return. One more reference at the frequency of the function's main path (+720), or two at half of it, would be right.
- By the frequency of the child loop alone, `if (recursive)` would need between 52.5 % and 55.5 %. The 61 % of an early return is too much:
  `count` would then pass `depth` as well.
- By the depth loop alone, its body would have to run between 4 % and 11 % less often. A guard of 73 % or 81 % is far too strong.

Next: a form with one more use or definition of `count` on the main path that leaves no instruction, for example a copy that the
register allocator removes. Guards of the depth loop and early returns are exhausted.
