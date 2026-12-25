# Application::Application C1/C2 (0x2859f4 / 0x285ab4, 192 B each): near match

## Update 2026-12-25: matched, both constructors (attempt 13, r29-w6)

`src/game/app/Application.cpp`, unit `tu-application`, 192 bytes each at 0x2859f4 (C1) and 0x285ab4 (C2). One attempt in round 29.

The list constructor value-initializes its node before it links the node to itself: `AppList() : node() { node.prev = node.next = &node; }`. This is the
form that matched the `MiniMap` constructors. The value-initialization clears the node as a whole, so the tree passes keep it, and only the RTL passes remove
the two dead stores. The zero stays live in a register before the lists, as the round 21 diagnosis required.

The history below is unchanged.

- Flags: calibrated GCC 4.4.0 flags plus `-fno-rtti`, the same as the EXACT destructor unit `application-lifetime`.
- Size: the object is 184 B; retail is 192 B. The first difference is at +0x10.
- Retail loads the first list sentinel offset `0x1799c` into r1 right after the `glf::App` constructor call. It then steps r1 by 4 through the four list sentinels and reloads `0x179cc` for the zero stores.
- GCC instead derives `0x1799c` from the `0x17998` vptr offset already in r2 (postreload move2add). It also hoists the `0.0f` constant for +0x179f8 into r1, so the offset chain is shorter.
- The store sequence and values match retail. Only the constant materialisation and register choice differ.
- Variants tried, all giving the same output:
  - list constructor as `next = &node; prev = &node`, as a chained assignment, with prev first, and through a local `end`;
  - `NodeList lists[4]`;
  - the float in the mem-initializer list;
  - an int instead of a float at +0x179f8.

2026-12-24: this file compiled once more, unchanged, with the present flags of `tu-application`:
184 bytes for both constructors, same difference.

## Diagnosis, round 21 (2026-12-24, r21-d8): cause narrowed

Retail uses r1 for the list offsets and r2 for the list addresses, ours r2 and r3. So r3 is occupied while the lists are initialised.
The only value that fits is the zero of the later stores: it must be set before the lists, although its first use comes after them. The
offset 0x1799c is then loaded separately, because r2 no longer holds 0x17998 as its own previous value. Snippets with an unrelated class showed that none of
these list constructors leaves such a zero: STLport's proxy with a copied empty node, a node constructor that zeroes both links, a value-initialised
node, a chained assignment. The tree passes remove the dead zeros each time.

Correction to the count: the snippets of this round are a constructor with list members followed by zero stores, which is this constructor's
statement sequence with fewer fields. The six forms count as attempts, made after the limit: at least 12 in total.

Free recheck 2026-12-25 (not counted): `nonmatching/app/ApplicationConstructor.cpp` (C1 and C2 each) in today's `tu-application`: 184/192, 53 differing bytes.
