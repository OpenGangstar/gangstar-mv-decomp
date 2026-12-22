# Widgets::About::UpdateLocalization (nonmatching, scheduling only)

Source: [WidgetsAboutUpdateLocalization.cpp](WidgetsAboutUpdateLocalization.cpp).

| Symbol | Address | Size | Best result |
| --- | --- | --- | --- |
| `_ZN7Widgets5About18UpdateLocalizationEv` | 0x360678 | 268 | 268 B; 3 instructions scheduled differently at +0x60 |

Flags: the usual Thumb set plus `-fstack-protector`.

Unit context:
- Externals:
  - `Application::GetInstance`, `MenuManager::getInstance` and `MenuManager::setMenuFXText`
  - `StringManager::getString` and static `StringManager::isURL(const char*)`
  - `sprintf`, `strcpy`, `strstr`, `__aeabi_idivmod`, `__stack_chk_fail`
  - `strcat` (PLT 0x27f198, plt_got 0x674028)
- Global: `__stack_chk_guard`.
- local_rodata: "%v" at 0x5c436c/4 and "%i.%i.%i" at 0x5c4370/12.

What the Miami version does:
- Text ids run from `firstTextId` (+36) up to `lastTextId` (+40), and the index wraps modulo
  their difference.
- URL lines are blanked. Otherwise `creditStates[i]` (+96) is cleared and the text is copied.
- The version string is 3.1.6.

Remaining difference: retail emits `movs r1, #6` before `strb r3, [r0]` (the `*token = 0`
store). Ours emits the store first. All other bytes are equal.

Forms tried:
1. `version[16]` inside the if.
2. `version[16]` at loop scope: same bytes.
3. sprintf before the token store: changes the size, so it is not the original order.
