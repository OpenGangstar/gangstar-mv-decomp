// Nonmatching candidate. Miami AchievementManager::clear, reconstructed from the pinned Miami
// listing. The stat, rule and achievement arrays are deleted and reset to
// null. Stat and AchievementRule have out-of-line destructors; an
// achievement's inline destructor deletes its rule ID array (+8).

template<typename T>
inline void SafeDeleteArray(T*& pointer)
{
    delete[] pointer;
    pointer = 0;
}

class AchievementManager {
public:
    struct Stat {
        ~Stat();
        unsigned int storage[7];
    };

    struct AchievementRule {
        ~AchievementRule();
        unsigned int storage[7];
    };

    struct Achievement {
        ~Achievement()
        {
            if (rules) {
                delete[] rules;
                rules = 0;
            }
        }
        unsigned int unknown0[2];
        int* rules;
        unsigned int unknownC[4];
    };

    typedef char StatSize[sizeof(Stat) == 28 ? 1 : -1];
    typedef char RuleSize[sizeof(AchievementRule) == 28 ? 1 : -1];
    typedef char AchievementSize[sizeof(Achievement) == 28 ? 1 : -1];

    static Stat* s_stats;
    static AchievementRule* s_rules;
    static Achievement* s_achievements;

    void clear();
};

void AchievementManager::clear()
{
    delete[] s_stats;
    s_stats = 0;
    delete[] s_rules;
    s_rules = 0;
    delete[] s_achievements;
    s_achievements = 0;
}
