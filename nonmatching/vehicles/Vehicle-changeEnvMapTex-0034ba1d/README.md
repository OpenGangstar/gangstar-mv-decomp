# Vehicle::changeEnvMapTex (`_ZN7Vehicle15changeEnvMapTexEb`, 0x34ba1c, 320 B)

Status: nonmatching after 6 attempts (round 7, worker audio). Unit `vehicle-change-env-map-tex`, GOT generic mode (got-tools-v2).
Census kinds: GOTOFF-rodata (`car_body_reflection[_night].tga`, `reflexion-sampler`, `car_texture`) and PLT (`strcmp`).

Best (the kept source): 320/320 B, **2 non-reloc diffs**.
- The only difference is the outer loop exit compare at +0x52.
- Retail emits `cmp r0, r9; bls` (materialCount <= i); ours emits `cmp r9, r0; bhs` (i >= materialCount).
- This is most likely the SSA-version operand canonicalisation.

What fixed the rest:
- The parameter-count bound is read through `material->renderer` in both the loop condition and an inline `getParameterDef(j)` bounds check. The pure `strcmp` lets the load be hoisted while the redundant check survives.
- Positive `if (strcmp(...) == 0) { ... return; }` nesting instead of `continue`.

Tried for the compare without effect:
- `getMaterialCount() > i`.
- Declaring `i` at the top of the function.

A local `materialCount` breaks the layout (316 B).

String order was not reached, because the measure step never passed. Watch for the per-string rodata placement issue (see changeWeapon).

Round 14 (one extra attempt under a coordinator ruling): I applied the compare-order recipe by reading the loop bound through `static inline unsigned int MaterialCount(const ISceneNode* node) { return node->getMaterialCount(); }`. The result was unchanged: 320/320 B, 2 non-relocation diffs, at +0x52. The bound here is a virtual call result, not a field load, so the inline accessor adds no fresh SSA versions. The recipe does not apply.

## Diagnosis, round 19 (no new attempt)

The saved form was recompiled unchanged. The one difference is the outer loop compare at +0x52 (literal words were
not compared).

Cause: the type of the outer index. In a snippet with unrelated types, an unsigned index compared with an unsigned
virtual call result gives `cmp i, count; bcs`, and a signed index gives `cmp count, i; bls`, which is retail's form.
Nothing else changed in the snippet. An inline accessor or a `count <= i` test had no effect. All recorded attempts
used an unsigned index.

Proposed change, and the only one:

```cpp
for (int i = 0; i < node->getMaterialCount(); ++i)   // getMaterialCount() stays unsigned
```

Prediction: covers the only difference. Confidence: high, about 85%.
