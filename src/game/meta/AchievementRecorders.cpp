// Adapted from the MIT-licensed West Coast Hustle Achievements.cpp at
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// Copyright (c) 2026 the Gangstar: West Coast Hustle decompilation contributors.
// The notice is retained in WCH-LICENSE.txt beside this file.

// Method-only ABI view. These wrappers neither access nor allocate manager
// storage; both backend methods remain independently pinned retail imports.
#include "AchievementManager.h"

void AchievementManager::recordJump(int value)
{
    setMaxStat(16, value);
}

void AchievementManager::recordDrift(int value)
{
    setMaxStat(15, value);
}

void AchievementManager::recordVehicleSpeed(int value)
{
    setMaxStat(14, value);
}

void AchievementManager::recordBadgesEscaped(int count)
{
    incrementStat(21, count);
}
