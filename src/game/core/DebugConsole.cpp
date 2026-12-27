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
// draws the HUD screen in debug mode while locked; its keys aim the player and spawn test
// objects. DP_Driving's keys drive, repair and tune the remembered vehicle. DP_Melee acts on key release: '1'
// spawns a melee NPC from spawn point 2 and keeps it, '2' spawns spawn point 172, '3'
// sends the kept NPC to the player's position.
//
// The profile classes are inline in the header, so retail emits their members and vtables
// WEAK here and the vtables are declared as the COMDAT referrers of their members. The order
// of the switch cases follows from the retail block merging and register rotation.
//
// The profile vector's _M_insert_overflow is a local GCC clone in retail (0x372751, 116
// bytes); a miami_tu_v1 source may not name it, so the constructor calls a same-size
// local stand-in mapped to it (local_extras, uncredited).
//
// Not reconstructed here yet: the clone body.

// Unnamed vtable slots that keep later ones at their retail offsets.
#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

extern "C" void* memset(void* dst, int value, unsigned int size);

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
}
void* GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint);

namespace glitch {
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {
public:
    SAllocator() {}
    SAllocator(const SAllocator&) {}
    ~SAllocator() {}
    unsigned int max_size() const { return 0xffffffffu / sizeof(T); }
    T* allocate(unsigned int count, const void* = 0)
    {
        return static_cast<T*>(GlitchAlloc(count * sizeof(T), Hint));
    }
};
}
}

namespace std {
void __stl_throw_length_error(const char* message) __attribute__((noreturn));
}

namespace stlp_priv {
// STLport's allocator proxy: an allocator with the pointer stored behind it.
template <class Value, class T, class Allocator> class _STLP_alloc_proxy : public Allocator {
public:
    _STLP_alloc_proxy(const Allocator& allocator, Value value) : Allocator(allocator), _M_data(value) {}
    T* allocate(unsigned int count, unsigned int& allocated)
    {
        allocated = count;
        return Allocator::allocate(count);
    }

    Value _M_data;
};

// STLport's string storage with its 16-byte short buffer.
template <class C, class Allocator> class _String_base {
protected:
    enum { _DEFAULT_SIZE = 16 };

    _String_base(const Allocator& allocator, unsigned int count)
        : _M_finish(_M_buffers._M_static_buf),
          _M_end_of_storage(allocator, _M_buffers._M_static_buf + _DEFAULT_SIZE)
    {
        _M_allocate_block(count);
    }
    unsigned int max_size() const { return _M_end_of_storage.max_size() - 1; }
    void _M_allocate_block(unsigned int count);
    void _M_throw_length_error() const { std::__stl_throw_length_error("basic_string"); }

    union {
        C* _M_dynamic_buf;
        C _M_static_buf[_DEFAULT_SIZE];
    } _M_buffers;
    C* _M_finish;                                                 // +0x10
    _STLP_alloc_proxy<C*, C, Allocator> _M_end_of_storage;        // +0x14
};

template <class C, class Allocator>
void _String_base<C, Allocator>::_M_allocate_block(unsigned int count)
{
    if (count <= max_size() + 1 && count > 0) {
        if (count > _DEFAULT_SIZE) {
            _M_buffers._M_dynamic_buf = _M_end_of_storage.allocate(count, count);
            _M_finish = _M_buffers._M_dynamic_buf;
            _M_end_of_storage._M_data = _M_finish + count;
        }
    } else {
        _M_throw_length_error();
    }
}
}

namespace std {
template <class T> class char_traits;

// STLport's string, as far as this file uses it.
template <class C, class Traits, class Allocator>
class basic_string : protected stlp_priv::_String_base<C, Allocator> {
    typedef stlp_priv::_String_base<C, Allocator> Base;

public:
    basic_string() : Base(Allocator(), Base::_DEFAULT_SIZE) { *this->_M_finish = 0; }
    ~basic_string();

    // The first word is the heap pointer unless the text fits in the buffer that overlays it.
    const C* c_str() const
    {
        return this->_M_end_of_storage._M_data == this->_M_buffers._M_static_buf + Base::_DEFAULT_SIZE
            ? this->_M_buffers._M_static_buf : this->_M_buffers._M_dynamic_buf;
    }
};
}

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
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d operator+(const vector3d& other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }

    T X, Y, Z;
};

