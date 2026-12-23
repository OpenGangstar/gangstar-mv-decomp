# Widgets::Mission::UpdateLocalization (nonmatching)

Source: [WidgetsMissionUpdateLocalization.cpp](WidgetsMissionUpdateLocalization.cpp), a fragment for the
`tu-menu-widget` unit. Adapted from West Coast Hustle's MenuWidget.cpp.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN7Widgets7Mission18UpdateLocalizationEv` | 0x36181c | 876 | 876 B, `non_reloc_diff=10` |

`tryunit --measure` figures; nothing here was linked. The remaining bytes are register choices and order in
two places: the loads of the mission record (retail reads +20, +36, +0, +40, +12) and the copies of the
0x1054 default into the same variables (retail: +40, +20, +36).

Attempts: 25 compiled candidates, over the limit of six. After the first one, a sweep changed only the
order of the five record assignments or of the five declarations. Do not repeat that sweep; a further try
needs a different idea, for example a default record instead of five separate defaults.
