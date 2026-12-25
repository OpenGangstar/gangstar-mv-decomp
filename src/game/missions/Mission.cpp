// Reconstructed from Miami retail assembly.
// Mission.cpp translation unit (retail file symbol index 6197): the story
// mission driver.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/Mission.cpp, Mission.h and MissionData.h, with record
// layouts from core/ASprite.h and core/Rct.h. See src/game/world/WCH-LICENSE.txt.
// removeCondition, message, load and the mission masks have no WCH
// counterpart. Miami draws nothing in the intro state (2), uses a zero
// default alpha in state 3, and shows menu text 0x3053.
// Partial Miami ABI views only; field names are provisional. Mission's only
// virtual is its destructor, so this TU emits _ZTV7Mission. Miami embeds the
// intro AnimObject at +0x24.
// fail, startSilent and the destructors are from legacy-a's units.
// Retail builds Mission.cpp with -fstack-protector (load) and
// -fno-data-sections (the header's glitch::ps::vHalf precedes the assertion
// once-flags in the TU's .bss).

extern "C" void* memset(void* destination, int value, unsigned int size);

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

inline void* operator new[](unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X;
    T Y;
    T Z;
};

template<class T> class rect {
public:
    rect(T x, T y, T x2, T y2) : left(x), top(y), right(x2), bottom(y2) {}

    T left, top, right, bottom;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}

namespace video {
class SColor {
public:
    SColor(unsigned int a, unsigned int r, unsigned int g, unsigned int b)
    {
        A = a;
        R = r;
        G = g;
        B = b;
    }

    unsigned char R, G, B, A;
};

class C2DDriver {
public:
    void draw2DRectangle(SColor color, const core::rect<int>& position,
                         const core::rect<int>* clip);
};
}
}

struct MiamiDevice {
    unsigned char unknown0[0x14];
    glitch::video::C2DDriver* driver; // +20
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
    void SetDrawAll(bool drawAll);

    unsigned char unknown0[0x179bc];
    MiamiDevice* device; // +0x179bc
};

class MenuManager {
public:
    enum eText { MissionText = 9, ObjectiveText = 10, Text11 = 11 };
    static MenuManager* getInstance();
    void setText(eText slot, int id, int* parameters);
    void showChapterIntro(int chapter, int mission, int title, int text, int image, int mask);
    void hideChapterIntro();

    unsigned char unknown0[0x1f8];
    bool redrawAll;          // +504
    unsigned char unknown505[0x204 - 0x1f9];
    int chapterIntroState;   // +516
};

namespace glf {
int Assert(const char* file, int line, const char* expression, ...);
}

