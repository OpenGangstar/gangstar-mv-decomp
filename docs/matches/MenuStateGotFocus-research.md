# MenuState::GotFocus

**Update 2026-12-25 (r29-w8): matched.** `MenuState::GotFocus` (0x35a50c, 268 bytes) is exact in `tu-menu-state`, after 2 more
attempts (9 in total).

The first loop has the same `index < 0 ? 0 : manager->getWidgetByIndex(index)` as the second loop and as `UpdateLocalization`. The index
is never negative there, so value-range propagation removes the test, but only after the block frequencies were set. The heuristic for
"less than zero" had already lowered the frequency of the widget lookup to 73%, and that is kept. The manager then has a lower
allocation priority than `this`, so `this` gets r7 and the manager r8. Before, the priorities in the allocator dump were 5184 for the manager and 4864 for `this`.

The other attempt of this round wrote `getWidgetByIndex` with an early return. It gave identical bytes: the hint for an early return
is lost when a helper is inlined early.

The rest of this file is the earlier research.

## MenuState::GotFocus research

Inactive source for `_ZN9MenuState8GotFocusEv` (0x35a50d, 268 bytes). No credit.
Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Externals: MenuManager::getInstance, areAnimsEnabled, MenuWidget::IsVisible.
Miami iterates 35 widgets (WCH 32); widget table at manager+488/492, widget
ids at this+92/96, IsModal at vtable +64.

## Attempts (4)

1. WCH form with `included` flag: 129/129 instructions, size differs.
2. gameswf-style id array struct: identical output.
3. `entry < count` after the search loop: identical output.
4. -fno-ivopts (precedent in menufx-get-state): worse (137 instrs).

## Remaining difference

Inner search loop: retail indexes `elements[entry]` (lsls/ldr) and compares
`index == elem`; ours strength-reduces to an ldmia pointer walk. Register
roles of this/manager are swapped (retail: this r7, manager r8 with
`add r2, sl` address forms).

## Next hypothesis

An inline helper or different element type that prevents the ivopts
pointer walk while keeping the outer exit test as `cmp r4,#35; bne`.

## Round 21 diagnosis (r21-d9)

The kept form was recompiled unchanged. The cause of the pointer walk is the direct read of the array's `elements` member. On a test
snippet with `tu-menu-state`'s flags, a `const T& operator[]`, which the unit's `gameswf::array` has, keeps the indexed load in the loop and gives retail's
operand order in both compares. An accessor returning by value does not. The full text, with the second loop written as in the exact
`UpdateLocalization`, is in rollout/r21/proposals/0x35a50c.md of the worker pool. The exchange of r7 and r8 is not proved to follow. Not compiled, because
three forms had identical bytes; attempts: 4.

## Correction: snippets counted as attempts (r21-d9)

The test snippets `idx.cpp` and `idx2.cpp` repeat the statement sequence of this function with other names and fewer fields. That is not allowed,
so they are not unrelated snippets, and each compiled file counts as an attempt: 2. Attempts so far: 6 (before round 21: 4).
Each file held several variants. The snippets were compiled on their own, not against retail, and the text for the function itself was not compiled.

## Approved extra compile, round 21: miss

Attempts so far: 7 (4 above, 2 snippets in round 21, and this form, the one extra compile that the user approved). No
attempt is left.

[MenuStateGotFocus.patch](MenuStateGotFocus.patch) is the compiled form, inside `src/game/ui/MenuState.cpp` with the
flags of unit `tu-menu-state`. It replaces `MenuStateGotFocus.cpp` as the best source.

Result: 266 bytes against 268, 129 instructions in both (ours includes one padding `nop`). The loops now match: the
inner loop indexes with `lsls`/`ldr`, the compares have retail's operand order, and the branches and blocks are equal.
What is left is one register exchange, and everything else that differs follows from it:

| Value | Retail | This form |
| --- | --- | --- |
| `this` | r7 | r8 |
| manager | r8 | r7 |

With the manager in r8, retail needs `mov; add; ldr [r2, #0]` for the widget count and table, where ours uses
`mov; ldr [r7, r2]`. With `this` in r8, ours needs an extra `mov` before each load from it. In the second loop the two
offset constants are also loaded in the other register order (r2, r1 in retail).

Free recheck 2026-12-25 (not counted): `nonmatching/ui/MenuStateGotFocus.patch` in today's `tu-menu-state`: 266/268, 167 differing bytes.
