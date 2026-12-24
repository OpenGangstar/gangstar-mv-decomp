# RenderFX::Event::GetCharacterPath (0x35bfc1, 202 B)

Source: `RenderFXEventCharacterPath.cpp` (flags: base + `-fsigned-char`;
externals: gameswf::free_internal, strcat and strlen via PLT 0x27f198 /
0x27e490).

Status: nonmatching (best attempt, 2 of 3; compiled size differs).

Matches: the cached-path early return, the ancestor walk (tu_string buffer
selection with an unsigned 0xFF test, then a signed -1 test for c_str), the
weak_ptr expiry (proxy refcount drop, clear proxy and pointer), and the
count-down strcat loop with the inlined `strcat(path, ".")`
(strlen + '.' + NUL).

Remaining differences:
- Retail keeps the weak_proxy `free_internal(proxy, 0)` call inline
  (`bne` skips it); ours moves it out of line (`beq` to a tail block).
- Register allocation: retail holds `path` (this+0x25) in r5 from entry and
  the count in r6; ours uses r0/r6 and r5.

Tried: `delete this` with a class operator delete plus a smart_ptr proxy
(`set_ref(NULL)`). That moved the alive test out of line and was worse.

## Attempt count: 6 (limit 6)

Three forms are in the research document (218, 216 and 214 bytes) and three belong to this note.

## Next hypothesis (not compiled; needs a higher attempt limit)

`MenuManager::topSetVisible` had the same difference and matches with the weak pointer read of
`menufx.cpp` (`get_ptr_inline`): the test for a dead object is marked unlikely, and the proxy's
`operator delete` tests for null. The null test disappears early but keeps `free_internal` in line.

## r21-d19: diagnosis and proposal (no new form compiled)

The saved form with the flags of `tu-menu-state` plus `-fsigned-char`: 206/202 bytes, 174 differ. The simulator gives retail's order when the edge to
the deletion of the weak proxy has 50% instead of 29%, which the null test before `delete` causes. The proposal of round 21 (`0x35bfc0.md`, confidence medium
to high) adds that, one single return, and a named pointer to the static buffer. `-fsigned-char` leaves all 242 functions of the unit unchanged,
also together with the new class declarations. Attempts stay at 6.

## Object match, not linkable (worker r22-x7, 2026-12-24; attempts so far: 7)

The user approved one more form, the text of `rollout/r21/ask-2/0x35bfc0.md`. It was compiled once in
`src/game/ui/MenuState.cpp` with the flags of `tu-menu-state` plus `-fsigned-char`:
`RenderFXEventCharacterPath-attempt7.patch` (it applies on top of the matched `OptionGameSettings::Notify`; the function stands
behind it at the end of the file).

- The object's function is 202 of 202 bytes and equal to retail outside relocation fields. All 241 other selected functions that
  the object comparison covers, including Notify, keep their bytes with the flag and the new declarations.
- It is not selected. The retail symbol is WEAK, and the approved text defines the function without `inline`. tryunit stops with
  `retail WEAK (COMDAT) selection must be a compiler-emitted COMDAT definition in a section group, not a hand-written one`.
- `inline` on the definition would make it a COMDAT. That is a new form (attempt 8) and needs the user's permission. It was not
  compiled. To check then: the callers in this unit must still call it, not inline it.
- Config for that step: add `_ZN8RenderFX5Event16GetCharacterPathEv` (0x35bfc1) to the symbols, remove it from
  `external_functions`, add `strlen` there and `-fsigned-char` to the flags.

## Round 23 (r23-x3, 2026-12-24): `inline` on the definition breaks ~MenuState; attempts so far: 8

The user approved one compile of the attempt 7 text with `inline` on the definition. It was compiled once in `src/game/ui/MenuState.cpp`
with the flags of `tu-menu-state` plus `-fsigned-char`, and is saved as `RenderFXEventCharacterPath-attempt8.patch`.

- `GetCharacterPath` is now a WEAK COMDAT of 202 of 202 bytes, equal to retail outside relocation fields. `MenuState::OnEvent` still
  calls it.
- tryunit stops with `_ZN9MenuStateD2Ev: compiled size differs from retail`. `MenuState::~MenuState` D2 (0x35c190) and D1 are 76
  instead of 124 bytes. Both call `MenuFX::State::~State` (`_ZN6MenuFX5StateD2Ev`), which retail has inlined.
- In an object comparison 240 of 243 selections agree. The others are D1, D2 and the static initializer, whose symbol the
  comparison script could not select, so it was not checked. Nothing was linked.
- The source and the unit configuration were restored, because other selected functions must stay exact.

`inline` is the only source change from attempt 7, whose object kept D1 and D2. So the keyword changes GCC's inlining decision for
the base destructor. Which limit or order is responsible was not examined (no dump was made). A next form has to keep the COMDAT and
still inline `~State` in `~MenuState`; it is attempt 9 and needs the user's permission. The config steps above stay valid.

## Round 24 diagnosis (r24-d1; only saved forms were rebuilt, no attempt added)

Attempts so far: 8. Attempts 7 and 8 were rebuilt unchanged with dumps. No size limit is involved. The inliner takes calls from a heap,
and `~MenuState -> ~State` and `~State -> dropRef` have the same badness (51). The order of equal entries depends on where the call
`GetCharacterPath -> dropRef` was put in, and that follows the order of the early passes. Without `inline` the function is analysed
right after its definition; with `inline` only when `OnEvent` is reached. A replay of the callgraph order and of the heap
reproduces both forms. Proposed (high): `inline __attribute__((used))`, which keeps the COMDAT and makes the function needed at once.
Not compiled.