#define GLF_ASIZEOF(a) (sizeof(a) / sizeof((a)[0]))
#define MISSION_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\Mission.cpp"
#define GLF_ASSERT_AT(line, cond)                                         \
    do {                                                                  \
        static bool isIgnoreAssert = false;                               \
        if (!isIgnoreAssert && !(cond)) {                                 \
            if (glf::Assert(MISSION_FILE, line, #cond) == 1)              \
                isIgnoreAssert = true;                                    \
        }                                                                 \
    } while (0)

class SoundManager {
public:
    static SoundManager* getInstance();
    int fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop,
        int volume);
    void stop(int sound, int channel, float fade);
    float getSfxVolume() const;
    float getJustSfxVolume() const;
    void setJustSfxVolume(float volume);
    void playPriorityAudio(int sound, bool loop);
};

class Message {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16();
    virtual void showMessage(int text, int duration, int priority); // +68
    void clearMessage(bool clearAnimation);
    void setMessage(int text, int duration, MenuManager::eText type);
};

class CHudManager {
public:
    unsigned char unknown0[0xc4];
    Message* missionMessage;        // +196
    Message* titleMessage;          // +200
    Message* objectiveMessage;      // +204
    void hideMinisave();
    void activateScreen();
    void deactivateScreen();
    void lock();
    void unlock();
    void show();
    bool isVisible() const;
    void hide();
    // The declaration is const: start() and end() depend on it (see
    // docs/matches/Mission-end-research.md).
    static CHudManager* const s_hudManager;
};

class Stream {
public:
    virtual void streamKeyFunction();
    virtual ~Stream() {}
};

class ResStream : public Stream {
public:
    ResStream(const char* file, int mode);
    virtual void resStreamKeyFunction();
    virtual ~ResStream();

private:
    unsigned char unknown4[0x41c];
};

class DataStream : public Stream {
public:
    enum endian {};
    DataStream(Stream& stream, endian order);
    virtual void dataStreamKeyFunction();
    virtual ~DataStream() {}
    int ReadInt();
    char* ReadAndAllocateString();

private:
    Stream* stream;
    int order;
    int unknown12;
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char* GetDefaultFilename();
    void SampleAndSave(const char* filename);

private:
    // Two words: retail's start() has no stack check, which an array of eight characters would add.
    int unknown0;
    int unknown4;
};

class SideMissionManager {
public:
    static void stop(bool failed);
};

class Player {
public:
    void addCash(int amount, int duration);
    void clearPhotoTargets();

    static Player* s_player;
};

class AchievementManager {
public:
    void recordMissionCash(int cash);
    void recordMissionEnded();

    static AchievementManager* const s_achievementManager;
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void resetWantedLevel();
};

class Script;

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isChapterStartup(const Script* script) const;
    bool areBlockingCommandsSkipped() const;
    bool isInCinematic() const;
    bool checkScreenPress();

    unsigned char unobserved00[0x14];
    Script* currentScript; // +0x14
};

class AnimObject {
public:
    AnimObject();
    ~AnimObject();

    unsigned int unobserved00[0x2c / 4];  // word aligned: the intro member sits at +36
};

class IMissionCondition {
public:
    virtual ~IMissionCondition();
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0; // +12
    virtual int failureCause() = 0; // +16
};

namespace Structs {
struct Mission {
    Mission()
        : unknown0(0), unknown4(0), unknown8(0), unknown12(0), unknown16(0), unknown20(0),
          unknown24(0), unknown28(0), unknown32(0), unknown36(0), unknown40(0)
    {
    }
    // Generated reader (readstrct_*.h): a header-inline body that retail
    // keeps out of line as a WEAK COMDAT copy called from load.
    __attribute__((noinline)) void Read(DataStream& stream)
    {
        unknown0 = stream.ReadInt();
        unknown4 = stream.ReadInt();
        unknown8 = stream.ReadInt();
        unknown12 = stream.ReadAndAllocateString();
        unknown16 = stream.ReadInt();
        unknown20 = stream.ReadInt();
        unknown24 = stream.ReadInt();
        unknown28 = stream.ReadInt();
        unknown32 = stream.ReadInt();
        unknown36 = stream.ReadInt();
        unknown40 = stream.ReadInt();
    }

    int unknown0, unknown4, unknown8;
    char* unknown12;
    int unknown16, unknown20, unknown24, unknown28, unknown32, unknown36, unknown40;
};
}

// Inferred. The level is never written, so GCC removes the test in Mission::isTextOver() after the
// branches were estimated, and retail cannot show it. Its only effect is that the end of
// Mission::update() counts as colder than the switch.
static int s_textTraceLevel = 0;

class Mission {
public:
    enum State {
        STATE_FADE = 1,
        STATE_INTRO = 2,
        STATE_RUNNING = 4,
        STATE_ENDED = 5,
        STATE_FAILED = 6
    };

