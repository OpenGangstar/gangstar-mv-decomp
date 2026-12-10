// Adapted from OpenGangstar/gangstar-wch-decomp commit
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/missions/Mission.cpp,
// src/game/missions/Mission.h, and src/game/characters/AnimObject.h.
// MIT notice in ../../src/game/rendering/WCH-LICENSE.txt.

class ASprite;
class IMissionCondition;
namespace Structs { struct Mission; }

// Isolated declarations for the Miami constructor pair. The existing Miami
// AnimObject constructor and its sole virtual entry establish this storage.
class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    virtual void Update(int);

private:
    float x, y, z;
    int animation;
    float frame;
    int frameLimit;
    float speed;
    bool unknown32;
    float frameStep;
    ASprite* sprite;
};

class Mission {
public:
    Mission();
    virtual ~Mission();

private:
    int currentMissionId;
    int unknown8;
    int unknown12;
    int unknown16;
    int currentMessage;
    int lastObjectiveText;
    int state;
    bool chapterStartup;
    AnimObject introAnimation;
    Structs::Mission** missions;
    int missionCount;
    IMissionCondition* conditions[8];
    int conditionCount;
    int lastFailureCause;
    int failures;
    bool hudWasVisible;
    bool skipFade;
    float savedSfxVolume;
    unsigned char unknown140[4];
    unsigned int missionMasks[8];
};

typedef char AnimObjectSizeCheck[sizeof(AnimObject) == 44 ? 1 : -1];
typedef char MissionSizeCheck[sizeof(Mission) == 176 ? 1 : -1];

Mission::Mission()
    : currentMissionId(-1), unknown8(-1), unknown12(0), unknown16(1),
      currentMessage(-1), lastObjectiveText(-1), state(0), chapterStartup(false),
      missions(0), conditionCount(0), lastFailureCause(-1), failures(0),
      hudWasVisible(false), skipFade(false)
{
    __builtin_memset(missionMasks, 0, 7 * sizeof missionMasks[0]);
    __builtin_memset(conditions, 0, sizeof conditions);
    missionMasks[7] = 0;
}
