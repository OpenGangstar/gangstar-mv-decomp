// DebugConsole.cpp: one source for the retail translation unit DebugConsole.cpp
// (STT_FILE #16947, Debug), verified in per-TU mode (miami_tu_v1). It merges the
// DebugConsole destructors of the former unit CoreTrivialFamily.cpp, the DP_* profile
// members of DebugProfileHelp.cpp and DebugProfileDriving.cpp, and misc-2's unintegrated
// units DebugConsoleActivateProfile.cpp, DebugConsoleDraw.cpp, DebugConsoleDraw2D.cpp,
// DebugConsoleConstructor.cpp, DebugConsoleGetInstance.cpp, DPTargetingDraw.cpp and
// DPMeleeKeyboard.cpp on one class view.
//
// Reconstructed from Miami retail assembly (no WCH counterpart). The console registers its
// five debug profiles and starts with none active; activateProfile toggles a profile by
// index (index 0 is never toggled); draw resets the video driver's transform to identity
// and draw2D sets the sprite transform, then each lets the active profile draw its overlay;
// getInstance lazily creates the singleton. Each profile forwards showHelp to the
// DebugProfile base. DP_Driving remembers the targeted vehicle while active. DP_Targeting
// draws the HUD screen in debug mode while locked. DP_Melee acts on key release: '1'
// spawns a melee NPC from spawn point 2 and keeps it, '2' spawns spawn point 172, '3'
// sends the kept NPC to the player's position.
//
// The profile classes are inline in the header, so retail emits their members and vtables
// WEAK here. DP_Default, DP_Targeting, DP_Bike and DP_Driving declare their unmatched
// onKeyboardInput out of line: it is their key function, so their vtables are not emitted
// here (the constructor reaches them through the GOT) and their other inline members are
// kept with `used` (kept_weak). DP_Melee is complete, so its WEAK vtable is emitted and
// declared as the COMDAT referrer of its members.
//
// The profile vector's _M_insert_overflow is a local GCC clone in retail (0x372751, 116
// bytes); a miami_tu_v1 source may not name it, so the constructor calls a same-size
// local stand-in mapped to it (local_extras, uncredited).
//
// Not reconstructed here yet: onKeyboardEvent, the DP_Default/DP_Targeting/DP_Bike/
// DP_Driving onKeyboardInput bodies, the clone body and the static initializer.

extern "C" void* memset(void* dst, int value, unsigned int size);

namespace glitch {
namespace core {
class matrix4 {
public:
    matrix4()
    {
        memset(M, 0, sizeof(M));
        M[0] = 1.0f;
        M[5] = 1.0f;
        M[10] = 1.0f;
        M[15] = 1.0f;
        definitelyIdentityMatrix = true;
    }

    float M[16];
    bool definitelyIdentityMatrix;
};
}
namespace video {
class IVideoDriver {
public:
    virtual void unknown00();
    virtual void unknown04();
    virtual void unknown08();
    virtual void unknown0c();
    virtual void unknown10();
    virtual void unknown14();
    virtual void unknown18();
    virtual void unknown1c();
    virtual void unknown20();
    virtual void unknown24();
    virtual void unknown28();
    virtual void unknown2c();
    virtual void unknown30();
    virtual void unknown34();
    virtual void unknown38();
    virtual void unknown3c();
    virtual void unknown40();
    virtual void unknown44();
    virtual void unknown48();
    virtual void setTransform(int state, const glitch::core::matrix4& mat);   // +0x4c
};
}
struct SEvent {
    struct SKeyInput {
        wchar_t Char;
        int Key;
        bool PressedDown;
        bool Shift;
        bool Control;
    };
};
namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;
};
}
namespace scene {
class ISceneNode;
}
}
using glitch::video::IVideoDriver;

class ASprite {
public:
    static glitch::core::matrix4 s_global_transform;
};

struct GlitchDevice {
    unsigned char unknown0[16];
    IVideoDriver* driver;       // +0x10
};

class LevelObject;

class CControlManager {
public:
    LevelObject* getTarget() const;
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    GlitchDevice* device;       // +0x179bc
    unsigned char unknown179c0[0x179e4 - 0x179c0];
    CControlManager* controlManager;    // +0x179e4
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
};

class HudScreen {
public:
    void debug(IVideoDriver* driver);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unobserved0[0x90];
    HudScreen* screen;          // +0x90
};

typedef glitch::core::vector3d<float> MeleeVector;

// LevelObject virtual prefix through GetPosition (slots 0-23), from
// src/game/core/FollowCameraUpdate.cpp.
class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual MeleeVector getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual MeleeVector GetPosition() const;
};

class Character : public LevelObject {
public:
    void setDestination(const MeleeVector& position, int radius);
};

class IMapTrackable {
public:
    virtual int getMarkerType() = 0;
};

class Player : public IMapTrackable, public Character {
public:
    static Player* s_player;
};

class SpawnPoint {
public:
    static Character* spawn(int id);
};

class DebugProfile {
public:
    DebugProfile(const char* profileName) : active(false), name(profileName) {}
    virtual void activate();
    virtual void deactivate();
    virtual void showHelp();
    virtual void onKeyboardInput(glitch::SEvent::SKeyInput input);
    virtual void draw(IVideoDriver* driver);    // +0x10
    virtual void draw2D(IVideoDriver* driver);  // +0x14

    bool active;                // +0x04
    const char* name;           // +0x08
};

class DP_Default : public DebugProfile {
public:
    DP_Default() : DebugProfile("Default") {}
    virtual void showHelp() __attribute__((used)) { DebugProfile::showHelp(); }
    virtual void onKeyboardInput(glitch::SEvent::SKeyInput input);
};