    Mission();
    virtual ~Mission();
    void idle();
    int setTextToPrint(int id);
    Structs::Mission* mission(int index) const;
    int getLastObjectiveText() const;
    int getCurrentMessage() const;
    void registerCondition(IMissionCondition* condition);
    void removeCondition(IMissionCondition* condition);
    void clearConditions();
    int getState() const;
    int failureCause() const;
    int failureCount() const;
    void skipFadeOut();
    void resumeFadeOut();
    void setFailureCount(int count);
    void* getMissionMasks();
    void draw();
    void message(int text);
    bool objective(int id, bool silent);
    void setMissionInMissionMask(int chapter, int mission, int step);
    int getMissionMask(int chapter, int mission) const;
    void load(const char* file);
    void fail();
    void update(int elapsed);
    // Inferred helper: separate returns give retail's order at the end of update().
    bool isTextOver()
    {
        if (s_textTraceLevel > 0) {
            setTextToPrint(currentMessage);
            return false;
        }
        if (currentMessage < 0)
            return false;
        if (textDuration <= 0)
            return true;
        return textTimer <= 0;
    }
    bool end();
    bool start(int index, int duration, bool resume);
    bool startSilent(int missionId);

private:
    int currentMissionId;
    int textTimer;                       // +8
    int textDuration;                    // +12
    int unknown16;                       // +16
    int currentMessage;                  // +20
    int lastObjectiveText;               // +24
    int state;                           // +28
    bool chapterStartup;                 // +32
    AnimObject intro;                    // +36

    Structs::Mission** missions;         // +80
    int missionCount;                    // +84
    IMissionCondition* conditions[8];    // +88
    int conditionCount;                  // +120
    int cause;                           // +124
    int failures;                        // +128
    bool hudWasVisible;                  // +132
    bool fadeOutSkipped;                 // +133
    float savedSfxVolume;                // +136
    unsigned char unknown140[4];
    int m_missionMask[8];                // +144
};

struct __attribute__((packed)) SpriteBounds {
    short coordinates[8];
};

struct __attribute__((packed)) SpriteFrame {
    short moduleCount;
    unsigned char unknown2[2];
    SpriteBounds bounds;
    short firstModule;
    unsigned char unknown22[2];
    unsigned int nameOffset;
};

struct __attribute__((packed)) SpriteFrameModule {
    unsigned short module;
    short x;
    short y;
    unsigned char unknown6;
    unsigned char flags;
};

struct __attribute__((packed)) SpriteModule {
    unsigned char kind;
    unsigned char unknown1[5];
    short width;
    short height;
};

class ASprite {
public:
    const SpriteFrame* GetFrame(int index) const;
    const SpriteFrameModule* GetFModule(int index) const;
    const SpriteModule* GetModule(int index) const;
};

// The Rct<int> destructors and vtable are WEAK copies that retail keeps here.
template <class T>
struct Rct {
    Rct(T left, T top, T right, T bottom) : left(left), top(top), right(right), bottom(bottom) {}
    virtual ~Rct() {}
    T left;
    T top;
    T right;
    T bottom;
};

int Mission::setTextToPrint(int id)
{
    return currentMessage = id;
}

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

