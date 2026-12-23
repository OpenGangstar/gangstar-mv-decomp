# StartBlock (0x281734, 148 B), nonmatching

Candidate: `MemStartBlock.cpp`. Under got-tools-v2 `--measure`, the size is
equal and `non_reloc_diff=66`. The only difference is which address
expression each branch uses for the `base` store:

- In the caller-buffer branch, retail stores `base` through a freshly
  computed `gBlocks + index * 20` (sl + r9), and `ownsMemory` (+0x11)
  through the cached block pointer.
- In the allocation branch, retail stores the `CustomAlloc` result
  (memory.cpp, line 69, hint 0) through the cached block pointer.

GCC CSEs `&gBlocks[index]` and `block`, and always picks the opposite
assignment. Writing either branch with either form gives the same output.
A post-increment index with `gBlocks + index` is worse (94).

Settled facts:

- `MemBlock` is 20 B: base, capacity, used, overflow, then two bools at
  +0x10 and +0x11.
- `gBlocks` is a 16-entry array.
- The tail stores `used`, `overflow` and `capacity` through
  `gBlocks[index]`, then sets `gCurrentBlock`.

## Attempt count: 5 (limit 6)

Four forms combine two branch shapes with two address forms and give identical bytes. A fifth,
with a post-incremented index, was worse.