template <class T> class triangle3d {
public:
    triangle3d(const vector3d<T>& a, const vector3d<T>& b, const vector3d<T>& c)
        : pointA(a), pointB(b), pointC(c)
    {
    }

    vector3d<T> pointA, pointB, pointC;
};
class quaternion;

template <class T> inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template <class T> inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
template <class T> inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}
}
class IReferenceCounted {
public:
    virtual void unknown00();
    virtual ~IReferenceCounted();

    void grab() const { ++referenceCount; }
    void drop() const;

    mutable int referenceCount;             // +0x04
};
inline void intrusive_ptr_add_ref(const IReferenceCounted* object) { object->grab(); }
inline void intrusive_ptr_release(const IReferenceCounted* object) { object->drop(); }
namespace video {
class CVertexStreams {
public:
    mutable int referenceCount;             // +0x00
};
inline void intrusive_ptr_add_ref(const CVertexStreams* streams) { ++streams->referenceCount; }
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(T* object) : px(object)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template <class U> intrusive_ptr(const intrusive_ptr<U>& other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T* get() const { return px; }
    T* operator->() const { return px; }

private:
    T* px;
};
// Matched in another unit; its deleter is not needed here.
template <> intrusive_ptr<const glitch::video::CVertexStreams>::~intrusive_ptr();
}

namespace glitch {
namespace scene {
class IMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<const video::CVertexStreams> getVertexStreams() const { return streams; }

    boost::intrusive_ptr<const video::CVertexStreams> streams;  // +0x08
};
class IMesh : public IReferenceCounted {
public:
    VSLOT(3)
    virtual int getMeshBufferCount() const;                                     // +0x10
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(unsigned int index) const;  // +0x14
};
class ISceneNode {
public:
    VSLOT(0) VSLOT(1) VSLOT(2) VSLOT(3) VSLOT(4) VSLOT(5) VSLOT(6) VSLOT(7) VSLOT(8) VSLOT(9)
    VSLOT(10) VSLOT(11) VSLOT(12) VSLOT(13) VSLOT(14) VSLOT(15) VSLOT(16) VSLOT(17)
    virtual void setVisible(bool visible);  // +0x48
    VSLOT(19) VSLOT(20)
    virtual int getMaterialCount();         // +0x54
    VSLOT(22) VSLOT(23) VSLOT(24) VSLOT(25) VSLOT(26) VSLOT(27) VSLOT(28) VSLOT(29) VSLOT(30)
    VSLOT(31) VSLOT(32) VSLOT(33) VSLOT(34) VSLOT(35) VSLOT(36) VSLOT(37) VSLOT(38) VSLOT(39)
    VSLOT(40) VSLOT(41) VSLOT(42) VSLOT(43) VSLOT(44) VSLOT(45) VSLOT(46) VSLOT(47) VSLOT(48)
    VSLOT(49) VSLOT(50) VSLOT(51) VSLOT(52) VSLOT(53) VSLOT(54) VSLOT(55) VSLOT(56) VSLOT(57)
    VSLOT(58) VSLOT(59) VSLOT(60) VSLOT(61)
    virtual boost::intrusive_ptr<IMesh> getMesh() const;    // +0xf8

    bool isVisible() const { return flags & 1; }

    unsigned char unknown4[284 - 4];
    unsigned int flags;                     // +0x11c
};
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
    void setTarget(LevelObject* target);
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

    bool isVisible() const;
    void show();
    void hide();
    bool isCoverButtonActive() const;
    bool isVehicleButtonActive() const;

    unsigned char unobserved0[0x90];
    HudScreen* screen;          // +0x90
};

typedef glitch::core::vector3d<float> MeleeVector;

class PhysicAttributes {
public:
    void Init(unsigned short material, unsigned short triangle, const MeleeVector& position);
};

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
    virtual MeleeVector GetPosition() const;    // +0x5c
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual MeleeVector GetRight() const;
    virtual MeleeVector GetFront() const;       // +0x68
    virtual void SetPosition(const MeleeVector& position);
    virtual void SetRotation(const MeleeVector& rotation);
    virtual void SetRotation(const glitch::core::quaternion& rotation);     // +0x74
    VSLOT10(3) VSLOT(40) VSLOT(41)
    virtual void enable();                      // +0xa8
    virtual void disable();                     // +0xac

    bool isEnabled() const;

    static signed char s_type[];

    unsigned short flags;                       // +0x04
    unsigned char unknown6[16 - 6];
    glitch::scene::ISceneNode* node;            // +0x10
    int unknown14;
    PhysicAttributes* physics;                  // +0x18
    unsigned char unknown1c[0x24 - 0x1c];
    unsigned char objectType;                   // +0x24, index into s_type
};

