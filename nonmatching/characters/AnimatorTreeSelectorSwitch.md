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
