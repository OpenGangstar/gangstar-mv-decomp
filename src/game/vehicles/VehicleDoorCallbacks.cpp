// Reconstructed from Miami retail assembly.

namespace glitch { namespace scene { class ITimelineController; } }

struct CarSoundCallbacks
{
    CarSoundCallbacks();
    ~CarSoundCallbacks();

    bool (*isSoundPlaying)(int, int);
    void (*playSound)(int, bool, float, float);
    void (*stopSound)(int, int);
    void (*setPitch)(int, int, float);
    void (*setVolume)(int, int, float);
};

class CarSounds
{
public:
    static void RegisterCallbacks(const CarSoundCallbacks& callbacks);
};

class SoundManager
{
public:
    static SoundManager* getInstance();
    static bool isSoundPlayingCallback(int, int);
    static void playSoundCallback(int, bool, float, float);
    static void stopSoundCallback(int, int);
    static void setPitchCallback(int, int, float);
    static void setVolumeCallback(int, int, float);
};

struct TimelineNode
{
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16();
    virtual glitch::scene::ITimelineController* getTimelineController();
};

class Vehicle
{
public:
    static void RegisterCarSoundsCallbacks();
    bool isDoorAnim(const char* name, bool left) const;
    void onDoorClosed();

    char m_pad0[0x28c];
    TimelineNode* m_leftDoorNode;    // 0x28c
    TimelineNode* m_rightDoorNode;   // 0x290
    char m_pad1[0x3f4 - 0x294];
    bool m_doorClosed[2];            // 0x3f4
    bool m_doorOpening[2];           // 0x3f6
    bool m_doorOpen[2];              // 0x3f8
};

static const char s_carCloseDoor[] = "car_close_door";
static const char s_carExitCar[] = "car_exit_car";
static const char s_carOpenDoor[] = "car_open_door";

void Vehicle::RegisterCarSoundsCallbacks()
{
    CarSoundCallbacks callbacks;
    callbacks.isSoundPlaying = SoundManager::getInstance()->isSoundPlayingCallback;
    callbacks.playSound = SoundManager::getInstance()->playSoundCallback;
    callbacks.stopSound = SoundManager::getInstance()->stopSoundCallback;
    callbacks.setPitch = SoundManager::getInstance()->setPitchCallback;
    callbacks.setVolume = SoundManager::getInstance()->setVolumeCallback;
    CarSounds::RegisterCallbacks(callbacks);
}

void doorTransitionCallback(glitch::scene::ITimelineController* controller, void* userData)
{
    Vehicle* vehicle = static_cast<Vehicle*>(userData);
    if (!vehicle->m_leftDoorNode || !vehicle->m_rightDoorNode)
        return;
    glitch::scene::ITimelineController* leftController = vehicle->m_leftDoorNode->getTimelineController();
    glitch::scene::ITimelineController* rightController = vehicle->m_rightDoorNode->getTimelineController();
    bool left = leftController == controller;
    if (vehicle->isDoorAnim(s_carCloseDoor, left) || vehicle->isDoorAnim(s_carExitCar, left))
    {
        if (left)
        {
            vehicle->m_doorClosed[0] = true;
            vehicle->m_doorOpening[0] = false;
            vehicle->m_doorOpen[0] = false;
        }
        else
        {
            vehicle->m_doorClosed[1] = true;
            vehicle->m_doorOpening[1] = false;
            vehicle->m_doorOpen[1] = false;
        }
        vehicle->onDoorClosed();
    }
    else if (vehicle->isDoorAnim(s_carOpenDoor, left))
    {
        if (left)
            vehicle->m_doorClosed[0] = false;
        else
            vehicle->m_doorClosed[1] = false;
    }
}
