// Reconstructed from Miami retail assembly.
// Small script commands: CineStart::setup, PlayerRestorePosition::setup,
// PlayerStorePosition::setup, CineFadeOut::setup,
// ActorDriveBad::resume/suspend, TimeSet::setup,
// CamToggleSniperScope::setup and FactionStatus::revert/setup.

class Player {
public:
    static Player* s_player;
    void restorePosition();
    void storePosition();
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void hide();
    void showSpyGauge(bool show);
    void toggleSnipingScope(bool enable);
};

class DayTime {
public:
    static DayTime s_dayTime;
    void setTime(int hour, int minute);
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    static bool s_factionStatus[];

    void setFactionStatus(int faction, bool status) { s_factionStatus[faction] = status; }
};

class ScriptManager {
public:
    static bool s_useSnipingTransition;
};

class Script;

namespace ScriptCommands {

class Command {
protected:
    void* vtable;
    Script* script;                         // +4
    unsigned char unknown08[8];
};

class CineStart : public Command {
public:
    void setup();

private:
    bool useSnipingTransition;              // +16
};

void CineStart::setup()
{
    ScriptManager::s_useSnipingTransition = useSnipingTransition;
}

class PlayerRestorePosition : public Command {
public:
    void setup();
};

void PlayerRestorePosition::setup()
{
    Player::s_player->restorePosition();
}

class PlayerStorePosition : public Command {
public:
    void setup();
};

void PlayerStorePosition::setup()
{
    Player::s_player->storePosition();
}

class CineFadeOut : public Command {
public:
    void setup();
};

void CineFadeOut::setup()
{
    CHudManager::s_hudManager->hide();
}

class ActorDriveBad : public Command {
public:
    void resume();
    void suspend();
};

void ActorDriveBad::resume()
{
    CHudManager::s_hudManager->showSpyGauge(true);
}

void ActorDriveBad::suspend()
{
    CHudManager::s_hudManager->showSpyGauge(false);
}

class TimeSet : public Command {
public:
    void setup();

private:
    int hour;                               // +16
};

void TimeSet::setup()
{
    DayTime::s_dayTime.setTime(hour, 0);
}

class CamToggleSniperScope : public Command {
public:
    void setup();

private:
    bool enable;                            // +16
};

void CamToggleSniperScope::setup()
{
    CHudManager::s_hudManager->toggleSnipingScope(enable);
}

class FactionStatus : public Command {
public:
    void revert();
    void setup();

private:
    bool status;                            // +16
    unsigned char unknown11[3];
    int faction;                            // +20
};

void FactionStatus::revert()
{
    FactionsManager::getInstance()->setFactionStatus(faction, true);
}

void FactionStatus::setup()
{
    FactionsManager::getInstance()->setFactionStatus(faction, status);
}

}