class Character : public LevelObject {
public:
    VSLOT(44) VSLOT(45) VSLOT(46) VSLOT(47) VSLOT(48) VSLOT(49) VSLOT10(5)
    VSLOT10(6) VSLOT10(7) VSLOT10(8) VSLOT(90) VSLOT(91) VSLOT(92) VSLOT(93) VSLOT(94) VSLOT(95)
    VSLOT(96) VSLOT(97)
    virtual void playAnimation(int animation, float speed, int unknown0, int unknown1, int unknown2,
                               int unknown3);   // +0x188

    void setDestination(const MeleeVector& position, int radius);
    void aim(float x, float y);
    void rotate(float x, float y);
    void drawWeapon();
    void lean(int animation, float horizontal, float vertical);
    void elevate(float height);
    bool isInAVehicle() const;
    bool isLocked() const;
    void meleeAttack();
    void useWeapon(bool force);
};

class IMapTrackable {
public:
    virtual int getMarkerType() = 0;
};

class CCarMorphingMesh {
public:
    void setFrontWeight(float weight);
    void setBackWeight(float weight);
};

class Vehicle : public LevelObject {
public:
    void repair(bool notify);
    glitch::scene::ISceneNode* getMesh();

    void updateVisibleFlag()
    {
        if (getMesh()->isVisible())
            flags |= 2;
        else
            flags &= ~2;
    }

    unsigned char unknown28[0x344 - 0x28];
    glitch::scene::ISceneNode* body;            // +0x344
    unsigned char unknown348[0x38c - 0x348];
    CCarMorphingMesh* morphingMesh;             // +0x38c
    unsigned char unknown390[0x39c - 0x390];
    int unknown39c;                             // +0x39c
    unsigned char unknown3a0[0x3b0 - 0x3a0];
    int tuning[5];                              // +0x3b0
    unsigned char unknown3c4[0x3dc - 0x3c4];
    float throttle;                             // +0x3dc
    float steering;                             // +0x3e0
    float steeringTime;                         // +0x3e4
    unsigned char unknown3e8[0x450 - 0x3e8];
    bool unknown450;                            // +0x450
};

struct Camera {
    unsigned char unknown0[44];
    float distance;                             // +0x2c
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void zoom(float distance);
    void enterMode(int mode, LevelObject* target, float time, int unknown);
    LevelObject* getTarget() const;
    void setTarget(LevelObject* target);

    unsigned char unknown0[16];
    Camera* camera;                             // +0x10
};

class WeaponInfos;

class WeaponManager {
public:
    static WeaponManager* s_weaponManager;

    void unlockAllWeapons(WeaponInfos& infos);
    void unlimitedAmmo(WeaponInfos& infos, bool unlimited);
};

class Weapon {
public:
    bool isMelee() const;
};

class ScriptManager {
public:
    static LevelObject* findObject(const char* name);
};

class Player : public IMapTrackable, public Character {
public:
    VSLOT(1) VSLOT(2) VSLOT(3) VSLOT(4)
    virtual bool isInSnipingHUD();              // +0x14
    VSLOT(6) VSLOT(7) VSLOT(8) VSLOT(9)
    virtual void move(float angle, float speed);    // +0x28
    VSLOT(11) VSLOT(12) VSLOT(13) VSLOT(14) VSLOT(15) VSLOT(16)
    virtual Vehicle* getVehicle() const;        // +0x44
    virtual Weapon* getWeapon() const;          // +0x48
    VSLOT(19) VSLOT10(2) VSLOT(30)
    virtual void toggleInCover();               // +0x7c
    VSLOT(32) VSLOT(33) VSLOT(34) VSLOT(35)
    virtual WeaponInfos& getWeaponInfos() const;    // +0x90

    void toggleCoverControl();
    void richAsCroesus(bool rich);
    void addCash(int amount, int unknown);
    void initDriving(bool unknown);

    Vehicle* getNearVehicle() const { return unknown704 ? unknown704 : unknown710; }

    static Player* s_player;

