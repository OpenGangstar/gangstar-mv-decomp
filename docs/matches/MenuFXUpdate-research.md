# MenuFX::Update

Update 2026-12-25 (round 29, r29-w3): `MenuFX::Update` matched, 432 of 432 bytes, in
`src/game/rendering/menufx.cpp` (unit `tu-menufx`). Ten attempts in total, four in this round.

- Attempt 7 (420 bytes): the test of the four pressed characters as a loop over the controllers, as in West Coast
  Hustle, with a `goto` to the next state. GCC unrolls it completely.
- Attempt 8 (426 bytes): compiled together with SetMenu and PopMenu. The query for `m_visible` in the first loop is
  the `operator->` that those two use as well, and the one in the second loop is the shared query that calls the
  out-of-line proxy assignment. Both have so many callers in the file that GCC expands them after its branch estimates.
  Each copy keeps the 39 percent of its own function ("call" 29 percent and "early return" 61 percent). With 39 percent
  at these two places the block order simulator gave retail's order, and so did the compiler. The other two queries are
  expanded early and have 29 percent.
- Attempt 9 (434 bytes, 7 differing): status, play state and `m_visible` in one `||` condition. GCC stores the result
  of the condition and tests it again, and jump threading keeps the frequencies of that second test for the code
  behind it. The controller tests therefore count more than the `m_visible` test, and their offsets 156 and 196 get
  registers while the alive byte goes to the stack.
- Attempt 10 (exact): a `pressed` flag that the loop sets, instead of the `goto`. The block that tests the pointer of
  the last query then lies behind the loop latch when registers are reloaded, which shifts the order of the reload
  registers by one.

Update depends on SetMenu and PopMenu being in the same file: without them GCC expands the two queries too early.

`_ZN6MenuFX6UpdateEib`, 0x3b4af4, 432 bytes. 6 of 6 attempts used. The source is form 6, a fragment for
`src/game/rendering/menufx.cpp` with the unit's classes. In the present unit it compiles to 422 bytes.

`MenuFX::GetStateHandler` (0x3b4ca4) used to share this note. It is exact now, see below.

## Why GetStateHandler became exact (worker r21-d15)

Its saved body needed no change. `set_ref`, the inlined `smart_ptr_proxy` assignment, must have at least two callers in
the unit. With one caller GCC's early inliner takes it, and the branch on `alive` is then predicted without the
"call" heuristic (29%). With two callers it stays a call until after branch prediction, and the block of a dead proxy
moves out of line. Form 7 was measured with one caller (180 bytes); with the saved `Update` fragment next to it the same
text gave 202 of 202 bytes. The unit now uses the plain accessor for `fscommand_callback_handler` and `SetTexture` too,
which removed two hand-written copies and two `__builtin_expect` hints. All of the unit is exact with it.

## The gameswf header behind it

Retail probably has one inline `smart_ptr_proxy::operator=(weak_proxy*)`. The late inliner leaves a call out of line when
its estimated frequency is below 0.1 per call of the caller and inlining would grow the unit. In `SetTexture` the bounded
path has 0.056 (retail calls the function) and the plain path 0.137 (retail has it inline). A test unit with this
single definition gave exactly these frequencies, but it inlined both, because too few callers remain for the unit to
grow. The two spellings in the unit (`operator=` outside, `set_ref` inline) stand for this until SetMenu, PopMenu, Update
and SearchIndex::Init are in the unit.

## What remains in Update

The block order simulator reproduces the saved form. Retail's order follows from it with two changes:

- first loop: the test of `m_visible` gives the call of UpdateBackground about 5 to 20% (29% here), or the dead-proxy
  block gets 35 to 50% (29% here);
- third accessor (the `m_visible` test in the second loop): the block that calls `operator=` gets 50% or more (29% here).

Registers and frame differ as well: retail spills the alive byte at that call, has a 12-byte frame, and keeps the offsets
156 and 196 of the pending presses in r9 and fp. No source form for the two probabilities was found, and the frequency
rule above does not explain why the third accessor calls `operator=` while the fourth has it inline. No proposal.

Free recheck 2026-12-25 (not counted): MenuFXUpdateFragment.cpp in today's tu-menufx: 422/432, 367 differing bytes.
