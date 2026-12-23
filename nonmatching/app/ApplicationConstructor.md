# Application::Application C1/C2 (0x2859f4 / 0x285ab4, 192 B each): near match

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
