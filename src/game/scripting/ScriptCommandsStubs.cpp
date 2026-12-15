// Reconstructed from Miami retail assembly.
// Small ScriptCommands hooks. Declared without the retail virtual/base
// context; offsets are observed in the Miami bodies.
namespace ScriptCommands {

struct ActorWaitAndSet { void setup(); };
void ActorWaitAndSet::setup() {}

struct ActorKnockOut { bool update(int elapsed); };
bool ActorKnockOut::update(int) { return true; }

struct CineFadeIn { void setup(); };
void CineFadeIn::setup() {}

class Dialog {
public:
    void soundCompleted(int sound);

private:
    unsigned char unknown0[64];
    int completedSound;  // +64
    bool soundDone;      // +68
};

void Dialog::soundCompleted(int sound)
{
    completedSound = sound;
    soundDone = true;
}

struct HudHighlight {
    void setup();
    void skip();
};
void HudHighlight::setup() {}
void HudHighlight::skip() {}

class MissionStart {
public:
    int getMissionID();

private:
    unsigned char unknown0[16];
    int missionID; // +16
};
int MissionStart::getMissionID() { return missionID; }

class MissionChapterEndAchievement {
public:
    int getChapterID();

private:
    unsigned char unknown0[16];
    int chapterID; // +16
};
int MissionChapterEndAchievement::getChapterID() { return chapterID; }

class MissionStoreID {
public:
    void setup();
    void skip();
    int getMissionID();

private:
    unsigned char unknown0[16];
    int missionID; // +16
};
void MissionStoreID::setup() {}
void MissionStoreID::skip() {}
int MissionStoreID::getMissionID() { return missionID; }

struct StoryWaitWantedLevel { void setup(); };
void StoryWaitWantedLevel::setup() {}

struct StoryWaitEscape { void setup(); };
void StoryWaitEscape::setup() {}

class StoryWait {
public:
    void setup();

private:
    unsigned char unknown0[20];
    int remaining; // +20, reset to -1
};
void StoryWait::setup() { remaining = -1; }

struct SystemRepeatRandom { void setup(); };
void SystemRepeatRandom::setup() {}

struct SystemDebug { void setup(); };
void SystemDebug::setup() {}

struct RaceWaitEnded { void setup(); };
void RaceWaitEnded::setup() {}

}
