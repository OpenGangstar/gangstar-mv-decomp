# Widgets::Statistics::Show (0x36229c, 144 B): nonmatching, loop shape

[WidgetStatisticsShow.cpp](WidgetStatisticsShow.cpp) has the right semantics.
Retail loads `AchievementManager::s_achievementManager` once, inside the
`count > 0` guard, keeps the test constant 1 in r7, and closes the loop with
`cmp i, count; blt`. Our forms either reload the manager on every iteration
(plain `for`) or hoist the load before the guard, and they always emit
`cmp count, i; bgt`. Three forms were tried: plain `for`, a cached manager
before the loop, and a guarded do-while with the cached manager.
