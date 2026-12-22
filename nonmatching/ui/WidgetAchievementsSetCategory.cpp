// Widgets::Achievements::SetCategory, reconstructed from Miami retail assembly.

class AchievementManager {
public:
    struct Achievement {
        int category;
    };

    const Achievement* getAchievementFromID(int id) const;

    static AchievementManager* s_achievementManager;
    static int s_achievementCount;
};

namespace Widgets {

class Achievements {
public:
    void SetCategory(int category);

private:
    unsigned char unobserved0[20];
    int total;  // +20
    unsigned char unobserved24[12];
    int category;  // +36
    unsigned char unobserved40[4];
    int ids[24];   // +44
    int count;     // +140
};

void Achievements::SetCategory(int category)
{
    this->category = category;
    count = 0;
    int achievementCount = AchievementManager::s_achievementCount;
    if (achievementCount > 0) {
        AchievementManager* manager = AchievementManager::s_achievementManager;
        int i = 0;
        do {
            if (manager->getAchievementFromID(i)->category == this->category)
                ids[count++] = i;
        } while (++i < achievementCount);
    }
    total = count;
}

}  // namespace Widgets
