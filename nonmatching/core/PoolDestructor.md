# Pool::~Pool (nonmatching, near match)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN4PoolD1Ev` | 0x2b3cfd | 80 | [PoolDestructor.cpp](PoolDestructor.cpp) |

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Zero match credit.

Semantics:
1. `delete[] buffer; buffer = 0;` The buffer is at +0, and there is no extra if.
2. Delete every Node* in the GameAllocator vector at +24/+28. This calls the external
   `Node::~Node` and then `operator delete`.
3. `clear()`: `finish = start` when they differ.
4. The vector destructor frees the storage with `CustomFree(start, 0)`.

The size and every byte except one instruction match. That instruction is the loop-entry
comparison: retail has `cmp r3, r4` (end, begin) and this build has `cmp r4, r3`.

Attempts: 4.
1. `if (buffer)` guard. Diverged at +0x8.
2. Plain `delete[]`. Only the cmp operand order differs.
3. `nodes.end() != it`. Same bytes; GCC canonicalises the comparison either way.
4. Attempt 2 with `-fno-ivopts`. Same bytes.
