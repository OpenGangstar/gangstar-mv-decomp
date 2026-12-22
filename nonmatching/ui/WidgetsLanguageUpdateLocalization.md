# Widgets::Language::UpdateLocalization (blocked by tooling)

Source: [WidgetsLanguageUpdateLocalization.cpp](WidgetsLanguageUpdateLocalization.cpp).

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN7Widgets8Language18UpdateLocalizationEv` | 0x361fa0 | 164 | body matches; unit cannot verify |

`tryunit --measure` (usual Thumb flags, no `-fstack-protector`): obj_size=164,
retail_size=164, non_reloc_diff=0. First attempt.

Blocker: the language table is GOTOFF-addressed `.rodata` with a named retail local symbol,
`_ZN7WidgetsL13s_languageIdsE` (0x5c3b74, 32 B, 0x1006..0x100d). got_generic
`validate_retail_span_symbols` accepts only `CSWTCH.N` / `_ZZ...E<name>.<n>` objects inside a
`local_rodata` span, so it fails with "retail span overlaps a named symbol". Next step: allow
a named STB_LOCAL object whose name equals the compiled section's object
(`.rodata._ZN7WidgetsL13s_languageIdsE`).

Unit config used:
- local_rodata
  - languageTitlePath 0x5c4ad8/24
  - languageValuePath 0x5c4af0/24
  - languageOkPath 0x5c4b08/28
  - s_languageIds 0x5c3b74/32
- externals: Application::GetInstance, StringManager::getString, RenderFX::SetText,
  MenuManager::getInstance, Widgets::IGMenu::SetActiveButton.

Miami differences from WCH: text ids 0x1005 (title) and 0x1030 (OK). The table has 8 entries.
The function ends by calling `SetActiveButton(Third, true)` on MenuManager widget 1 (IGMenu).
