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
