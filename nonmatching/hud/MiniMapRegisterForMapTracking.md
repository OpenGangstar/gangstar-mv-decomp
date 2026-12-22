# MiniMap::registerForMapTracking (0x2bbcc4, 124 B): nonmatching, list search loop

[MiniMapRegisterForMapTracking.cpp](MiniMapRegisterForMapTracking.cpp) uses the
right list layout: the sentinel is at +92, and nodes are
{next, prev, object, icon, flag} in 20 B allocated by `CustomAlloc(20)`. The
icon is allocated by `new` at MiniMap.cpp:90. The second form reaches 124 B.
Retail rotates the duplicate search loop with an initial `b` to the
`cmp it, end` test, keeps the iterator in r4 and the sentinel in r2, and compares
`object, node->object`. Our GCC peels the first test and assigns different
registers. Retail probably iterates an stlport `std::list` (`begin()`/`end()`).
Two forms were tried: a `for` with an early return, and a find-style `while`
with a cached tail pointer.
