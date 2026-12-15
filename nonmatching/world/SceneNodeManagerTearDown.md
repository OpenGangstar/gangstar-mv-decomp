# SceneNodeManager::tearDown near match

Miami Thumb 0x2b3d4d, 72 bytes. Adapted from WCH SceneNodeManager.cpp:210. Externals are Pool::~Pool 0x2b3cfd, operator delete 0x281425 and the STLport map<int,int> `_Rb_tree::_M_erase` 0x2b3cdd. The layout has the pool-index tree at +0 (node count at +16) and the pool pointer vector at +24/+28.

Flags: the usual Thumb set with -mtune=xscale -fno-strict-aliasing. Without -mtune=xscale the bytes are the same.

The compiled object is 72 bytes, the same size as retail. Every instruction matches except the end-of-loop compare and the vector clear:

| Offset | Retail | Candidate |
| --- | --- | --- |
| +0x22 | `cmp r4, r3` | `cmp r3, r4` |
| +0x26 | `ldr r3, [r6, #24]` / `cmp r4, r3` / `str r3, [r6, #28]` | `ldr r2, [r6, #24]` / `cmp r3, r2` / `str r2, [r6, #28]` |

Retail reuses the loop iterator (r4) as the vector end and loads begin into r3. GCC 4.4 instead keeps the reloaded end in r3.

Attempts, all byte-identical:
1. A local iterator, with `if (entry != first) last = first` after the loop.
2. The WCH form: `entry != pools.last` and an inline `clear()`.
3. Swapped compare operands in the loop condition and in clear.
4. Attempt 3 without -mtune=xscale.
5. The STLport `erase(begin(), end())` with a count-copy loop.

Next hypothesis: STLport's real `vector<Pool*, GameAllocator>` iterator types, or an `end()` accessor that the destructor shares, may change the pseudo-register order. The matching SceneNodeManager D1/D2 already use the same tree clear inline.
