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

## Round 20 diagnosis (r20-layout; the saved form was recompiled unchanged, no new form compiled)

The only differences are the two `base` stores. Retail computes `sl + r9` again in the buffer arm and stores through r6
in the allocation arm. Ours does it the other way round. Everything else, including `adds r3, #16; strb [r3, #1]` against
`strb [r6, #17]`, is equal.

Cause, from the dumps: up to reload both stores have the address `(plus (reg 145) (reg 147))`, whatever the source says.
Reload rebuilds the sum in both arms. `180r.postreload` then replaces it by the block pointer, but only in the arm that
directly follows the test, because it forgets all known values at a label. In our source that is the buffer arm. In retail it is the
allocation arm, so the allocation arm comes **first in the source**. bb-reorder later puts the buffer arm
(90%, pointer test) back in line, which is why the final layout does not show it.

A snippet with other types and another condition (`if (n > 4) A else B` against `if (n <= 4) B else A`, several values in high
registers) shows exactly this exchange of the two addresses, and the split offset (`+16`, `+1`) stays with the `false` store in
both versions. The four earlier forms only varied the address expression per arm. The order of the arms was not among
them, as far as the note shows.

### Proposed form (not compiled), for `src/game/core/memory.cpp`, after `_Znwj` in address order

In `struct StaticBlock`, replace `int unknown10;` by `bool unknown10; bool ownsMemory;` (+0x10 and +0x11; the size stays 20).
`gNumBlocks` and `gBlocks` keep their declarations.

```cpp
// Opens the next memory block, on fresh memory or on the caller's buffer, and makes it current.
MemBlock* StartBlock(unsigned int size, char* buffer)
{
    int index = gNumBlocks;
    StaticBlock* block = &gBlocks[index];
    gNumBlocks = index + 1;
    if (!buffer) {
        block->start = static_cast<char*>(CustomAlloc(size, kMemoryFile, 69, 0));
        block->ownsMemory = true;
    } else {
        block->start = buffer;
        block->ownsMemory = false;
    }
    gBlocks[index].unknown8 = 0;
    gBlocks[index].unknownC = 0;
    gBlocks[index].size = size;
    gCurrentBlock = reinterpret_cast<MemBlock*>(block);
    return reinterpret_cast<MemBlock*>(block);
}
```

Prediction: 148 bytes, both stores as in retail. The spill priorities that decide the high registers count conflicts and
frequencies, which do not depend on the order of the arms, so the other registers should stay. Confidence about 85%.
Attempts: 5, unchanged (one left, but three forms gave identical bytes, so the user's permission is needed).
