// Adapted from WCH Achievements.cpp (69988911f45f44aa0abe5305ed57be7161e1d984).
// Copyright (c) 2026 the Gangstar: West Coast Hustle decompilation contributors.
// The reference license is retained in src/game/meta/WCH-LICENSE.txt.

class AchievementManager {
    // ABI view of the three pointer words in the retail rule's vector.
    struct AchievementIds {
        int* begin;
        int* end;
        int* capacityEnd;

        unsigned int size() const
        {
            return static_cast<unsigned int>(end - begin);
        }
    };

    struct AchievementRule {
        unsigned int operation;
        int statId;
        int threshold;
        unsigned int flags;
        AchievementIds achievements;
    };

    typedef char RuleRecordSize[sizeof(AchievementRule) == 28 ? 1 : -1];

    static AchievementRule* s_rules;

    bool evaluateRule(AchievementRule& rule) const;
    void checkAchievement(int achievementId);

public:
    void updateRule(int id);
};

void AchievementManager::updateRule(int id)
{
    if (evaluateRule(s_rules[id])) {
        const int count = static_cast<int>(s_rules[id].achievements.size());
        for (int i = 0; i < count; ++i)
            checkAchievement(s_rules[id].achievements.begin[i]);
    }
}