class DP_Targeting : public DebugProfile {
public:
    DP_Targeting() : DebugProfile("Targeting"), locked(false)
    {
        unknownC = 0.0f;
        unknown10 = 0.0f;
    }
    virtual void showHelp() __attribute__((used)) { DebugProfile::showHelp(); }
    virtual void onKeyboardInput(glitch::SEvent::SKeyInput input);
    virtual void draw(IVideoDriver* driver) __attribute__((used))
    {
        if (locked)
            CHudManager::s_hudManager->screen->debug(driver);
    }
    virtual void draw2D(IVideoDriver*) __attribute__((used)) {}

    float unknownC;             // +0x0c
    float unknown10;            // +0x10
    bool locked;                // +0x14
};

class DP_Bike : public DebugProfile {
public:
    DP_Bike() : DebugProfile("Bike"), index(-1) {}
    virtual void showHelp() __attribute__((used)) { DebugProfile::showHelp(); }
    virtual void onKeyboardInput(glitch::SEvent::SKeyInput input);

    int index;                  // +0x0c
};

class DP_Driving : public DebugProfile {
public:
    DP_Driving() : DebugProfile("Driving"), vehicle(0) {}
    virtual void activate() __attribute__((used))
    {
        LevelObject* target = Application::GetInstance()->controlManager->getTarget();
        if (target && GameObjectManager::isVehicle(target))
            vehicle = target;
        selection = -1;
        DebugProfile::activate();
    }
    virtual void deactivate() __attribute__((used))
    {
        vehicle = 0;
        DebugProfile::deactivate();
    }
    virtual void showHelp() __attribute__((used)) { DebugProfile::showHelp(); }
    virtual void onKeyboardInput(glitch::SEvent::SKeyInput input);

    LevelObject* vehicle;       // +0x0c
    int selection;              // +0x10
    int unknown14[2];
};

class DP_Melee : public DebugProfile {
public:
    DP_Melee() : DebugProfile("Melee"), npc(0) {}
    virtual void showHelp() { DebugProfile::showHelp(); }
    virtual void onKeyboardInput(glitch::SEvent::SKeyInput input)
    {
        DebugProfile::onKeyboardInput(input);
        bool released = !input.PressedDown;
        switch (input.Key) {
        case '1':
            if (released)
                npc = SpawnPoint::spawn(2);
            break;
        case '3':
            if (npc && released)
                npc->setDestination(Player::s_player->GetPosition(), 100);
            break;
        case '2':
            if (released)
                SpawnPoint::spawn(172);
            break;
        }
    }

    Character* npc;             // +0x0c
};

// Stand-in for the retail local clone of the profile vector's _M_insert_overflow
// (0x372751, 116 bytes): same call shape, its bytes are not compared.
static void __attribute__((noinline)) insertProfileOverflow(DebugProfile** position, DebugProfile* const& value);

struct ProfileList {
    DebugProfile** begin;
    DebugProfile** end;
    DebugProfile** capacity;

    unsigned int size() const { return end - begin; }
    DebugProfile* operator[](unsigned int index) const { return begin[index]; }

    void push_back(DebugProfile* const& value)
    {
        if (end != capacity) {
            *end = value;
            ++end;
        } else {
            insertProfileOverflow(end, value);
        }
    }
};

class DebugConsole {
public:
    DebugConsole();
    ~DebugConsole();
    static DebugConsole* getInstance();
    void activateProfile(int index);
    void draw2D();
    void draw();

    static DebugConsole* s_instance;
    static ProfileList s_profiles;
    static int s_currentActiveProfile;
};

// ---------------------------------------------------------------------------
// Bodies, retail address order.

DebugConsole::~DebugConsole()
{
}

void DebugConsole::activateProfile(int index)
{
    if (index > 0 && (unsigned int)index < s_profiles.size()) {
        DebugProfile* profile = s_profiles[index];
        if (profile->active) {
            profile->deactivate();
            s_currentActiveProfile = 0;
        } else {
            profile->activate();
            s_currentActiveProfile = index;
        }
    }
}

void DebugConsole::draw2D()
{
    IVideoDriver* driver = Application::GetInstance()->device->driver;
    driver->setTransform(1, ASprite::s_global_transform);
    int current = s_currentActiveProfile;
    if (current > 0 && (unsigned int)current < s_profiles.size())
        s_profiles[current]->draw2D(driver);
}

void DebugConsole::draw()
{
    IVideoDriver* driver = Application::GetInstance()->device->driver;
    driver->setTransform(1, glitch::core::matrix4());
    int current = s_currentActiveProfile;
    if (current > 0 && (unsigned int)current < s_profiles.size())
        s_profiles[current]->draw(driver);
}

static void insertProfileOverflow(DebugProfile** position, DebugProfile* const& value)
{
    ProfileList& list = DebugConsole::s_profiles;
    unsigned int size = list.end - list.begin;
    for (DebugProfile** it = list.end; it != position; --it)
        *it = it[-1];
    *position = value;
    list.end = list.begin + size + 1;
    list.capacity = list.end;
}

DebugConsole::DebugConsole()
{
    DebugProfile* profile;
    profile = new DP_Default;
    s_profiles.push_back(profile);
    DebugProfile* targeting = new DP_Targeting;
    s_profiles.push_back(targeting);
    DebugProfile* bike = new DP_Bike;
    s_profiles.push_back(bike);
    DebugProfile* driving = new DP_Driving;
    s_profiles.push_back(driving);
    DebugProfile* melee = new DP_Melee;
    s_profiles.push_back(melee);
    s_currentActiveProfile = 0;
}

DebugConsole* DebugConsole::getInstance()
{
    if (!s_instance)
        s_instance = new DebugConsole();
    return s_instance;
}