int Mission::getCurrentMessage() const
{
    return currentMessage;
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

int Mission::getState() const
{
    return state;
}

int Mission::failureCause() const
{
    return cause;
}

int Mission::failureCount() const
{
    return failures;
}

void Mission::setFailureCount(int count)
{
    failures = count;
}

void* Mission::getMissionMasks()
{
    return m_missionMask;
}

void Mission::skipFadeOut()
{
    fadeOutSkipped = true;
}

void Mission::resumeFadeOut()
{
    fadeOutSkipped = false;
}

void Mission::idle()
{
    currentMissionId = -1;
    textTimer = 0;
    textDuration = 0;
    setTextToPrint(-1);
    clearConditions();
    MenuManager::getInstance()->setText(MenuManager::Text11, -1, 0);
    MenuManager::getInstance()->setText(MenuManager::ObjectiveText, -1, 0);
    CHudManager* hud = CHudManager::s_hudManager;
    hud->objectiveMessage->clearMessage(true);
    hud->missionMessage->clearMessage(true);
    state = 0;
}

void Mission::draw()
{
    Application* app = Application::GetInstance();
    int width, height;
    app->GetScreenDimensions(width, height);
    glitch::video::C2DDriver* driver = app->device->driver;

    switch (state) {
    case 1: {
        int alpha = textDuration > 0 ? textTimer * 255 / textDuration : 255;
        if (unknown16 == 1)
            alpha = 255 - alpha;
        driver->draw2DRectangle(glitch::video::SColor(alpha, 0, 0, 0),
            glitch::core::rect<int>(0, 0, width, height), 0);
        break;
    }
    case 3: {
        int alpha = textDuration > 0 ? textTimer * 255 / textDuration : 0;
        if (unknown16 == 1)
            alpha = 255 - alpha;
        driver->draw2DRectangle(glitch::video::SColor(alpha, 0, 0, 0),
            glitch::core::rect<int>(0, 0, width, height), 0);
        break;
    }
    case 2:
        break;
    case 5:
        MenuManager::getInstance()->setText(MenuManager::Text11, 0x3053, 0);
        break;
    default:
        for (int i = 0; i < conditionCount; ++i)
            conditions[i]->draw();
        break;
    }
}

void Mission::fail()
{
    if (currentMissionId >= 0 && state == STATE_RUNNING) {
        failures++;
        state = STATE_FAILED;
        textTimer = 0;
        textDuration = 0;
        setTextToPrint(-1);
        clearConditions();
        Player::s_player->clearPhotoTargets();
        WantedLevelManager::getInstance()->resetWantedLevel();
    }
}

void Mission::update(int elapsed)
{
    if (textTimer > 0)
        textTimer -= elapsed;

    switch (state) {
    default:
        break;
    case 5:
        if (textDuration <= 0 || textTimer <= 0 || ScriptManager::getInstance()->areBlockingCommandsSkipped()) {
            state = 0;
            SoundManager::getInstance()->setJustSfxVolume(savedSfxVolume);
            currentMissionId = -1;
            setTextToPrint(-1);
            MenuManager::getInstance()->setText(MenuManager::Text11, -1, 0);
        }
        break;
    case 1:
        if (textTimer <= 0 || ScriptManager::getInstance()->areBlockingCommandsSkipped()) {
            textTimer = 3000;
            textDuration = 3000;
            CHudManager::s_hudManager->missionMessage->setMessage(currentMessage, -1,
                static_cast<MenuManager::eText>(12));
            state = 2;
        }
        break;
    case 3:
        if (textTimer <= 0 || ScriptManager::getInstance()->areBlockingCommandsSkipped()) {
            textTimer = 0;
            textDuration = 0;
            if (MenuManager::getInstance()->chapterIntroState == 3 || ScriptManager::getInstance()->areBlockingCommandsSkipped()) {
                state = 4;
                chapterStartup = ScriptManager::getInstance()->isChapterStartup(
                    ScriptManager::getInstance()->currentScript);
                CHudManager* hud = CHudManager::s_hudManager;
                hud->activateScreen();
                if (hudWasVisible && !ScriptManager::getInstance()->isInCinematic())
                    hud->show();
                hud->unlock();
                hud->missionMessage->clearMessage(true);
                SoundManager::getInstance()->setJustSfxVolume(savedSfxVolume);
            } else if (MenuManager::getInstance()->chapterIntroState == 1) {
                MenuManager::getInstance()->hideChapterIntro();
                textTimer = 500;
                textDuration = 500;
            }
        }
        break;
    case 2:
        if (ScriptManager::getInstance()->checkScreenPress() || ScriptManager::getInstance()->areBlockingCommandsSkipped()
            || textDuration <= 0 || textTimer <= 0) {
            textTimer = 1000;
            textDuration = 1000;
            state = 3;
            unknown16 = 0;
            // Inferred: the comparison with zero raises the estimate of this branch, the code stays the same.
            const int skipped = ScriptManager::getInstance()->areBlockingCommandsSkipped();
            if (skipped > 0) {
                state = 4;
                textTimer = 0;
                textDuration = 0;
                chapterStartup = ScriptManager::getInstance()->isChapterStartup(
                    ScriptManager::getInstance()->currentScript);
                CHudManager* hud = CHudManager::s_hudManager;
                hud->activateScreen();
                if (hudWasVisible && !ScriptManager::getInstance()->isInCinematic())
                    hud->show();
            }
            CHudManager::s_hudManager->missionMessage->clearMessage(false);
        }
        break;
    case 4:
        if (MenuManager::getInstance()->redrawAll) {
            Application::GetInstance()->SetDrawAll(true);
            MenuManager::getInstance()->redrawAll = false;
        }
        for (int i = 0; i < conditionCount; i++) {
            if (!conditions[i]->evaluate(elapsed)) {
                cause = conditions[i]->failureCause();
                fail();
                goto clearText;
            }
        }
        break;
    }

    if (isTextOver()) {
clearText:
        setTextToPrint(-1);
    }
}

void Mission::message(int newText)
{
    if (currentMessage != newText) {
        setTextToPrint(newText);
        if (newText != -1)
            SoundManager::getInstance()->fireAndForget(101, 0, false, 0);
    }
    int duration = newText != -1 ? 3000 : 0;
    textTimer = duration;
    textDuration = duration;
    CHudManager::s_hudManager->objectiveMessage->showMessage(currentMessage, duration, 10);
}

bool Mission::objective(int id, bool silent)
{
    lastObjectiveText = id;
    if (!silent)
        message(id);
    return true;
}

bool Mission::startSilent(int missionId)
{
    if (missionId < 0 || missionId >= missionCount)
        return false;
    state = STATE_RUNNING;
    ScriptManager* scriptManager = ScriptManager::getInstance();
    chapterStartup = scriptManager->isChapterStartup(ScriptManager::getInstance()->currentScript);
    CHudManager::s_hudManager->hideMinisave();
    return true;
}

bool Mission::end()
{
    if (currentMissionId < 0)
        return false;
    clearConditions();
    textTimer = 3000;
    textDuration = 3000;
    setTextToPrint(missions[currentMissionId]->unknown8);
    CHudManager::s_hudManager->missionMessage->setMessage(currentMessage, textDuration,
        MenuManager::MissionText);
    Player::s_player->addCash(missions[currentMissionId]->unknown0, textDuration);
    AchievementManager* achievements = AchievementManager::s_achievementManager;
    achievements->recordMissionCash(missions[currentMissionId]->unknown0);
    Player::s_player->clearPhotoTargets();
    state = STATE_ENDED;
    chapterStartup = false;
    SoundManager* sound = SoundManager::getInstance();
    sound->stop(17, -1, 0.0f);
    savedSfxVolume = sound->getSfxVolume();
    sound->setJustSfxVolume(0.0f);
    sound->playPriorityAudio(15, false);
    achievements->recordMissionEnded();
    WantedLevelManager::getInstance()->resetWantedLevel();
    failures = 0;
    Structs::Mission* data = missions[currentMissionId];
    setMissionInMissionMask(data->unknown4, data->unknown28, data->unknown24);
    return true;
}

int Mission::getMissionMask(int chapter, int mission) const
{
    GLF_ASSERT_AT(195, chapter-1 >= 0 && chapter-1 < GLF_ASIZEOF(m_missionMask));
    return (m_missionMask[chapter - 1] >> ((mission - 1) * 5)) & 31;
}

void Mission::setMissionInMissionMask(int chapter, int mission, int step)
{
    GLF_ASSERT_AT(202, chapter-1 >= 0 && chapter-1 < GLF_ASIZEOF(m_missionMask));
    m_missionMask[chapter - 1] |= 1 << ((mission - 1) * 5 + (step - 1));
}

bool Mission::start(int index, int duration, bool resume)
{
    if (index < 0 || index >= missionCount)
        return false;
    SaveGame save;
    save.SampleAndSave(SaveGame::GetDefaultFilename());
    CHudManager* hud = CHudManager::s_hudManager;
    hud->titleMessage->setMessage(-1, 3000, MenuManager::Text11);
    hud->missionMessage->setMessage(-1, 3000, MenuManager::MissionText);
    hud->objectiveMessage->showMessage(-1, 3000, 10);
    currentMissionId = index;
    cause = -1;
    lastObjectiveText = -1;
    hud->hideMinisave();
    if (!resume) {
        state = STATE_FADE;
        hud->deactivateScreen();
        textTimer = duration;
        textDuration = duration;
        if (duration == -1) {
            if (!fadeOutSkipped) {
                textTimer = 500;
                textDuration = 500;
                unknown16 = 1;
            } else {
                fadeOutSkipped = false;
                textTimer = 3000;
                textDuration = 3000;
                state = STATE_INTRO;
            }
        }
        Structs::Mission* data = missions[currentMissionId];
        int mask = getMissionMask(data->unknown4, data->unknown28);
        MenuManager::getInstance()->showChapterIntro(data->unknown4, data->unknown28, data->unknown24,
            data->unknown32, data->unknown36, mask);
        SoundManager* sound = SoundManager::getInstance();
        sound->stop(15, -1, 0.0f);
        savedSfxVolume = sound->getJustSfxVolume();
        sound->setJustSfxVolume(0.0f);
        SoundManager::getInstance()->playPriorityAudio(17, false);
        CHudManager* hudManager = CHudManager::s_hudManager;
        hudManager->lock();
        hudWasVisible = hudManager->isVisible();
        if (hudWasVisible)
            hudManager->hide();
    }
    SideMissionManager::stop(false);
    WantedLevelManager::getInstance()->resetWantedLevel();
    return true;
}

void Mission::load(const char* file)
{
    ResStream stream(file, 1);
    DataStream data(stream, (DataStream::endian)0);
    missionCount = data.ReadInt();
    if (missionCount > 0) {
        missions = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\Mission.cpp", 106, 2)
            Structs::Mission*[missionCount];
        memset(missions, 0, missionCount * sizeof(Structs::Mission*));
        for (int i = 0; i < missionCount; i++) {
            Structs::Mission* mission =
                new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\Mission.cpp", 110, 1)
                    Structs::Mission;
            mission->Read(data);
            missions[i] = mission;
        }
    }
}

// conditions is cleared before m_missionMask: the store order in retail shows it.
Mission::Mission()
    : currentMissionId(-1), textTimer(-1), textDuration(0), unknown16(1),
      currentMessage(-1), lastObjectiveText(-1), state(0), chapterStartup(false),
      missions(0), conditionCount(0), cause(-1), failures(0),
      hudWasVisible(false), fadeOutSkipped(false)
{
    memset(conditions, 0, sizeof(conditions));
    memset(m_missionMask, 0, sizeof(m_missionMask));
}

Mission::~Mission()
{
    clearConditions();
    if (missions) {
        for (int i = 0; i < missionCount; ++i) {
            Structs::Mission* entry = missions[i];
            delete[] entry->unknown12;
            entry->unknown12 = 0;
            delete missions[i];
        }
        delete[] missions;
        missions = 0;
    }
}

Rct<int> getFrameModuleRect(ASprite* sprite, int frameIndex, int moduleIndex, int occurrence)
{
    Rct<int> result(0, 0, 0, 0);
    const SpriteFrame* frame = sprite->GetFrame(frameIndex);
    for (int i = frame->firstModule; i < frame->firstModule + frame->moduleCount; ++i) {
        const SpriteFrameModule* placement = sprite->GetFModule(i);
        if (placement->module == moduleIndex) {
            if (occurrence > 0) {
                --occurrence;
            } else {
                const SpriteModule* module = sprite->GetModule(moduleIndex);
                result = Rct<int>(placement->x, placement->y, module->width + placement->x,
                                  module->height + placement->y);
                break;
            }
        }
    }
    return result;
}
