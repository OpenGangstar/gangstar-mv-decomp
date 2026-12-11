// Adapted from OpenGangstar/gangstar-wch-decomp, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984, SideMissionManager.cpp and .h.
// MIT notice in ../../src/game/rendering/WCH-LICENSE.txt.

extern "C" long lrand48();

class SideMissionManager {
public:
    static void setNextMissionTimer();

private:
    static int s_nextMissionTimer;
};

void SideMissionManager::setNextMissionTimer()
{
    s_nextMissionTimer = 2000 + lrand48() % 1000;
}