    unsigned char unknown2c[0x3b0 - 0x2c];
    float unknown3b0;                           // +0x3b0
    unsigned char unknown3b4[0x44c - 0x3b4];
    float unknown44c;                           // +0x44c
    unsigned char unknown450[0x498 - 0x450];
    bool unknown498;                            // +0x498
    unsigned char unknown499[0x650 - 0x499];
    LevelObject* unknown650;                    // +0x650
    unsigned char unknown654[0x66a - 0x654];
    bool unknown66a;                            // +0x66a
    unsigned char unknown66b[0x704 - 0x66b];
    Vehicle* unknown704;                        // +0x704
    unsigned char unknown708[0x710 - 0x708];
    Vehicle* unknown710;                        // +0x710
    unsigned char unknown714[0x716 - 0x714];
    bool unknown716;                            // +0x716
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

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

typedef std::basic_string<char, std::char_traits<char>,
                          glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > DebugString;

extern DebugString gDebugActorWithName;
extern int gDebugMetatype;
static bool screenshotMode;

class DP_Default : public DebugProfile {
public:
    DP_Default() : DebugProfile("Default") {}
    virtual void showHelp() { DebugProfile::showHelp(); }
    virtual void onKeyboardInput(glitch::SEvent::SKeyInput input)
    {
        // Tuning values that no code of this function reads any more, except through the initial values below.
        static const float NOTRANS = 0.0f;
        static const float TRANS = 250.0f;
        static const float RUN = 1.0f;
        static const float WALK = 0.5f;
        static float zoom = 50.0f;
        static float trans = TRANS;
        static float moveSpeed = RUN;
        static bool isMovingLeftward;
        static bool isMovingRightard;
        static bool isMovingBackward;
        static bool isMovingForeward;
        static int isMoving;

        DebugProfile::onKeyboardInput(input);
        Player* player = Player::s_player;
        if (!player)
            return;
        bool released = !input.PressedDown;
        switch (input.Key) {
        // Inferred: retail has no code for an empty case. GCC gives retail's block order only if a case below '0'
        // equals the default. Its key value is not known.
        case 0:
            break;
        case 'J':
            // The repeated test of player is inferred; it changes the block order and leaves no code.
            if (player) {
                // The triangle and the counts are computed and dropped.
                glitch::core::triangle3d<float> triangle(player->GetPosition(), player->GetPosition(),
                                                         player->GetPosition());
                if (player->getNearVehicle() && player->getNearVehicle()->body) {
                    glitch::scene::ISceneNode* body = player->getNearVehicle()->body;
                    body->getMaterialCount();
                    body->getMesh()->getMeshBufferCount();
                    boost::intrusive_ptr<const glitch::scene::IMeshBuffer> buffer = body->getMesh()->getMeshBuffer(0);
                    buffer->getVertexStreams();
                }
            }
            break;
        case 'W':
            if (player->getVehicle())
                break;
            if (released) {
                isMovingForeward = false;
                if (!isMovingBackward && !isMovingRightard && !isMovingLeftward)
                    Player::s_player->move(0.0f, 0.0f);
            } else {
                float angle = 0.0f;
                if (isMovingRightard)
                    angle -= 45.0f;
                else if (isMovingLeftward)
                    angle += 45.0f;
                Player::s_player->move(angle, moveSpeed);
                isMovingForeward = true;
            }
            break;
        case 'A':
            if (player->getVehicle())
                break;
            if (released) {
                isMovingLeftward = false;
                // Inferred: the test of isMovingLeftward is redundant and folded. Retail's branch after the
                // isMovingRightard test shows that another test followed it.
                if (!isMovingForeward && !isMovingBackward && !isMovingRightard && !isMovingLeftward)
                    Player::s_player->move(0.0f, 0.0f);
            } else {
                float angle = 1.57079637f;
                if (isMovingForeward)
                    angle -= 45.0f;
                else if (isMovingBackward)
                    angle += 45.0f;
                Player::s_player->move(angle, moveSpeed);
                isMovingLeftward = true;
            }
            break;
        case 'D':
            if (player->getVehicle())
                break;
            if (released) {
                isMovingRightard = false;
                if (!isMovingForeward && !isMovingBackward && !isMovingLeftward)
                    Player::s_player->move(0.0f, 0.0f);
            } else {
                float angle = -1.57079637f;
                if (isMovingForeward)
                    angle += 45.0f;
                else if (isMovingBackward)
                    angle -= 45.0f;
                Player::s_player->move(angle, moveSpeed);
                isMovingRightard = true;
            }
            break;
        case 'S':
            if (player->getVehicle())
                break;
            if (released) {
                isMovingBackward = false;
                if (!isMovingForeward && !isMovingRightard && !isMovingLeftward)
                    Player::s_player->move(0.0f, 0.0f);
            } else {
                float angle = 3.14159274f;
                if (isMovingRightard)
                    angle += 45.0f;
                else if (isMovingLeftward)
                    angle -= 45.0f;
                Player::s_player->move(angle, moveSpeed);
                isMovingBackward = true;
            }
            break;
        case 'E':
            if (released && !player->isInAVehicle())
                Player::s_player->unknown66a = true;
            break;
        case 'F':
            if (player->getWeapon()->isMelee() && released)
                Player::s_player->meleeAttack();
            else
                Player::s_player->useWeapon(false);
            break;
        case 'Q':
            if (released && !player->isInAVehicle() && CHudManager::s_hudManager->isVehicleButtonActive())
                Player::s_player->initDriving(true);
            break;
        case 'R':
            if (released && !player->isInAVehicle() && CHudManager::s_hudManager->isCoverButtonActive())
                Player::s_player->toggleInCover();
            break;
        case '3':
            if (released)
                CameraManager::getInstance()->enterMode(5, Player::s_player, 0.0f, 0);
            break;
        case '4':
            if (released)
                CameraManager::getInstance()->enterMode(0, Player::s_player, 0.0f, 0);
            break;
        case '5':
            if (released) {
                LevelObject* object = ScriptManager::findObject(gDebugActorWithName.c_str());
                if (object) {
                    if (object->isEnabled())
                        object->disable();
                    object->enable();
                    object->SetRotation(Player::s_player->GetRotation());
                    object->SetPosition(Player::s_player->GetPosition() + Player::s_player->GetFront() * 100.0f);
                    object->physics->Init(Player::s_player->GetMatID(), Player::s_player->GetTriID(),
                                          object->GetPosition());
                }
            }
            break;
        case '6':
            if (released && !player->isLocked())
                Player::s_player->unknown66a = true;
            break;
        case '0':
            if (released) {
                CHudManager* hud = CHudManager::s_hudManager;
                if (!hud->isVisible()) {
                    screenshotMode = false;
                    hud->show();
                } else {
                    screenshotMode = true;
                    hud->hide();
                }
            }
            break;
        case 'B':
            if (released)
                player->toggleCoverControl();
            break;
        case 'G':
            if (released) {
                player->unknown716 = true;
                WeaponManager* weapons = WeaponManager::s_weaponManager;
                weapons->unlockAllWeapons(Player::s_player->getWeaponInfos());
                weapons->unlimitedAmmo(Player::s_player->getWeaponInfos(), true);
                Player::s_player->richAsCroesus(true);
            }
            break;
        case 'L':
            if (released && gDebugMetatype > 0)
                SpawnPoint::spawn(gDebugMetatype);
            break;
        case 'M':
            if (released)
                player->addCash(5000, 3000);
            break;
        case 'P':
            if (released) {
                if (Application::GetInstance()->controlManager->getTarget() == Player::s_player) {
                    LevelObject* target = Player::s_player->unknown650;
                    if (target && LevelObject::s_type[target->objectType] == 8)
                        Application::GetInstance()->controlManager->setTarget(target);
                } else {
                    Application::GetInstance()->controlManager->setTarget(Player::s_player);
                }
            }
            break;
        case 'O':
            if (released) {
                if (CameraManager::getInstance()->getTarget() == Player::s_player) {
                    if (Player::s_player->unknown650)
                        CameraManager::getInstance()->setTarget(Player::s_player->unknown650);
                } else {
                    CameraManager::getInstance()->setTarget(Player::s_player);
                }
            }
            break;
        case 'T':
            if (released)
                SpawnPoint::spawn(242);
            break;
        case '`':
            if (released)
                player->unknown498 = !player->unknown498;
            break;
        case 'U':
            if (released)
                SpawnPoint::spawn(74);
            break;
        case 'Y':
            if (released)
                SpawnPoint::spawn(5);
            break;
        case 'X':
            player->elevate(10.0f);
            break;
        case 'C':
            player->elevate(-10.0f);
            break;
        case 'm':
            if (player->isInSnipingHUD()) {
                zoom += 1.0f;
                if (zoom > 50.0f)
                    zoom = 50.0f;
                CameraManager::getInstance()->zoom(zoom);
            } else {
                Player::s_player->unknown3b0 -= 0.01f;
            }
            break;
        case 'k':
            if (player->isInSnipingHUD()) {
                zoom -= 1.0f;
                if (zoom < 6.0f)
                    zoom = 6.0f;
                CameraManager::getInstance()->zoom(zoom);
            } else {
                Player::s_player->unknown3b0 += 0.01f;
            }
            break;
        case 'o':
            if (player->isInSnipingHUD()) {
                zoom = 50.0f;
                CameraManager::getInstance()->zoom(zoom);
            } else {
                Player::s_player->unknown3b0 = 1.0f;
            }
            break;
        case 'j':
            if (player->isInSnipingHUD()) {
                zoom = 6.0f;
                CameraManager::getInstance()->zoom(zoom);
            } else {
                Player::s_player->unknown3b0 = 15.0f;
            }
            break;
        }
    }
};

class DP_Targeting : public DebugProfile {
public:
    DP_Targeting() : DebugProfile("Targeting"), locked(false)
    {
        unknownC = 0.0f;
        unknown10 = 0.0f;
    }
    virtual void showHelp() { DebugProfile::showHelp(); }
    virtual void onKeyboardInput(glitch::SEvent::SKeyInput input)
    {
        DebugProfile::onKeyboardInput(input);
        bool released = !input.PressedDown;
        switch (input.Key) {
        case 'd':
            unknownC -= 0.01f;
            if (unknownC < -1.0f)
                unknownC = -1.0f;
            Player::s_player->aim(unknownC, unknown10);
            break;
        case 'f':
            unknownC += 0.01f;
            if (unknownC > 1.0f)
                unknownC = 1.0f;
            Player::s_player->aim(unknownC, unknown10);
            break;
        case 'b':
            unknown10 -= 0.01f;
            if (unknown10 < -1.0f)
                unknown10 = -1.0f;
            Player::s_player->aim(unknownC, unknown10);
            break;
        case 'h':
            unknown10 += 0.01f;
            if (unknown10 > 1.0f)
                unknown10 = 1.0f;
            Player::s_player->aim(unknownC, unknown10);
            break;
        case 'e':
            if (released) {
                Player::s_player->drawWeapon();
                unknownC = 0.0f;
                unknown10 = 0.0f;
                Player::s_player->aim(unknownC, unknown10);
            }
            break;
        case 'T':
            if (released)
                locked = !locked;
            break;
        case '%':
            if (released)
                SpawnPoint::spawn(191)->setProperty(70, 1);
            break;
        case 'V':
            if (released)
                SpawnPoint::spawn(92)->setProperty(70, 1);
            break;
        case '&':
            if (released)
                SpawnPoint::spawn(60)->setProperty(70, 1);
            break;
        case '\'':
            if (released)
                SpawnPoint::spawn(59)->setProperty(70, 1);
            break;
        case '(':
            if (released)
                SpawnPoint::spawn(61)->setProperty(70, 1);
            break;
        case '1':
            if (released)
                SpawnPoint::spawn(140);
            break;
        case '2':
            if (released) {
                Player::s_player->rotate(1.0f, 1.0f);
                Player::s_player->playAnimation(123, 1.0f, 0, 6, 125, 0);
            }
            break;
        case '3':
            if (released) {
                Player::s_player->rotate(1.0f, 1.0f);
                Player::s_player->playAnimation(3, 1.0f, 0, 6, 125, 0);
            }
            break;
        }
    }
    virtual void draw(IVideoDriver* driver)
    {
        if (locked)
            CHudManager::s_hudManager->screen->debug(driver);
    }
    virtual void draw2D(IVideoDriver*) {}

