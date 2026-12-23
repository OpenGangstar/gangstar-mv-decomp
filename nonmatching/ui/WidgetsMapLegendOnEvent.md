# Widgets::MapLegend::OnEvent (blocked by string merging)

Source: [WidgetsMapLegendOnEvent.cpp](WidgetsMapLegendOnEvent.cpp), a fragment for the `tu-menu-widget` unit.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE` | 0x361d44 | 208 | 208 B, `non_reloc_diff=0` |

One candidate, `tryunit --measure` only; it was not linked. Retail compares the character name with
"btnLegend" at 0x5c4a58, the merged tail of "widgetMapLegend.btnLegend" (0x5c4a48 + 16) in this TU's own
string pool. The verifier rejects overlapping `local_rodata` spans, and `merged_foreign` suffix rows are
only for strings outside the TU. This is the blocker described in WidgetsObjectiveOnEvent.md ("btnObjective").

Next step: a verifier rule for a string that is the tail of another string in the same TU's pool.
