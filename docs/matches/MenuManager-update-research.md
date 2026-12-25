# MenuManager::update and the anchored .bss block (0xaa7f3c, 0xaac B)

Update 2026-12-25 (r29-w3): `MenuManager::update` matched, 1628 bytes, at its place in `src/game/ui/MenuManager.cpp`. It is selected now (87 selected
functions exact) and the `open_extras` entry is gone. Attempts 8 to 11 in this round, 11 in total. The text further down describes the state before.

8. `unsigned int count` with `i < count`, `count == 0` and `count > 1` (the older form 4): the loop preheader is exact, only `cmp r2, r8; bhi` is reversed.
   The bound is a PHI that the PRE pass makes in the preheader. It gets the fifth name from the list of released SSA names, and that is 118, the
   dead copy of `touchCount` in the slot search. The incremented index is 173, so the operands are exchanged.
9. `getTouchCount()` as an inline member in the slot search. The dead copy now has a number from the inliner (338), the bound is right. But
   `touchIds[slot] == ids[i]` is reversed, because the header copy of `ids[i]` gets 103 in place of 201.
10. Form 8 with the state name as a string literal: the same bytes as form 8, because `s_cheatActivationSequence` keeps the second memory partition.
11. Form 9, and the two `GetInstance` calls after the loop are the rest of an unused width and height
    (`...->getViewPort().getWidth()` and `getHeight()`), as at the start of the function. Their dead loads release more names, `ids[i]` gets 213
    and the bound 350: exact.

`src/game/ui/MenuManager.cpp` (unit `tu-menu-manager`) is the complete translation unit for this block.
Only `MenuManager::update` in it does not match. The unit compiles it as an uncredited open extra
(tools v3.7.17, docs/BUILDING.md), and the functions that wait for the block are selected:

| Function | Address | Ours / retail | State | Forms used |
| --- | --- | --- | --- | --- |
| `MenuManager::update` | 0x355724 | 1628 / 1628 | 16 bytes differ, not credited | 7 (6, and one approved extra) |
| `MenuManager::setup` | 0x356dd0 | 2920 / 2920 | exact | 3 of 6 |
| `MenuManager::tearDown` | 0x356bd8 | 504 / 504 | exact | 6 of 6 |
| `MenuManager::drawLowMemory` | 0x356a1c | 444 / 444 | exact | 3 of 6 |
| `MenuManager::swapTexture` | 0x3564cc | 376 / 376 | exact | 2 |
| `SwfTextureLoader` | 0x356828 | 340 / 340 | exact | 6 of 6 |
| static initializer | 0x35631c | 172 / 172 | exact | 2 |
| `MenuManager::freeTexture` | 0x356448 | 132 / 132 | exact | 2 |
| `setMenuFXText(character*, ...)` | 0x354c20 | 92 / 92 | exact | 2 |
| `MenuManager::getInstance` | 0x355edc | 84 / 84 | exact | 2 |
| `MyMenuFX::~MyMenuFX` (D0) | 0x3563e8 | 48 / 48 | exact | - |
| `MyMenuFX::~MyMenuFX` (D1) | 0x356100 | 44 / 44 | exact | - |

"Exact" is the comparison of the linked bytes with retail.

The two destructors come out of this unit because `setup` constructs the class. The vtable that refers to
them is a declared COMDAT referrer. Its slots at +0x14 and +0x18 are `MenuFX::Unload` and
`MenuFX::Update`, so the class view of `MenuFX` declares both.

## Why update has to be in the unit

- `update` is the only function that places `s_cheatActivationZonesReference` between the
  `setMenuFXText` buffer and the `getInstance` guard. Without it the rest of the block moves.
- `SwfTextureLoader` must be in the file, or `freeTexture` and `swapTexture` are emitted
  before the initializer and `s_textures` moves ahead of `vHalf`.

Once `update` matches, select it and remove the `open_extras` entry.

## drawLowMemory

The function shows `./splash.bmp` for 16 of every 32 calls. Its three statics are at 0xaa89a4 to
0xaa89af, the last local objects of the block, and it reaches them at +104, +108 and +112 from the
anchor at +0xa00. It can only be linked with everything before them in place.

Forms (a first version that did not compile is not counted):

1. `if (!gLowMemoryMat)` through the safe-bool conversion, matrix diagonal set by a chained
   assignment: the block that creates the material is placed in line, 460 bytes
   against 444, and the registers differ.
2. `intrusive_ptr` with Boost's `operator!` (`px == 0`): the block moves to the end as in retail.
   444 bytes, 4 differ (the order of two stores to the matrix diagonal).
