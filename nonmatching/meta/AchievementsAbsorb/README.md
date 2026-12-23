# Achievements.cpp with updateRule and updateStat absorbed (parked)

- `Achievements.cpp` is `src/game/meta/Achievements.cpp` plus
  `AchievementManager::updateRule` (0x2cd138, 104 bytes) and
  `AchievementManager::updateStat` (0x2cd1a0, 88 bytes), which today sit in
  the bespoke units achievement-update-rule (miami_achievement_update_rule_v1)
  and achievement-update-stat (miami_achievement_update_stat_v1).
- `unit.json` is the tu-achievements unit with both functions selected (72
  symbols). With it, the two bespoke units, their sources and
  `AchievementManager.h` are removed.
- Under the got-tools v3.7.6 patch, `tryunit --measure` builds all 72
  selections at non_reloc_diff=0, including both functions.
- `tryunit` then stops on the tools/build.py guard: "Achievement updateRule
  requires its dedicated verification profile" (build.py line 80; line 83
  holds the same guard for updateStat). The tools are not changed here, so
  the absorbed form stays parked until that guard is removed.
