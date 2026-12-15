// Reconstructed from Miami retail assembly.
// Counts a failure on the current story mission, aborts it and clears the
// widget's pending selection (+24).

class Mission {
public:
    int failureCount() const;
    void setFailureCount(int count);
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void missionAbort();

    int unknown0;
    Mission* currentMission;  // +4
};

class MenuWidget {
protected:
    unsigned char unobserved0[20];
};

namespace Widgets {
class Mission : public MenuWidget {
public:
    void Abort();

private:
    int unknown20;
    int pendingAction;  // +24
};
}  // namespace Widgets

void Widgets::Mission::Abort()
{
    StoryManager* story = StoryManager::getInstance();
    ::Mission* mission = StoryManager::getInstance()->currentMission;
    mission->setFailureCount(mission->failureCount() + 1);
    story->missionAbort();
    pendingAction = 0;
}
