// MissionConditionPhotographQuickly::evaluate: photograph a target before the timer runs out.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; field names are provisional.

extern "C" int sprintf(char* buffer, const char* format, ...);

class MenuManager {
public:
    enum eText {
        MissionTimerText = 16
    };

    static MenuManager* getInstance();
    void setText(eText id, const char* text, int* params);
};

class ScriptManager {
public:
    static bool s_isInMenu;
};

class LevelObject {
public:
    enum { TypeNPC = 8 };
    static signed char s_type[];

    bool isPhotographed() const
    {
        return s_type[type] == TypeNPC && (npcFlags & 0x10000) != 0;
    }

    unsigned char unknown0[0x24];
    unsigned char type;             // +36
    unsigned char unknown37[0x6fc - 0x25];
    unsigned int npcFlags;          // +0x6fc
};

class Player {
public:
    void clearPhotoTargets();

    static Player* s_player;
};

class IMissionCondition {
protected:
    const void* vtable;
};

class MissionConditionPhotographQuickly : public IMissionCondition {
public:
    bool evaluate(int elapsed);

private:
    int remaining;          // +4
    bool photographed;      // +8
    LevelObject* target;    // +12
};

static inline void showMissionTimer(char* text, int time)
{
    sprintf(text, "%02d:%02d.%02d", time / 60000, (time / 1000) % 60, (time % 1000) / 10);
}

bool MissionConditionPhotographQuickly::evaluate(int elapsed)
{
    if (!photographed && target->isPhotographed()) {
        photographed = true;
        Player::s_player->clearPhotoTargets();
        MenuManager::getInstance()->setText(MenuManager::MissionTimerText, 0, 0);
        remaining = 0;
    }

    if (remaining > 0 && !ScriptManager::s_isInMenu) {
        char text[12];
        showMissionTimer(text, remaining);
        MenuManager::getInstance()->setText(MenuManager::MissionTimerText, text, 0);
        remaining -= elapsed;
        return true;
    }

    return photographed;
}
