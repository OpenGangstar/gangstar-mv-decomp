#pragma once

// Partial ABI view for these methods and static data.
// This declaration makes no claim about the complete manager instance layout.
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

    // Only the rule ID vector and stride are needed by updateStat.
    struct Stat {
        unsigned int unknown[4];
        AchievementIds rules;
    };
    typedef char StatRecordSize[sizeof(Stat) == 28 ? 1 : -1];

    static Stat* s_stats;
    static AchievementRule* s_rules;

    bool evaluateRule(AchievementRule& rule) const;
    void checkAchievement(int achievementId);

public:
    void updateStat(int id);
    void updateRule(int id);
    void recordJump(int value);
    void recordDrift(int value);
    void recordVehicleSpeed(int value);
    void recordBadgesEscaped(int count);
private:
    void setMaxStat(int id, int value);
    void incrementStat(int id, int amount);
};
