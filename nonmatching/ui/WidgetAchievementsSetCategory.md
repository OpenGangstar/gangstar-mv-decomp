# Widgets::Achievements::SetCategory (0x360308, 128 B): nonmatching, loop shape

[WidgetAchievementsSetCategory.cpp](WidgetAchievementsSetCategory.cpp).
Retail is 128 B and ours is 116-120 B. Retail enters the loop through a jump
that reuses the argument as the first iteration's category, rereads
`this->category` only after the increment, and keeps the manager in r8 and the
count offset 140 in sl. It ends the loop with `cmp i, count; blt`. Three forms
were tried, matching those for Statistics::Show, and none reproduces the loop
entry or compare order.
