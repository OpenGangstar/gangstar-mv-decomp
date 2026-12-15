// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/meta/Achievements.cpp:52. See src/game/world/WCH-LICENSE.txt.

class AchievementManager {
public:
    struct Stat {
        int getValue() const;
        int unknown0;
        int format;
        int unknown8;
        int value;      // +0x0c
    };
};

int AchievementManager::Stat::getValue() const
{
    return value;
}
