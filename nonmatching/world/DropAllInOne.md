# dropAllInOne(ISceneNode*) (0x30c094, 142 bytes)

Status: nonmatching after 5 attempts (round 8, worker `world`).

Semantics (archived source): if the node has all-in-one state (vtable +200),
walk the intrusive child list (sentinel +244, hook at +4 in each child, so
`static_cast` from the hook adds a null check). For the first child with
state: call vtable +196 with 0 and setVisible(false) (+72), drop the node,
clear the state's first byte and return true. Otherwise drop the node and
return false.

Body code, registers and calls match. GCC 4.4 duplicates the loop test
(header copying) and keeps the found path inline. Retail enters the loop by a
jump to a single bottom test and moves the found path out of line. Tried:
for loop, while loop, explicit `end` local, `continue` form, and swapped
`!=` operands.