    float unknownC;             // +0x0c
    float unknown10;            // +0x10
    bool locked;                // +0x14
};

class DP_Bike : public DebugProfile {
public:
    DP_Bike() : DebugProfile("Bike"), index(-1) {}
    virtual void showHelp() { DebugProfile::showHelp(); }
    virtual void onKeyboardInput(glitch::SEvent::SKeyInput input)
    {
        static float v;
        static float h;

        DebugProfile::onKeyboardInput(input);
        bool released = !input.PressedDown;
        switch (input.Key) {
        case 'h':
            v += 0.05f;
            if (v > 1.0f)
                v = 1.0f;
            Player::s_player->unknown44c = v;
            break;
        // Cases '3' and '4' do the same, and GCC merges them. They are two cases because the merged block is
        // about twice as frequent as the others in retail's block order.
        case '3':
            if (released)
                SpawnPoint::spawn(75);
            break;
        case '4':
            if (released)
                SpawnPoint::spawn(75);
            break;
        // Inferred: retail has no code for an empty case. GCC gives retail's block order only if a case here
        // equals the default. Its key value is a guess.
        case '5':
            break;
        case 'B':
            if (input.PressedDown)
                Player::s_player->getVehicle()->unknown450 = !Player::s_player->getVehicle()->unknown450;
            break;
        case 'b':
            v -= 0.05f;
            if (v < -1.0f)
                v = -1.0f;
            Player::s_player->unknown44c = v;
            break;
        case '1':
            if (released)
                SpawnPoint::spawn(66);
            break;
        case '2':
            if (released)
                SpawnPoint::spawn(137);
            break;
        case 'e':
            Player::s_player->playAnimation(156, 1.0f, 0, 6, 125, 0);
            v = 0;
            h = 0;
            Player::s_player->lean(156, v, h);
            break;
        }
    }

