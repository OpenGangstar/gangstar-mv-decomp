// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/meta/Achievements.cpp:76. See src/game/world/WCH-LICENSE.txt.
//
// Miami form verified from retail assembly: the comparison result is kept
// in a bool, which marks the rule complete (flag 2) when true. Operations
// 0, 6, 7 and anything above 8 fail.

class AchievementManager {
public:
    struct Stat {
        int getValue() const;
    };
    struct AchievementRule {
        unsigned int operation;
        int statID;
        int threshold;
        unsigned int flags;     // +0x0c
    };

    Stat* getStatFromID(int id) const;
    bool evaluateRule(AchievementRule& rule) const;
};

bool AchievementManager::evaluateRule(AchievementRule& rule) const
{
    if (rule.flags & 2)
        return true;
    Stat* stat = getStatFromID(rule.statID);
    bool result;
    switch (rule.operation) {
    case 1: {
        int value = stat->getValue();
        result = rule.threshold == value;
        break;
    }
    case 2: {
        int value = stat->getValue();
        result = rule.threshold < value;
        break;
    }
    case 3: {
        int value = stat->getValue();
        result = rule.threshold <= value;
        break;
    }
    case 4: {
        int value = stat->getValue();
        result = rule.threshold > value;
        break;
    }
    case 5: {
        int value = stat->getValue();
        result = rule.threshold >= value;
        break;
    }
    case 8: {
        int value = stat->getValue();
        result = (rule.threshold & ~value) == 0;
        break;
    }
    default:
        return false;
    }
    if (result)
        rule.flags |= 2;
    return result;
}