3. Four separate assignments in the `CMatrix4` constructor, as in GS3DStuff.cpp (kept): equal.

`setDriverMaterial` stands in for the retail clone `IVideoDriver::setMaterial(...).clone.1` (0x3563c8,
32 B). The unit verifies it as a local extra.

## What fixes the block order

An anchored static takes its place when the first function that uses it is emitted.

- Functions that call other units come out in reverse source order, so isChapterTexture,
  formatMenuFXText, setMenuFXText, update and getState stand last in the file, in reverse.
  getState must follow update there: its callee has to be known early, or update is
  emitted late.
- With `-finline-limit=72` the initializer comes after those. Without it the initializer
  comes first.
- A function that receives a duplicated IPA-inlined body comes after the initializer.
  SwfTextureLoader gives `intrusive_ptr`'s inline members enough uses for that.
- `s_textures` must be defined before `s_cheatActivationZonesReference` for the
  initializer's statement order.

"</font>" is merged into the tail of the format string, so both are literals and the
unit declares a `tail_merged` pool.

## update: remaining difference

The touch loop's bound test is `cmp r2, r8; bhi` and retail has `cmp r8, r2; blo`
(+0x166). The registers of the loop preheader (+0x108 to +0x122) also rotate. All other
code is equal. GCC 4.4's dominator pass puts the operand with the lower SSA version
first, so the bound needs a higher version than the incremented index. In form 6 the
bound received the recycled version 1.

- Form 4 (unsigned `count`, tests `count == 0` and `count > 1`) has the retail
  preheader but also the reversed compare.
- Form 5 (`int count`, bound `static_cast<unsigned int>(count)`) has the retail compare,
  because loop-header copying gave the cast a new version. It tests `count` twice after
  the loop (+8 B), because the tests are on `count` and not on the cast.
- Form 6 names the cast after the loop, which removes the second test.
- Form 7 (`MenuManagerUpdateForm7.cpp`): `if (count != 0) { do { ... } while (++i <
  static_cast<unsigned int>(count)); }`, then tests on `count` itself. 1648 bytes. The
  explicit `if` lets GCC predict the guard at 44%, where a copied loop header gets about
  100%. The cheat-zone block moves in line and most registers change.

What the dumps show about the two differences:

- The registers before the loop come from reload's rotation, not from colouring. In form 4
  the guard is on `count`, so the `s_currentSequenceId = 0` path, where `count` is known to
  be nonzero, is threaded straight into the loop. That puts the loop preheader before the
  guard's block, and the guard's reload of `count` comes after the preheader's. In forms 5
  and 6 the guard is on the cast, there is no threading, and the rotation is one step off.
- A next form needs all three: a guard that is a copied loop header (for its prediction),
  a guard test on the same name as `count != 0` above it (for the threading), and a bound
  name that is created after the increment (for the compare).

`update` is closed. Any further form needs a new decision.

## What made SwfTextureLoader equal

- `return texture.get()` inside the placeholder branch. It keeps the block after
  `push_back` separate, so the second dominator pass cannot thread the last null test.
- STLport's `_M_insert_overflow` shape with `fillLength` and `atEnd`. The test
  `fillLength == 1` folds away, but it lowers the frequency of the construction, which
  orders r9 and fp.
- The old range is destroyed through `reverse_iterator` objects. Constructors return `this`
  on this ABI and leave a label, so the destroy loop keeps its own block and frequency.
  Without them PRE treats the edge past the loop as cold and `start` is loaded again.

## What made tearDown equal

- `resize` has no `if` around its shrink loop. This orders the two blocks at the end.
- `clear` calls `erase`, and `erase` calls `_M_erase` in its own function, as STLport does.
  The call in `erase` lowers the predicted probability of the branch, and that puts the
  index in r4 and the start pointer in r5. The copy loop counts down from a difference.

## setup

Listing facts that are not visible in the source: the frame is 0x89c bytes; the block for
an empty rental table (0x3578d6) and the call `reserve(52)` (0x3578de) are out of line;
there is no line 0x1f4 between the widgets on lines 0x1f3 and 0x1f5. The class sizes are
the allocation sizes, and the padding in those classes is not understood.

## Sources of the facts

Every offset, constant, size and symbol name above is from the retail listing and
symbol table. Ghidra's decompilation (read only) was used as a guide to the control flow of
SwfTextureLoader, swapTexture, tearDown, setup and drawLowMemory. The statement shapes of setup
and tearDown follow the WCH source named at the top of MenuManager.cpp. The fill length and the at-end flag of
`_M_insert_overflow` are visible in retail symbols of other vectors (names ending in `jb`);
the rest of the STLport shapes is general knowledge of that library, tested by compiling.
