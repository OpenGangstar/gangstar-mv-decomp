// Adapted from WCH Achievements.cpp (69988911f45f44aa0abe5305ed57be7161e1d984).
// Copyright (c) 2026 the Gangstar: West Coast Hustle decompilation contributors.
// The reference license is retained in src/game/meta/WCH-LICENSE.txt.

#include "AchievementManager.h"

void AchievementManager::updateRule(int id)
{
    if (evaluateRule(s_rules[id])) {
        const int count = static_cast<int>(s_rules[id].achievements.size());
        for (int i = 0; i < count; ++i)
            checkAchievement(s_rules[id].achievements.begin[i]);
    }
}