    int index;                  // +0x0c
};

class DP_Driving : public DebugProfile {
public:
    DP_Driving() : DebugProfile("Driving"), vehicle(0) {}
    virtual void activate()
    {
        LevelObject* target = Application::GetInstance()->controlManager->getTarget();
        if (target && GameObjectManager::isVehicle(target))
            vehicle = static_cast<Vehicle*>(target);
        selection = -1;
        DebugProfile::activate();
    }
    virtual void deactivate()
    {
        vehicle = 0;
        DebugProfile::deactivate();
    }
    virtual void showHelp() { DebugProfile::showHelp(); }

    virtual void onKeyboardInput(glitch::SEvent::SKeyInput input)
    {
        DebugProfile::onKeyboardInput(input);
        if (!vehicle)
            return;
        int distance;
        switch (input.Key) {
        case '&':
        case 'W':
            if (input.PressedDown)
                vehicle->throttle = 1.0f;
            else
                vehicle->throttle = 0.0f;
            break;
        case '%':
        case 'A':
            if (input.PressedDown) {
                vehicle->steeringTime = 0.0f;
                vehicle->steering = -1.0f;
            } else {
                vehicle->steering = 0.0f;
            }
            break;
        case '(':
        case 'S':
            if (input.PressedDown)
                vehicle->throttle = -1.0f;
            else
                vehicle->throttle = 0.0f;
            break;
        case '\'':
        case 'D':
            if (input.PressedDown) {
                vehicle->steeringTime = 0.0f;
                vehicle->steering = 1.0f;
            } else {
                vehicle->steering = 0.0f;
            }
            break;
        case 'E':
            Player::s_player->getVehicle()->unknown39c = 0;
            break;
        case '1':
            vehicle->repair(false);
            break;
        case '2':
            frontWeight -= 0.05f;
            if (frontWeight < 0.0f)
                frontWeight = 0.0f;
            vehicle->morphingMesh->setFrontWeight(frontWeight);
            break;
        case '3':
            frontWeight += 0.05f;
            if (frontWeight > 1.0f)
                frontWeight = 1.0f;
            vehicle->morphingMesh->setFrontWeight(frontWeight);
            break;
        case '4':
            backWeight -= 0.05f;
            if (backWeight < 0.0f)
                backWeight = 0.0f;
            vehicle->morphingMesh->setBackWeight(backWeight);
            break;
        case '5':
            backWeight += 0.05f;
            if (backWeight > 1.0f)
                backWeight = 1.0f;
            vehicle->morphingMesh->setBackWeight(backWeight);
            break;
        case 'I':
            vehicle->getMesh()->setVisible((vehicle->getMesh()->flags & 1) == 0);
            vehicle->updateVisibleFlag();
            Player::s_player->node->setVisible(true);
            break;
        case 'b':
            Player::s_player->unknown44c -= 0.1f;
            Player::s_player->unknown44c = glitch::core::clamp(Player::s_player->unknown44c, -1.0f, 1.0f);
            break;
        case 'h':
            Player::s_player->unknown44c += 0.1f;
            Player::s_player->unknown44c = glitch::core::clamp(Player::s_player->unknown44c, -1.0f, 1.0f);
            break;
        case 'e':
            Player::s_player->unknown44c = 0.0f;
            break;
        case 'j':
            if (++selection > 4)
                selection = 0;
            if (selection == 0)
                CameraManager::getInstance()->camera->distance = vehicle->tuning[0];
            else if (selection == 1)
                CameraManager::getInstance()->camera->distance = vehicle->tuning[1];
            break;
        case 'o':
            if (--selection < 0)
                selection = 4;
            if (selection == 0)
                CameraManager::getInstance()->camera->distance = vehicle->tuning[0];
            else if (selection == 1)
                CameraManager::getInstance()->camera->distance = vehicle->tuning[1];
            break;
        case 'm':
            switch (selection) {
            case 0:
                distance = --vehicle->tuning[0];
                CameraManager::getInstance()->camera->distance = distance;
                break;
            case 1:
                distance = --vehicle->tuning[1];
                CameraManager::getInstance()->camera->distance = distance;
                break;
            case 2:
                --vehicle->tuning[2];
                break;
            case 3:
                --vehicle->tuning[3];
                break;
            case 4:
                --vehicle->tuning[4];
                break;
            }
            break;
        case 'k':
            switch (selection) {
            case 0:
                distance = ++vehicle->tuning[0];
                CameraManager::getInstance()->camera->distance = distance;
                break;
            case 1:
                distance = ++vehicle->tuning[1];
                CameraManager::getInstance()->camera->distance = distance;
                break;
            case 2:
                ++vehicle->tuning[2];
                break;
            case 3:
                ++vehicle->tuning[3];
                break;
            case 4:
                ++vehicle->tuning[4];
                break;
            }
            break;
        }
    }

