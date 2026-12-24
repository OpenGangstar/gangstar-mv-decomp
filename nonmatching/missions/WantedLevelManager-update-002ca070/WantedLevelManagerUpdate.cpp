// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/WantedLevelManager.cpp. WCH MIT notice retained in
// src/game/missions/WCH-LICENSE.txt.
// Miami reworks the escape timers: a tweak override for the level, a
// per-level escape threshold table and a clear request flag. Names describe
// observed use only.

extern bool g_tweakWantedLevel;
extern int g_tweakedWantedLevel;

class AchievementManager {
public:
    static AchievementManager* s_achievementManager;
    void recordBadgesEscaped(int count);
};

struct WantedMeter {
    unsigned char unknown0[112];
    bool timerActive; // +0x70
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unknown0[188];
    WantedMeter* wantedMeter; // +0xbc
};

class WantedLevelManager {
public:
    void update(double elapsed);

private:
    int unknown0;
    int level;                  // +0x4
    int unknown8;
    int unknown12;              // +0xc
    unsigned char unknown16[12];
    int unknown28;              // +0x1c
    double escapeTimes[6];      // +0x20
    double cooldownTimer;       // +0x50
    double escapeTimer;         // +0x58
    unsigned char unknown96;
    bool escaping;              // +0x61
    unsigned char unknown98;
    bool clearRequested;        // +0x63
};

void WantedLevelManager::update(double elapsed)
{
    if (g_tweakWantedLevel)
        level = g_tweakedWantedLevel;
    if (clearRequested) {
        CHudManager::s_hudManager->wantedMeter->timerActive = false;
        escaping = false;
        clearRequested = false;
        cooldownTimer = 0.0;
        return;
    }
    if (level > 0 && !escaping) {
        if (unknown28 == 0) {
            escaping = true;
            escapeTimer = 0.0;
            return;
        }
    } else if (escaping) {
        CHudManager* hud = CHudManager::s_hudManager;
        hud->wantedMeter->timerActive = true;
        if (escapeTimer >= escapeTimes[level]) {
            hud->wantedMeter->timerActive = false;
            unknown12 = 0;
            level = 0;
            AchievementManager::s_achievementManager->recordBadgesEscaped(1);
            escaping = false;
        } else {
            escapeTimer = escapeTimer + elapsed;
        }
        return;
    }
    if (cooldownTimer >= escapeTimes[0]) {
        unknown12 = 0;
        level = 0;
        cooldownTimer = 0.0;
    } else {
        cooldownTimer = elapsed + cooldownTimer;
    }
}
