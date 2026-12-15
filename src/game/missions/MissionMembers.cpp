// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/Mission.cpp:37. See src/game/world/WCH-LICENSE.txt.
// removeCondition has no WCH counterpart and is reconstructed from Miami
// retail assembly at 0x2e4ccc. Partial Miami storage view only.

namespace Structs { struct Mission; }

class IMissionCondition {
public:
    virtual ~IMissionCondition();
};

class Mission {
public:
    Structs::Mission* mission(int index) const;
    int getLastObjectiveText() const;
    void registerCondition(IMissionCondition* condition);
    void removeCondition(IMissionCondition* condition);
    void clearConditions();
    bool objective(int id, bool silent);
    void message(int id);

private:
    const void* vtable;
    int currentMissionId;
    int unknown8;
    int unknown12;
    int unknown16;
    int currentMessage;
    int lastObjectiveText;               // +24
    int state;                           // +28
    unsigned char unknown32[0x50 - 0x20];
    Structs::Mission** missions;         // +80
    int missionCount;                    // +84
    IMissionCondition* conditions[8];    // +88
    int conditionCount;                  // +120
};

Structs::Mission* Mission::mission(int index) const
{
    if (index < 0 || index >= missionCount)
        return 0;
    return missions[index];
}

int Mission::getLastObjectiveText() const
{
    if (state == 4)
        return lastObjectiveText;
    return -1;
}

void Mission::registerCondition(IMissionCondition* condition)
{
    if (conditionCount < 8)
        conditions[conditionCount++] = condition;
}

void Mission::removeCondition(IMissionCondition* condition)
{
    if (conditionCount <= 0)
        return;

    bool found = false;
    for (int i = 0; i < conditionCount; ++i) {
        if (conditions[i] == condition) {
            found = true;
            delete condition;
        } else if (found) {
            conditions[i - 1] = conditions[i];
        }
    }
    conditions[--conditionCount] = 0;
}

void Mission::clearConditions()
{
    for (int i = 0; i < conditionCount; ++i) {
        delete conditions[i];
        conditions[i] = 0;
    }
    conditionCount = 0;
}

bool Mission::objective(int id, bool silent)
{
    lastObjectiveText = id;
    if (!silent)
        message(id);
    return true;
}
