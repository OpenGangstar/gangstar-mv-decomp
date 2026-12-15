# Menus::Tutorial::Notify / Menus::BlockingTutorial::Notify (nonmatching)

Symbols: `_ZN5Menus8Tutorial6NotifyEPK10MenuWidgeti` (0x35944d, 88 bytes) and
`_ZN5Menus16BlockingTutorial6NotifyEPK10MenuWidgeti` (0x3594a5, 90 bytes).
Sources: [MenuTutorialNotify.cpp](MenuTutorialNotify.cpp), [MenuBlockingTutorialNotify.cpp](MenuBlockingTutorialNotify.cpp).
Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Externals: MenuState::Notify / Tutorial::Notify, MenuManager::getInstance,
closeTutorial / pop(bool), SoundManager::getInstance, SoundManager::fireAndForget.
Zero match credit.

Size and all bytes match except one instruction at +0x28 (both functions):
retail `cmp r3, r4` (0x42a3), compiled `cmp r4, r3` (0x429c). r3 is the inline
getWidgetByIndex(23/24) result (0 on the count<=index path), r4 the `widget` argument.

Attempts (4): `getWidgetByIndex(i) != widget || event != 1` return-false form;
`widget != getWidgetByIndex(i)`; positive `getWidgetByIndex(i) == widget && event == 1` block;
WCH-style free accessor returning `void*`. All produced identical bytes.

Next hypothesis: operand order comes from the original comparison type (e.g. a
`const MenuWidget*` widget compared against a non-const typed pointer, or the
accessor being an out-of-line-typed template), or from a different control shape
such as a local `bool` result variable returned at a single exit.
