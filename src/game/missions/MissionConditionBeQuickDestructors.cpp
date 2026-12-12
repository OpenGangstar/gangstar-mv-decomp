// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984.
// References: src/game/missions/MissionConditionBeQuick.cpp,
// MissionConditionBeQuick.h and IMissionCondition.h, and src/game/hud/MenuManager.h.
// The upstream MIT notice is retained in WCH-LICENSE.txt in this packet.

class MenuManager {
public:
    enum eText {
        MissionTimerText = 16,
        TextForceWidth = 0x7fffffff
    };

    static MenuManager* getInstance();
    void setText(eText slot, const char* text, int* arguments);
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const;
};

class MissionConditionBeQuick : public IMissionCondition {
public:
    virtual ~MissionConditionBeQuick();
    virtual bool evaluate(int elapsed);
    virtual void draw();

private:
    int duration;
};

typedef char BeQuickExtent[sizeof(MissionConditionBeQuick) == 8 ? 1 : -1];

MissionConditionBeQuick::~MissionConditionBeQuick()
{
    MenuManager::getInstance()->setText(MenuManager::MissionTimerText, static_cast<const char*>(0), 0);
}
