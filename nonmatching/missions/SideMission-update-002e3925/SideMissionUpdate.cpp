// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/SideMission.cpp and SideMission.h.
// MIT license and content notice in src/game/missions/WCH-LICENSE.txt.
//
// Isolated Miami ARM ABI views. Unobserved layout, field names, helper
// returns and virtual receiver types are provisional. Only update is selected.

// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 vector3d.h: partial three-component value interface only.
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be clearly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.

extern "C" double sqrt(double);
extern "C" int sprintf(char*, const char*, ...);

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
} }

typedef glitch::core::vector3d<float> Position;

struct Vehicle;
struct Player;

// Position returns three words via hidden result storage. The receiver
// follows in r1. Slot +92 is shared by the observed position interfaces.
template<class Receiver> struct PositionSlots {
    void (*unknown[23])();
    Position (*GetPosition)(const Receiver*);
};

struct Vehicle {
    const PositionSlots<Vehicle>* slots;
};

struct Character {
    const PositionSlots<Character>* slots;
    void turnToward(const Position&, bool);
};

struct PlayerSlots {
    void (*unknown[17])();
    Vehicle* (*getVehicle)(const Player*);
};

struct Player {
    const PlayerSlots* slots;
    Character character; // Secondary address point at player + 4.
    static Player* s_player;
};

struct StringManager {
    const char* getString(int) const;
};

struct Application {
    char unknown[0x179e0];
    StringManager* strings;
    static Application* GetInstance();
};

struct MenuManager {
    enum eText { Objective = 9, Completed = 11 };
};

struct Message {
    void setMessage(const char*, int);
    void setMessage(int, int, MenuManager::eText);
};

struct CHudManager {
    char unknown[196];
    Message* objective;
    Message* heading;
    static CHudManager* s_hudManager;
};

struct AchievementManager {
    static AchievementManager* s_achievementManager;
    void recordTaxiSideMission();
    void recordDeliverySideMission();
    void recordAmbulanceSideMission();
};

struct ScriptManager {
    static ScriptManager* getInstance();
    void unlockFrozenScripts();
};

class SideMission;
struct SideMissionManager {
    static SideMission* s_taxiSideMission;
    static SideMission* s_deliverySideMission;
    static SideMission* s_ambulanceSideMission;
};

class SideMission {
public:
    virtual void begin(Position, int, int&, float&) = 0;
    virtual bool pickUp(Position, int&, float&, int) = 0;
    virtual bool dropOff(Position, int) = 0;
    virtual void end() = 0;
    virtual void clean() = 0;
    virtual int getMoneyReward() = 0;
    virtual int getGoalMessage() = 0;
    virtual int getStartMessage() = 0;
    virtual int getEndMessage() = 0;
    virtual int getObj1Message() = 0;
    virtual int getObj2Message() = 0;
    void updateTimer(int elapsed);
    void update(int elapsed);

private:
    int activeState;
    int difficulty;
    int timer;
    float reward;
    int stopReason;
    Character* passenger;
    unsigned char trackPlayer;
};

typedef char VectorExtent[sizeof(Position) == 12 ? 1 : -1];
typedef char PlayerViewExtent[sizeof(Player) == 8 ? 1 : -1];
typedef char PositionTableExtent[sizeof(PositionSlots<Vehicle>) == 96 ? 1 : -1];
typedef char PlayerTableExtent[sizeof(PlayerSlots) == 72 ? 1 : -1];
typedef char MissionPrefixExtent[sizeof(SideMission) == 32 ? 1 : -1];
typedef char HudPrefixExtent[sizeof(CHudManager) == 204 ? 1 : -1];

static const char sideMissionGoalFormat[] = "%s %i/%i";

void SideMission::update(int elapsed)
{
    updateTimer(elapsed);
    Player* player = Player::s_player;
    Vehicle* vehicle = player->slots->getVehicle(player);

    if (passenger && trackPlayer) {
        Character* actor = &player->character;
        const Position from = actor->slots->GetPosition(actor);
        const Position to = passenger->slots->GetPosition(passenger);
        const float dx = from.X - to.X;
        const float dy = from.Y - to.Y;
        const float dz = from.Z - to.Z;
        const float distance = static_cast<float>(
            sqrt(static_cast<double>(dx * dx + dy * dy + dz * dz)));
        if (distance < 5000.0f) {
            Character* rider = passenger;
            rider->turnToward(actor->slots->GetPosition(actor), false);
        }
    }
    if (!vehicle)
        return;

    const Position position = vehicle->slots->GetPosition(vehicle);
    switch (activeState) {
    case 1: {
        char label[32];
        StringManager* strings = Application::GetInstance()->strings;
        const char* goal = strings->getString(getGoalMessage());
        sprintf(label, sideMissionGoalFormat, goal, difficulty, 10);
        CHudManager* hud = CHudManager::s_hudManager;
        hud->heading->setMessage(label, 3000);
        const int message = getObj1Message();
        hud->objective->setMessage(message, 3000, MenuManager::Objective);

        if (reward > 0.0f)
            reward = 0.0f;
        else
            timer = 0;
        begin(position, difficulty, timer, reward);
        activeState = 2;
        break;
    }
    case 2:
        if (pickUp(position, timer, reward, elapsed))
            activeState = 3;
        break;
    case 3: {
        CHudManager* hud = CHudManager::s_hudManager;
        const int message = getObj2Message();
        hud->objective->setMessage(message, 3000, MenuManager::Objective);
        activeState = 4;
        break;
    }
    case 4:
        if (dropOff(position, elapsed))
            activeState = 5;
        break;
    case 5:
        activeState = 6;
        break;
    case 6:
        ++difficulty;
        if (this == SideMissionManager::s_taxiSideMission)
            AchievementManager::s_achievementManager->recordTaxiSideMission();
        else if (this == SideMissionManager::s_deliverySideMission)
            AchievementManager::s_achievementManager->recordDeliverySideMission();
        else if (this == SideMissionManager::s_ambulanceSideMission)
            AchievementManager::s_achievementManager->recordAmbulanceSideMission();

        if (difficulty > 10) {
            reward += getMoneyReward();
            CHudManager* hud = CHudManager::s_hudManager;
            hud->heading->setMessage(0x3053, 3000, MenuManager::Completed);
            const int message = getEndMessage();
            hud->objective->setMessage(message, 3000, MenuManager::Objective);
            stopReason = 1;
            ScriptManager::getInstance()->unlockFrozenScripts();
        }
        activeState = 0;
        break;
    }
}
