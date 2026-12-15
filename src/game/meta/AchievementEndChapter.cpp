// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.

class AchievementManager {
public:
    void incrementStat(int id, int amount);
    void recordEndChapter(int chapter);
};

void AchievementManager::recordEndChapter(int chapter)
{
    if (chapter == 0)
        incrementStat(49, 1);
    else if (chapter == 1)
        incrementStat(50, 1);
    else if (chapter == 2)
        incrementStat(51, 1);
    else if (chapter == 3)
        incrementStat(52, 1);
    else if (chapter == 4)
        incrementStat(53, 1);
}
