// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional.

extern "C" int strcmp(const char* left, const char* right);

class MissionConditionBeQuick {
public:
    void draw();
};

class MissionConditionSetUsUpTheBomb : public MissionConditionBeQuick {
public:
    void draw();
};

void MissionConditionSetUsUpTheBomb::draw()
{
    MissionConditionBeQuick::draw();
}

class GSFade;

class StateMachine {
public:
    static StateMachine* getInstance();
    template<class T> T* pushState();
};

class SideMission {
public:
    int getReward();
    void fadeInFadeOut();

private:
    unsigned char unknown0[0x10];
    float reward; // +16
};

int SideMission::getReward()
{
    return static_cast<int>(reward);
}

void SideMission::fadeInFadeOut()
{
    StateMachine::getInstance()->pushState<GSFade>();
}

class LevelObject {
public:
    unsigned char unknown0[0x1c];
    const char* name; // +28
};

class IterationConditionName {
public:
    bool IsRespected(LevelObject& object, int index) const;

private:
    const void* vtable;
    const char* name; // +4
};

bool IterationConditionName::IsRespected(LevelObject& object, int) const
{
    if (!object.name)
        return false;
    return strcmp(name, object.name) == 0;
}
