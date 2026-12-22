// SideMissionManager::update: side-mission state machine.
// Reconstructed from Miami retail assembly.
// Blocked candidate (tool); see the .md file next to this source.

namespace glitch {
namespace core {
template <typename T> class vector3d;
}
}

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int id, const glitch::core::vector3d<float>* position, bool loop, int channel);
};

class CHudManager {
public:
    void toggleRadioCB(bool enable);

    static CHudManager* s_hudManager;
};

class Player {
public:
    void addCash(int amount, int duration);

    static Player* s_player;
};

class AchievementManager {
public:
    void recordMissionCash(int amount);

    static AchievementManager* s_achievementManager;
};

class SideMission {
public:
    void init();
    void start();
    void update(int elapsed);
    int getReward();
    bool finished();
};

class SideMissionManager {
public:
    static void update(unsigned int elapsed);
    static void draw();
    static bool isInSideMission();
    static bool isMissionAvailable();
    static void initMission();
    static void setNextMissionTimer();

    static SideMission* s_currentMission;
    static int s_step;
    static int s_nextMissionTimer;
};

void SideMissionManager::update(unsigned int elapsed)
{
    switch (s_step) {
    case 0:
        initMission();
        if (s_currentMission) {
            setNextMissionTimer();
            s_step = 1;
        }
        break;
    case 1:
        s_nextMissionTimer -= elapsed;
        if (isMissionAvailable()) {
            SoundManager::getInstance()->fireAndForget(283, 0, false, 0);
            CHudManager::s_hudManager->toggleRadioCB(true);
            s_currentMission->init();
            s_step = 2;
        }
        // fall through
    case 2:
        initMission();
        if (s_currentMission)
            s_currentMission->init();
        break;
    case 3:
        s_step = 4;
        break;
    case 4:
        s_currentMission->start();
        s_step = 5;
        break;
    case 5:
        s_currentMission->update(elapsed);
        if (!isInSideMission())
            s_step = 6;
        break;
    case 6: {
        int reward = s_currentMission->getReward();
        Player::s_player->addCash(reward, 3000);
        AchievementManager::s_achievementManager->recordMissionCash(reward);
        if (s_currentMission->finished()) {
            s_step = 0;
        } else {
            setNextMissionTimer();
            s_step = 3;
        }
        break;
    }
    }
    draw();
}
