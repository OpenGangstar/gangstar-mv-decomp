# AnimatorTreeSelector::switchAnimation (0x333588, 876 B): nonmatching

Source: `AnimatorTreeSelectorSwitch.cpp` (unit `animator-tree-selector-switch`, removed from config).
The best build is 864 B. Semantics, calls, and the sync-frame arithmetic
(`frame + start1 - start0`, which gives retail's `add r0,r8; subs`) match.

Differences:

- Retail places the `hasSub && animators[1]` then-block (isSynchronizable,
  clip compare, weight save) out of line (`b.n 333772`), so the
  default path (subFrame=0, weights=0.5) is the fallthrough. GCC places it
  inline.
- Register use: retail keeps filterStart in fp and spills mainFrame to [sp];
  GCC does the reverse.

These forms gave identical bytes: a `keep` flag, `goto reset` with
per-branch defaults, and an inverted `if (!hasSub || !animators[1])`.

Notes: Clip layout is +0 loop, +1 playing, +8 clip, +16 scale, +20 sync
group, +24 animation id. ClipControl vtable: +12 setFrame, +16 setClip,
+44 start frame, +56 getClip, +64 setLoop, +72 setScale; fields +4 frame,
+16 first frame. selectTree(transition > 0, false) is in unit
animator-tree-selector-select.

## Attempt count: 4 (limit 6)

The kept form and three variants with identical bytes (a keep flag, a goto to the reset, an
inverted test).

## Round 20 diagnosis (r20-layout; the saved form was recompiled unchanged, no new form compiled)

The block-order simulator reproduces the real order of the saved form (block numbers from its `193r.bbro` dump). Besides the
`hasSub && animators[1]` block, retail differs in two more places:

- `setFrame(subFrame)` is inline and the `firstFrame` call is out of line (0x333802); ours has them the other way round. The two
  branches are 50/50, so only the order of the arms decides. In the simulator, exchanging the arms
  (`if (subFrame == 0) { firstFrame call } else { subFrame calls }`) gives retail's order there.
- `baseTree == 4` is tested twice in retail, at the end of the synchronizable branch (0x3337b0) and at the end of the equal-clip
  branch (0x33383c); ours tests it once after the join. This is part of the 12 missing bytes. Both branches then share one
  copy of the weight loads and one of the 0.5 constants (0x3337b6, without `subFrame = 0`). This suggests that
  `subFrame = 0` and the four weights of 0.5f are initial values, and that each branch saves the weights itself under
  `if (baseTree == 4)`. The shared copies would come from cross-jumping. Not tested.

The out-of-line block needs about 45 to 50% for entering `animators[1]`; the saved form gives 69.8% (pointer test 85%, call 29%).
With 50% the simulator gives retail's order up to and including the block at 0x3337de. With 39% or less that block comes too early. No source
form was found that gives 45 to 50%: neither initial values nor `goto` change this prediction in snippets with other types,
apart from the early-return heuristic, which raises it to 78%.

Verdict: the two points above are safe improvements, but the main difference and the fp/[sp] exchange (which follows
the frequencies) are unexplained. Attempts: 4, unchanged.

Free recheck 2026-12-25 (not counted): `nonmatching/characters/AnimatorTreeSelectorSwitch.cpp` in today's `tu-animator-tree`: 864/876, 696 differing bytes.