    Vehicle* vehicle;           // +0x0c
    int selection;              // +0x10
    float frontWeight;          // +0x14
    float backWeight;           // +0x18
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

template <class T> class GameAllocator;

namespace std {
template <class T, class Allocator> struct vector {
    vector() : begin(0), end(0), capacity(0) {}
    // Library code; the static initializer takes its address.
    ~vector();

    T* begin;
    T* end;
    T* capacity;

    unsigned int size() const { return end - begin; }
    T operator[](unsigned int index) const { return begin[index]; }

    void push_back(const T& value)
    {
        if (end != capacity) {
            *end = value;
            ++end;
        } else {
            insertProfileOverflow(end, value);
        }
    }
};
}

typedef std::vector<DebugProfile*, GameAllocator<DebugProfile*> > ProfileList;

class DebugConsole {
public:
    DebugConsole();
    ~DebugConsole();
    static DebugConsole* getInstance();
    void activateProfile(int index);
    void onKeyboardEvent(glitch::SEvent::SKeyInput input);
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

// Tab shows the active profile's help, F2 to F12 toggle a profile, and any other key goes to
// the active profile and to the default one. Both help arms index with the active value.
void DebugConsole::onKeyboardEvent(glitch::SEvent::SKeyInput input)
{
    bool released = !input.PressedDown;
    switch (input.Key) {
    case '\t':
        if (released) {
            int current = s_currentActiveProfile;
            if (current > 0 && (unsigned int)current < s_profiles.size())
                s_profiles[current]->showHelp();
            else
                s_profiles[current]->showHelp();
        }
        break;
    case 0x71: case 0x72: case 0x73: case 0x74: case 0x75: case 0x76:   // F2 to F12
    case 0x77: case 0x78: case 0x79: case 0x7a: case 0x7b:
        if (released)
            activateProfile(input.Key - 0x70);
        break;
    default: {
        int current = s_currentActiveProfile;
        if (current > 0 && (unsigned int)current < s_profiles.size())
            s_profiles[current]->onKeyboardInput(input);
        s_profiles[0]->onKeyboardInput(input);
        break;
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

// Debug settings: a metatype to spawn and names compared elsewhere.
int gDebugMetatype;
DebugString gDebugActorWithName;
DebugString gDebugAnimation;
DebugConsole* DebugConsole::s_instance;
ProfileList DebugConsole::s_profiles;
int DebugConsole::s_currentActiveProfile;
