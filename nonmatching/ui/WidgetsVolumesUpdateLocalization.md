# Widgets::Volumes::UpdateLocalization (exact bytes, blocked by the string ownership rule)

Source: [WidgetsVolumesUpdateLocalization.cpp](WidgetsVolumesUpdateLocalization.cpp), a fragment for the
`tu-menu-widget` unit. Adapted from West Coast Hustle's MenuWidget.cpp; offsets, text ids and the VFX
group are Miami's.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN7Widgets7Volumes18UpdateLocalizationEv` | 0x361448 | 900 | 900 B, `non_reloc_diff=0`; linked bytes EXACT |

With plain `local_rodata` rows for "on" (0x5cb6d0), "off" (0x5cc658) and "%d" (0x5d9ed8), `tryunit` printed
183 EXACT lines: this function and the unit's 182 existing ones. That form is not allowed in the repository,
because the three strings lie outside this TU and need `merged_foreign`. With `merged_foreign` and `suffix`,
`tools/got_generic.py` refuses the unit:

    .rodata._ZL12numberFormat: the unit's own TU .rodata also carries this string at 0x5c3ddd
    .rodata._ZL6muteOn: the unit's own TU .rodata also carries this string at 0x5c4052

Both copies are the ends of longer strings at addresses that are not multiples of 4
("mapLegend...%d" and "widgetCorruption"). A 4-aligned literal can never be merged there, so retail had to
use another TU's string. A plain "%d" literal avoids the first error (it becomes `.rodata.str1.4`), but only
one address can use that section, so "on" still fails.

Next step: let the own-copy rule ignore copies whose address does not meet the section's alignment. The
function needs no further source work.
