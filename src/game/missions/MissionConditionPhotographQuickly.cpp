// MissionConditionPhotographQuickly.cpp: one source for the retail translation unit
// MissionConditionPhotographQuickly.cpp (STT_FILE #6318), verified in got-tools per-TU mode
// (miami_tu_v1). It merges mission-condition-photograph-quickly-evaluate and the draw() of
// mission-trivial.
//
// MissionConditionPhotographQuickly: photograph a target before the timer runs out.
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
    void addPhotoTarget(LevelObject* target);

    static Player* s_player;
};

// IMissionCondition is header-only in retail (its WEAK copies belong to another TU).
// cause() is declared out of line so it is the key function and those copies are not
// emitted here.
class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const;
};

class MissionConditionPhotographQuickly : public IMissionCondition {
public:
    MissionConditionPhotographQuickly(LevelObject* target, int time);
    virtual ~MissionConditionPhotographQuickly();
    virtual bool evaluate(int elapsed);
    virtual void draw();

private:
    int remaining;          // +4
    bool photographed;      // +8
    LevelObject* target;    // +12
};

void MissionConditionPhotographQuickly::draw()
{
}

MissionConditionPhotographQuickly::~MissionConditionPhotographQuickly()
{
    MenuManager::getInstance()->setText(MenuManager::MissionTimerText, 0, 0);
}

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

MissionConditionPhotographQuickly::MissionConditionPhotographQuickly(LevelObject* object, int time)
    : remaining(time), photographed(false), target(object)
{
    Player::s_player->addPhotoTarget(target);
}
