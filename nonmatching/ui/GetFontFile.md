# get_fontfile (nonmatching)

- Symbol: `_Z12get_fontfilePKcbbPci`, 0x3579d8 (Thumb 0x3579d9), 368 bytes. The function has a stack protector, so it needs the `widgets-dialog-on-event` flags.
- Source: `GetFontFile.cpp`. It is the `__builtin_expect(!proxy->alive, 0)` variant, which is the closest so far: 372 bytes with 130 non-relocation bytes differing.
- Plain `if (pointer && !proxy->alive)`: 368 bytes, matching the retail size. It has 170 differing bytes, because the weak-proxy reset sits inline where retail puts it in a cold tail.
- PLT imports: strcpy 0x27ea00, strcmp 0x27e85c, fopen 0x27e9dc, fclose 0x27ef34, sprintf 0x27eee0.
- Retail stores the second fopen path as two adjacent literals with no NUL between them: "../Documents/fontall.ttf" followed by "../../Documents/fontall.ttf".
- Variants tried (7): plain, expect, nested if, nested + expect, a shared `if (!file) return false` after both fopen calls, `delete this` with a class operator delete, and expect on the second fopen result.
- Remaining diff in the expect variant:
  - Retail calls `free_internal` inline inside each cold reset block (`bne skip; bl free_internal`). Ours branches out to separate stubs.
  - Retail does the second fopen as a fallthrough. Ours moves it out of line.
- Next hypothesis: the inline weak_ptr check comes from a different gameswf helper, for example `smart_ptr<weak_proxy>::operator=(0)` followed by a separate `drop_ref`, or uses a probability heuristic other than an `== 0` test. Try a smart_ptr member for the proxy.

## Round 21 (r21-d23)

The saved form was recompiled unchanged with the flags of `tu-menu-manager`: 372 of 368 bytes, as recorded. No changed form
was compiled. The saved form predates the unit `src/game/ui/MenuManager.cpp`, and two of its parts are out of date:

- **Weak pointer.** The unit's `gameswf::weak_ptr::get_ptr` releases the proxy with `delete this` and a class
  `operator delete` that tests for null. That gives retail's cold blocks (`bne` over an inline call of
  `free_internal`). The note above lists that operator as tried, but not together with a `get_ptr` that returns null.
- **Strings.** Retail loads each string's address on its own. That fits plain
  literals in the calls. The saved form uses named `static const char[]` arrays, which GCC addresses from one anchor
  that then occupies a register. This explains the extra saved register (r9 and fp) and the later register changes.

**Open: the second `fopen`.** Retail falls through to it, so its failure test must be predicted at 50% or more. In the saved
form it is 21.6%: the pointer heuristic says 15%, the early return says 61%, and the two call heuristics
cancel. Without the pointer heuristic it would be 61%, and the inner test would be 50%, which fits retail's order. So the
first test probably does not compare a pointer when the predictor runs. No source form for this is known. The order of the
two cold blocks is also reversed in retail.

There is no complete proposal. Attempts used: 7 (limit 6).

Free recheck 2026-12-25 (not counted), `get_fontfile` (0x3579d8): `GetFontFile.cpp` in today's `tu-menu-manager`: 368/368, 142 differing bytes.
