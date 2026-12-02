// Adapted from OpenGangstar/gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/missions/Mission.cpp
// and Mission.h. Reference license in ../rendering/WCH-LICENSE.txt.

// Partial storage view. Constructor stores establish the vtable pointer
// and words through offset 28. Unknown field meanings, complete class
// extent and virtual layout remain provisional.
class Mission {
    const void* vtable;
    int currentMissionId;
    int unknown8;
    int unknown12;
    int unknown16;
    int currentMessage;
    int lastObjectiveText;
    int state;
public:
    int setTextToPrint(int);
    int getCurrentMessage() const;
    int getState() const;
};

int Mission::setTextToPrint(int id)
{
    return currentMessage = id;
}

int Mission::getCurrentMessage() const
{
    return currentMessage;
}

int Mission::getState() const
{
    return state;
}
