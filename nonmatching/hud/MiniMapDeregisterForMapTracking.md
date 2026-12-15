# MiniMap::deregisterForMapTracking research

Miami Thumb `_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject` at `0x2bbbb1`, 72 bytes.
Adapted from WCH MiniMap.cpp (69988911f45f44aa0abe5305ed57be7161e1d984) with a Miami
reconstruction of the removal path. Flags: the usual Thumb set. External calls:
LevelObject::getMapIcon() const, AnimObject::~AnimObject, operator delete,
CustomFree(void*, int).

Behaviour: if getMapIcon() != -1, walk the tracking list (sentinel at MiniMap+92; node
next +0, prev +4, object +8, marker +12). The first node whose object matches has its
marker deleted, is unlinked, and is freed with CustomFree(node, 0).

Retail does not copy the loop header: after loading the first node it branches (`b`)
to the `cmp r6, r4` test, and the found/removal block sits after the return.

Attempts: 3, all 74 or 76 bytes:
1. For loop with an inner return: the header is copied and removal is inline.
2. Same with an `end` local and swapped operands: same structure.
3. Archived: a `while (node != &tracked && node->object != object)` search followed by
   removal. The search and removal shape matches retail, but GCC still copies the header
   test (cmp+beq, 4 bytes, where retail has a 2-byte `b`), and the object compare is
   `cmp r3,r5` where retail has `cmp r5,r3`.

Next hypotheses: write `object != node->object`; put the search in an inline
find helper; or use an iterator class whose end() is not a simple constant expression.
