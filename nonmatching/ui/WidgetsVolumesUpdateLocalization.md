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

With got-tools v3.7.13 and `"suffix": true, "suffix_alignment": 4` on all three rows, "off" (tail of
"Falloff", 0x5cc654) and "%d" (tail of "ReinitDriver:%d %d", 0x5d9ec8) pass `check_linker_tail_choice`.
"on" is still refused:

    .rodata._ZL6muteOn: a possible container of the string at 0x5ef500 starts unaligned at 0x5ef4fd

0x5ef4fd is "colon" inside FreeType's `ft_standard_glyph_names`, a sized retail object (0x5ef344, 3,696 bytes).
"caron" at 0x5ef775 is in the same table. ld never merges into a named object, so neither can be a container.
Of the remaining 4-aligned "on" tails, "UseColIcon" (0x5cb6c8), the one retail uses, comes first in ld's order.

Next step: `check_linker_tail_choice` should skip occurrences covered by a sized named retail data object before
it requires an aligned start. The function needs no further source work.
