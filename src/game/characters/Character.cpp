// Character.cpp: one source for the retail translation unit Character.cpp (STT_FILE #11659),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the bodies of the former
// per-function Character units (and the other Character.cpp functions they held: Player,
// Vehicle, PhysicAttributes, CharacterAnimator and AllInOne helpers) on one class view.
//
// Two file-local helpers stand at the retail addresses
// of GCC IPA clones as byte-verified, uncredited got-tools local extras: the CMatrix4 copy
// constructor and setAroundZ (the quaternion::set(0, 0, z) clone).
//
// Reconstructed from Miami retail assembly. Where an operation matches, names and shapes
// follow gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984
// (src/game/characters/Character.cpp); the WCH MIT notice is retained at
// src/game/world/WCH-LICENSE.txt. Most bodies have no WCH counterpart and follow the Miami
// listing alone.
//
// Class view: LevelObject (44 bytes, retail 52-slot vtable), CharacterAnimator (the Character
// members at +0x2c..+0x3d0, a non-polymorphic base standing in for the unknown original
// layering) and Character (virtual slots in retail _ZTV9Character order, IEventReceiver at
// +976). aiSetVehicle is declared first among Character's virtuals, so this file emits
// _ZTV9Character, the COMDAT referrer of the retail-WEAK inline virtuals. Offsets are those
// of the retail loads and stores; gaps are unobserved padding. Classes suffixed __fN are
// per-fragment views whose layouts the merged fragments did not agree on; dispatch
// wrappers name vtable slots observed through them. No complete object size is claimed.
//
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 vector3d, quaternion and matrix4 interfaces:
// partial value interfaces only, in the Miami glitch namespace.
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be clearly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.

// ---- enums
enum { LEVEL_OBJECT_TYPE_PLAYER = 11 };
enum { LEVEL_OBJECT_TYPE_CHARACTER = 8 };
enum {
    ANIMATION_MELEE_KICKED = 0x67,
    ANIMATION_MELEE_KICKED_BLEND = 0x4a,
    ANIMATION_MELEE_KICKED_END_TIME = 125
};
namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
}
namespace glitch {
namespace scene {
enum E_SCENE_NODE_TYPE { ESNT_DAE_SKIN = 0x73656164 };
}
}
enum b2ShapeType { e_unknownShape = -1, e_circleShape, e_polygonShape };

// ---- class forward declarations
namespace glitch {
namespace core {
template<class T> class vector3d;
}
}
namespace glitch {
namespace core {
class quaternion;
}
}
namespace glitch {
namespace scene {
class ISceneNode;
}
}
class LevelObject;
class CharacterAnimator;
class Character;
class AnimationManager;
struct CharacterPrimaryDispatch;
class GameObjectManager;
namespace Data {
class AnimationSet;
}
struct VehicleDoorDispatch;
struct CharacterDoorDispatch;
class Vehicle;
struct CharacterOpenDoorDispatch;
namespace glitch {
namespace scene {
class ITimelineController;
}
}
namespace glitch {
namespace scene {
class ISceneNodeAnimator__f6;
}
}
namespace glitch {
namespace scene {
struct SceneAnimatorNode;
}
}
namespace glitch {
namespace scene {
struct SceneAnimatorList;
}
}
namespace glitch {
namespace core {
template<class T> class CMatrix4;
}
}
struct CharacterDispatch__f8;
class CharacterAnimator;
struct StopTarget;
struct StopTargetDispatch;
struct CharacterDispatch__f9;
struct VehicleDispatch__f9;
class PhysicAttributes;
struct CharacterDispatch__f10;
struct TimerDispatch__f11;
struct MiamiTimer__f11;
struct MiamiDevice__f11;
class Application;
struct SceneNodeView;
struct CharacterDispatch__f11;
struct VehicleDispatch__f12;
class b2Vec2;
class b2Body;
struct LevelObjectDispatch__f13;
struct CharacterDispatch__f13;
struct LevelObjectDispatch__f15;
struct CharacterDispatch__f16;
namespace glitch {
namespace scene {
class IAnimationController;
}
}
namespace glitch {
namespace scene {
class ISceneNodeAnimator__f17;
}
}
namespace glitch {
namespace scene {
struct AnimatorListNode__f17;
}
}
namespace glitch {
namespace scene {
struct AnimatorList__f17;
}
}
class Lock;
struct PhysicMaterialInfo;
struct PhysicAttributesView;
class PlayerPrimary;
class Player;
class SceneNodeManager;
class BehaviorManager;
class AIController;
struct b2FilterData__f22;
class b2Shape;
class b2World;
namespace glitch {
namespace scene {
class ISceneNodeAnimator__f23;
}
}
namespace glitch {
namespace scene {
struct AnimatorList__f23;
}
}
class CarSounds;
class SoundManager;
struct Vector3__f25;
class Weapon;
class ITimer__f25;
struct Device;
class CharacterSFXManager;
struct VehicleDispatch__f27;
struct CharacterDispatch__f27;
struct LevelObjectDispatch__f28;
class Transformation;
struct TimerDispatch__f28;
struct MiamiTimer__f28;
struct MiamiDevice__f28;
struct CharacterDispatch__f28;
namespace glitch {
namespace scene {
struct ISceneNodeAnimatorDispatch;
}
}
namespace glitch {
namespace scene {
struct ISceneNodeAnimator__f29;
}
}
namespace glitch {
namespace scene {
struct AnimatorListNode__f29;
}
}
namespace glitch {
namespace scene {
struct AnimatorList__f29;
}
}
struct BoundingDispatch;
struct BoundingSource;
struct VehicleDispatch__f29;
struct PropHolderDispatch;
struct PropHolder;
struct AttachedProp;
struct CharacterDispatch__f29;
struct TimerDispatch__f29;
struct MiamiTimer__f29;
struct MiamiDevice__f29;
class Path;
struct TimerDispatch__f30;
struct MiamiTimer__f30;
struct MiamiDevice__f30;
struct LevelObjectDispatch__f33;
struct CharacterDispatch__f33;
class AnimatorTreeSelector;
struct AnimationDescriptor__f33;
struct PlaneGround;
struct ControlDispatch;
struct Control;
struct TreeNodeDispatch;
struct TreeNode;
struct AnimatorTree;
struct TimerDispatch__f34;
struct MiamiTimer__f34;
struct MiamiDevice__f34;
struct CharacterDispatch__f34;
struct TimerDispatch__f35;
struct MiamiTimer__f35;
struct MiamiDevice__f35;
struct CharacterDispatch__f35;
struct CharacterDispatch__f36;
namespace glitch {
namespace core {
struct Matrix4;
}
}
namespace glitch {
namespace scene {
struct ISceneNodeDispatch__f37;
}
}
struct Prop;
namespace glitch {
namespace core {
template<class T, memory::E_MEMORY_HINT Hint = memory::EMH_DEFAULT> class SAllocator;
}
}
namespace std {
template<class T, class Allocator> class vector;
}
namespace glitch {
namespace scene {
struct ISceneNodeDispatch__f38;
}
}
struct AnimationDescriptor__f39;
struct LevelObjectDispatch__f40;
class FactionsManager;
class CameraManager;
class CameraController;
struct CharacterDispatch__f40;
struct LevelObjectDispatch__f41;
struct CharacterDispatch__f41;
struct CharacterDispatch__f42;
struct CharacterDispatch__f43;
struct LevelObjectDispatch__f44;
struct CharacterDispatch__f44;
struct LevelObjectDispatch__f45;
struct CharacterDispatch__f45;
struct SceneNodeDispatch__f46;
class SceneNode__f46;
struct SceneNodeDispatch__f47;
struct SceneNode__f47;
struct ObjectRegistryDispatch;
struct ObjectRegistry;
struct b2FilterData__f47;
class NPC;
class AchievementManager;
struct DriverView;
class Box2DUserInfo;
class IEventReceiver;
class ITimer__f50;
class IrrlichtDevice;
class CControlManager;
struct CoverMarker;
struct CoverSlot;
struct CoverInfo;
class b2PolygonShape;
class Camera;
struct b2MassData;
struct b2BodyDef;
struct b2FilterData__f56;
struct b2ShapeDef;
struct b2CircleDef;
class SavePositionInterface;
namespace glitch {
namespace video {
class SColor;
}
}
class GS3DStuff;
class Timer;
struct ApplicationSubsystem;
class WeaponManager;
struct Owner;
struct VehicleSeat;
class Toggle;
class Attachment;
namespace glitch {
class IReferenceCounted;
}
template<class T> class GameVector;
class AllInOneDefinition;
class AllInOneInfo;
struct QueuedAnimation__f65;
struct AnimationDescriptor__f66;
struct QueuedAnimation__f66;
class Clock__f69;
struct GameTimers__f69;
class ScriptManager;
class FireEffect;
class Clock__f72;
struct GameTimers__f72;
struct CoverSpot;
struct CoverLink;
struct CoverNode;
class Clock__f74;
struct GameTimers__f74;
struct MotionState;
struct Controller;
struct ChaseTarget;
namespace glitch {
namespace core {
template <class T> struct list;
}
}
class TimelineController;
class SceneNodeAnimator;
class SceneRoot__f84;
struct SceneHolder__f84;
struct GameScene;
struct SceneRoot__f87;
struct SceneHolder__f87;
struct SceneRoot__f92;
struct SceneHolder__f92;
class EventManager {
public:
    static EventManager* s_eventManager;
    bool attach(int event, IEventReceiver* receiver);
    void detach(int event, IEventReceiver* receiver);
};
class IEvent;  // retail vtable parameter
namespace Structs {
class GameObjectBasic;
}  // retail vtable parameter
namespace glitch {
namespace collada {
class CColladaFactory;
}
}  // retail vtable parameter
namespace glitch {
namespace video {
class IVideoDriver;
}
}  // retail vtable parameter

// ---- pp
static const char kCharacterFile[] = "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Character.cpp";
#define CHARACTER_FILE kCharacterFile

// ---- fwd
namespace glitch {
namespace core {
template<class T> class CMatrix4;
}
}
namespace glitch {
namespace io {
class IAttributes;
}
}
namespace glitch {
namespace io {
class SAttributeReadWriteOptions;
}
}
namespace glitch {
namespace scene {
class ISceneNode;
}
}
namespace glitch {
namespace scene {
class ISceneNodeAnimator;
}
}
class Character;
namespace glitch {
namespace core {
class quaternion;
}
}
class Vehicle;
namespace Data {
class AnimationSet;
}
class LevelObject;
struct StopTargetDispatch;
class PhysicAttributes;
namespace glitch {
namespace collada {
class CColladaFactory;
class CColladaDatabase;
class ISceneNodeAnimator;
}
}
class Behavior;
class Path;
namespace glitch {
namespace scene {
class ITimelineController;
}
}
class Weapon;
class b2Body;
class AIController;
namespace Structs {
struct GameObjectBasic;
}
class SceneNode__f46;
struct SceneNode__f47;
struct ObjectRegistry;
class b2Shape;
namespace glitch {
namespace video {
class IVideoDriver;
}
}
namespace glitch {
namespace core {
template<class T> class vector3d;
}
}
namespace Data {
struct AnimationSet;
}
class WeaponInfos;
struct WeaponInfos;
class Application;

inline void* operator new(unsigned int size, const char* filename, int line, int category);

// The retail unit spells this path "sources\\Game\\Gangstar\\/AnimationManager.h" (0x5bd3a4), but the linker kept the copy
// of getInstance from GameObjectManager.cpp, which uses this spelling (0x5b92b4).
static const char kAnimationManagerFile[] = "..\\..\\..\\project_vs2008/..\\sources/Game/Gangstar/AnimationManager.h";

// The literal of this unit's own copy of getInstance, which the linker dropped.
static const char kDroppedAnimationManagerFile[] __attribute__((used)) = "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\/AnimationManager.h";

class AnimationManager {
public:
    AnimationManager();
    void init();

    const Data::AnimationSet& getAnimationSet(int id) const;
    struct Clip {
        bool loop;
        bool started;
        bool finished;
        int blendIn;
        int anim;
        int blendOut;
        float speed;
        int requestedAnim;
        int clipId;
        bool (*onEnd)(Character*, Clip);

        void set(int newAnim, float newSpeed, bool newLoop, int newBlendIn, int newBlendOut,
            bool (*callback)(Character*, Clip))
        {
            anim = newAnim;
            speed = newSpeed;
            loop = newLoop;
            blendIn = newBlendIn;
            started = false;
            finished = false;
            blendOut = newBlendOut;
            onEnd = callback;
        }

        void reset()
        {
            anim = -1;
            loop = false;
            speed = 1.0f;
            started = false;
            finished = false;
            blendIn = 0;
            blendOut = 125;
            requestedAnim = -1;
            clipId = -1;
            onEnd = 0;
        }
    };

    // Out-of-line WEAK copy of the header's singleton accessor, as in GameObjectManager.cpp.
    __attribute__((noinline)) static AnimationManager* getInstance()
    {
        if (!s_animMgr) {
            s_animMgr = new (kAnimationManagerFile, 180, 1)
                AnimationManager();
            s_animMgr->init();
        }
        return s_animMgr;
    }
    void resetCombatAnimList(Character& character) const;
    void switchAnimation(Data::AnimationSet& destination, int destinationId,
                             const Data::AnimationSet& source, int sourceId) const;
    int getAnimation(const Data::AnimationSet& set, int animation) const;
    const void* getDrivingAnimList(Character& character, const Vehicle& vehicle) const;
    static AnimationDescriptor__f33* getAnimationDescriptor(int animation);
    static bool isFullAnimation(int animation);
    static bool canBeInterrupted(int animation);
    const void* getCombatAnimList(Character& character, const Weapon& weapon) const;
    static bool isSubAnimation(int anim);

    static AnimationManager* s_animMgr;

private:
    unsigned char unobserved[0x48];
};
extern bool gEnableAi;
extern bool gTweakEnableShadow;
struct PhonePerf {
    bool unknown0[8];
    bool shadows;  // +0x8
    int streamingRadius;  // +0xc
};
extern PhonePerf gPhonePerf;
typedef bool (*AnimationCallback)(Character*,AnimationManager::Clip);
typedef bool (*DoorAnimationCallback)(Character*, AnimationManager::Clip);
typedef bool (*OpenDoorAnimationCallback)(Character*, AnimationManager::Clip);
typedef bool (*AnimationEndCallback)(Character*, AnimationManager::Clip);

// ---- typedef
typedef glitch::core::vector3d<float> CameraVector;
typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::CMatrix4<float> matrix4;
typedef glitch::core::vector3d<float> Vector3;

// ---- decl
void particlesFXCallback(glitch::scene::ITimelineController* controller, void* userData);
extern "C" double sqrt(double);
void* CustomAlloc(unsigned int size, const char* filename, int line, int category);
extern "C" void* memset(void* destination, int value, unsigned int size);
using glitch::scene::ISceneNode;
void GlitchFree(void* pointer);
extern "C" long lrand48();
namespace glitch {
namespace core {
const float PI = 3.14159265359f;
}
}
extern bool gDebugPathFinding;
extern bool gDebugPlayerCover;
extern bool gDebugCharacter;
extern bool gDebugNPCCover;
static const char kLeftHandWeaponNode[] = "l_h_weapon-node";
static const char kRightHandWeaponNode[] = "r_h_weapon-node";
extern "C" char* strstr(const char* text, const char* pattern);
void CustomFree(void* pointer, int hint);
// Debug menu switches and tuning values.
bool gDebugPlayerAnimation;
bool gDebugNPCAnimation;
int gProgressionFrames = 5;
float gProgressionDistance = 400.0f;
namespace glitch {
namespace core {
const float DEGTORAD = 3.14159265359f / 180.0f;
}
}
namespace glitch {
namespace core {
quaternion nativeZRotation(float z);
}
}

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

// ---- classes
static const int S_quaternion = 0x0;
static const int S_LevelObject = 0x4;
static const int S_Character = 0x3d4;
static const int S_AnimationSet = 0x0;
static const int S_Vehicle = 0x2c;
static const int S_ITimelineController = 0x4;
static const int S_CharacterAnimator = 0x0;
static const int S_PhysicAttributes = 0x0;
static const int S_Application = 0x0;
static const int S_b2Vec2 = 0x0;
static const int S_b2Body = 0x0;
static const int S_Lock = 0x0;
static const int S_Player = /*TODO*/ 0;
static const int S_Weapon = 0x0;
static const int S_Path = 0x0;
static const int S_CameraManager = 0x0;
static const int S_Box2DUserInfo = 0x0;
namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d(const vector3d& other) : X(other.X),Y(other.Y),Z(other.Z) {}
    T dotProduct(const vector3d& other) const { return X*other.X+Y*other.Y+Z*other.Z; }
    vector3d(T x,T y,T z) : X(x),Y(y),Z(z) {}
    vector3d operator-(const vector3d& other) const { return vector3d(X-other.X,Y-other.Y,Z-other.Z); }
    vector3d& normalize();
    T getLengthSQ() const { return X*X + Y*Y + Z*Z; }
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d& operator+=(const vector3d& other) { X += other.X; Y += other.Y; Z += other.Z; return *this; }
    vector3d& operator-=(const vector3d& other) { X -= other.X; Y -= other.Y; Z -= other.Z; return *this; }
    vector3d operator+(const vector3d& other) const
        {
            return vector3d(X + other.X, Y + other.Y, Z + other.Z);
        }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    vector3d& operator*=(T value) { X *= value; Y *= value; Z *= value; return *this; }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d& set(const T x, const T y, const T z) { X = x; Y = y; Z = z; return *this; }
    T getLength() const { return (T)sqrt((double)(X*X + Y*Y + Z*Z)); }
    void rotateXYBy(double degrees, const vector3d& center);
    T X, Y, Z;
};

template<class T> inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template<class T> inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
template<class T> inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}
}
}

namespace glitch {
namespace core {
template<class T> class CMatrix4 {
public:
    enum eConstructor {
        EM4CONST_NOTHING = 0, EM4CONST_COPY, EM4CONST_IDENTITY,
        EM4CONST_TRANSPOSED, EM4CONST_INVERSE, EM4CONST_INVERSE_TRANSPOSED
    };
    CMatrix4() {}
    CMatrix4(const CMatrix4<T>& other, eConstructor constructor = EM4CONST_COPY);
    CMatrix4<T>& operator=(const CMatrix4<T>& other);
    CMatrix4<T>& makeIdentity();
    bool getInverse(CMatrix4<T>& out) const;
    void getTransposed(CMatrix4<T>& out) const;
    CMatrix4<T> getTransposed() const;
    T& operator[](unsigned int index) { definitelyIdentityMatrix = false; return M[index]; }
    T M[16];
    bool definitelyIdentityMatrix;
};
}
}

namespace glitch {
namespace scene {
struct ISceneNodeDispatch__f37 {
    void* unknown0[17];
    void (*setRotationMatrix)(ISceneNode*, const core::Matrix4&); 
    void* unknown72[5];
    void (*addChild)(ISceneNode*, ISceneNode*); 
    void* unknown96[22];
    void (*updateAbsolutePosition)(ISceneNode*, int); 
};
}
}

namespace glitch {
namespace scene {
struct ISceneNodeDispatch__f38 {
    void* unknown0[53];
    void (*setAnimationFlags)(ISceneNode*, int); 
};
}
}

namespace glitch {
class IReferenceCounted {
public:
    void drop() const;
    void grab() const { ++referenceCount; }

private:
    void* dispatch;
    mutable int referenceCount;
};
}

namespace glitch {
namespace scene {
class ISceneNode;

struct SceneNodeListHook {
    SceneNodeListHook* next;
    SceneNodeListHook* previous;
};

class SceneNodeIterator {
public:
    explicit SceneNodeIterator(SceneNodeListHook* hook) : node(hook) {}
    ISceneNode& operator*() const;
    SceneNodeIterator& operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator!=(const SceneNodeIterator& other) const { return node != other.node; }

private:
    SceneNodeListHook* node;
};

class SceneNodeList {
public:
    SceneNodeIterator begin() { return SceneNodeIterator(root.next); }
    SceneNodeIterator end() { return SceneNodeIterator(&root); }

private:
    SceneNodeListHook root;
};

class ISceneNode : public virtual IReferenceCounted, public SceneNodeListHook {
public:
    virtual void serializeAttributes(io::IAttributes*,io::SAttributeReadWriteOptions*) const;  // slot 0
    virtual void deserializeAttributes(io::IAttributes*,io::SAttributeReadWriteOptions*);  // slot 1
    virtual void unobservedSlot2();  // slot 2
    virtual void unobservedSlot3();  // slot 3
    virtual void onRegisterSceneNode();  // slot 4
    virtual void onAnimate(unsigned);  // slot 5
    virtual void onUpdateTime(unsigned);  // slot 6
    virtual void render(void*);  // slot 7
    virtual unsigned getRenderVertexCount(void*) const;  // slot 8
    virtual const char* getName() const;  // slot 9
    virtual void setName(const char*);  // slot 10
    virtual void setName(const void*);  // slot 11
    virtual const void* getBoundingBox() const;  // slot 12
    virtual const void* getTransformedBoundingBox() const;  // slot 13
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;  // slot 14
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);  // slot 15
    virtual const core::CMatrix4<float>& getRelativeTransformation() const;  // slot 16
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);  // slot 17
    virtual void setVisible(bool);  // slot 18
    virtual int getID() const;  // slot 19
    virtual void setID(int);  // slot 20
    virtual const char* getUID() const;  // slot 21
    virtual unsigned getScopeID() const;  // slot 22
    virtual void addChild(ISceneNode*);  // slot 23
    virtual bool removeChild(ISceneNode*);  // slot 24
    virtual void removeAll();  // slot 25
    virtual void remove();  // slot 26
    virtual void addAnimator(ISceneNodeAnimator*);  // slot 27
    virtual void removeAnimator(ISceneNodeAnimator*);  // slot 28
    virtual void removeAnimators();  // slot 29
    virtual void addBindedAnimator(ISceneNodeAnimator*);  // slot 30
    virtual void removeBindedAnimator(ISceneNodeAnimator*);  // slot 31
    virtual void removeBindedAnimators();  // slot 32
    virtual void* getMaterial(unsigned) const;  // slot 33
    virtual unsigned getMaterialCount() const;  // slot 34
    virtual void notifyMaterialChanged();  // slot 35
    virtual const CameraVector& getScale() const;  // slot 36
    virtual void setScale(const CameraVector&);  // slot 37
    virtual const core::quaternion& getRotation() const;  // slot 38
    virtual void setRotation(const core::quaternion&);  // slot 39
    virtual const core::vector3d<float>& getPosition() const;  // slot 40
    virtual void setPosition(const glitch::core::vector3d<float>& position);  // slot 41
    virtual void unobservedSlot42();  // slot 42
    virtual void unobservedSlot43();  // slot 43
    virtual void unobservedSlot44();  // slot 44
    virtual void unobservedSlot45();  // slot 45
    virtual void updateAbsolutePosition(bool recursive);  // slot 46
    virtual void unobservedSlot47();  // slot 47
    virtual void unobservedSlot48();  // slot 48
    virtual void setUserPointer(void* pointer);  // slot 49
    virtual void* getUserPointer();  // slot 50
    virtual void unobservedSlot51();  // slot 51
    virtual void unobservedSlot52();  // slot 52
    virtual void setRenderingLayer(int layer);  // slot 53
    void slot0__f22() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[0])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 0, character-collisions-splash-kick
    void slot0__f23() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[0])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 0, character-particles-fx
    void slot0__f61() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[0])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 0, character-change-weapon
    void slot00__f79() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[0])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 0, character-start-driving
    void slot00__f84() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[0])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 0, character-show-fire-splash
    void unknown0__f91() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[0])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 0, character-orient-towards
    void unknown0__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[0])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 0, character-reparent-to-world
    void slot1__f22() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[1])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 1, character-collisions-splash-kick
    void slot1__f23() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[1])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 1, character-particles-fx
    void slot1__f61() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[1])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 1, character-change-weapon
    void slot01__f79() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[1])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 1, character-start-driving
    void slot01__f84() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[1])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 1, character-show-fire-splash
    void unknown1__f91() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[1])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 1, character-orient-towards
    void unknown1__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[1])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 1, character-reparent-to-world
    void slot2__f22() { const_cast<glitch::scene::ISceneNode*>(this)->unobservedSlot2(); }  // slot 2, character-collisions-splash-kick
    void slot2__f23() { const_cast<glitch::scene::ISceneNode*>(this)->unobservedSlot2(); }  // slot 2, character-particles-fx
    void slot2__f61() { const_cast<glitch::scene::ISceneNode*>(this)->unobservedSlot2(); }  // slot 2, character-change-weapon
    void slot02__f79() { const_cast<glitch::scene::ISceneNode*>(this)->unobservedSlot2(); }  // slot 2, character-start-driving
    void slot02__f84() { const_cast<glitch::scene::ISceneNode*>(this)->unobservedSlot2(); }  // slot 2, character-show-fire-splash
    void unknown2__f91() { const_cast<glitch::scene::ISceneNode*>(this)->unobservedSlot2(); }  // slot 2, character-orient-towards
    void unknown2__f92() { const_cast<glitch::scene::ISceneNode*>(this)->unobservedSlot2(); }  // slot 2, character-reparent-to-world
    void slot3__f22() { const_cast<glitch::scene::ISceneNode*>(this)->unobservedSlot3(); }  // slot 3, character-collisions-splash-kick
    void slot03__f79() { const_cast<glitch::scene::ISceneNode*>(this)->unobservedSlot3(); }  // slot 3, character-start-driving
    void slot03__f84() { const_cast<glitch::scene::ISceneNode*>(this)->unobservedSlot3(); }  // slot 3, character-show-fire-splash
    void unknown3__f91() { const_cast<glitch::scene::ISceneNode*>(this)->unobservedSlot3(); }  // slot 3, character-orient-towards
    void unknown3__f92() { const_cast<glitch::scene::ISceneNode*>(this)->unobservedSlot3(); }  // slot 3, character-reparent-to-world
    void slot4__f23() { const_cast<glitch::scene::ISceneNode*>(this)->onRegisterSceneNode(); }  // slot 4, character-particles-fx
    void slot5__f22() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[5])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 5, character-collisions-splash-kick
    void slot5__f23() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[5])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 5, character-particles-fx
    void slot05__f79() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[5])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 5, character-start-driving
    void slot05__f84() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[5])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 5, character-show-fire-splash
    void unknown5__f91() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[5])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 5, character-orient-towards
    void unknown5__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[5])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 5, character-reparent-to-world
    void slot6__f22() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[6])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 6, character-collisions-splash-kick
    void slot6__f23() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[6])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 6, character-particles-fx
    void slot06__f79() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[6])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 6, character-start-driving
    void slot06__f84() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[6])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 6, character-show-fire-splash
    void unknown6__f91() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[6])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 6, character-orient-towards
    void unknown6__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[6])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 6, character-reparent-to-world
    void slot7__f22() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[7])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 7, character-collisions-splash-kick
    void slot7__f23() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[7])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 7, character-particles-fx
    void slot07__f79() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[7])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 7, character-start-driving
    void slot07__f84() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[7])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 7, character-show-fire-splash
    void unknown7__f91() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[7])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 7, character-orient-towards
    void unknown7__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[7])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 7, character-reparent-to-world
    void slot8__f22() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[8])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 8, character-collisions-splash-kick
    void slot8__f23() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[8])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 8, character-particles-fx
    void slot08__f79() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[8])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 8, character-start-driving
    void slot08__f84() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[8])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 8, character-show-fire-splash
    void unknown8__f91() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[8])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 8, character-orient-towards
    void unknown8__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[8])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 8, character-reparent-to-world
    void slot9__f22() { const_cast<glitch::scene::ISceneNode*>(this)->getName(); }  // slot 9, character-collisions-splash-kick
    void slot9__f23() { const_cast<glitch::scene::ISceneNode*>(this)->getName(); }  // slot 9, character-particles-fx
    void slot09__f79() { const_cast<glitch::scene::ISceneNode*>(this)->getName(); }  // slot 9, character-start-driving
    void slot09__f84() { const_cast<glitch::scene::ISceneNode*>(this)->getName(); }  // slot 9, character-show-fire-splash
    void unknown9__f91() { const_cast<glitch::scene::ISceneNode*>(this)->getName(); }  // slot 9, character-orient-towards
    void unknown9__f92() { const_cast<glitch::scene::ISceneNode*>(this)->getName(); }  // slot 9, character-reparent-to-world
    void slot10__f22() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[10])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 10, character-collisions-splash-kick
    void slot10__f23() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[10])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 10, character-particles-fx
    void slot10__f79() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[10])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 10, character-start-driving
    void slot10__f84() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[10])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 10, character-show-fire-splash
    void slot10__f88() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[10])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 10, character-on-despawn
    void unknown10__f91() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[10])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 10, character-orient-towards
    void unknown10__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[10])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 10, character-reparent-to-world
    void slot11__f22() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 11, character-collisions-splash-kick
    void slot11__f23() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 11, character-particles-fx
    void slot11__f79() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 11, character-start-driving
    void slot11__f84() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 11, character-show-fire-splash
    void slot11__f88() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 11, character-on-despawn
    void unknown11__f91() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 11, character-orient-towards
    void unknown11__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 11, character-reparent-to-world
    void slot12__f22() { const_cast<glitch::scene::ISceneNode*>(this)->getBoundingBox(); }  // slot 12, character-collisions-splash-kick
    void slot12__f23() { const_cast<glitch::scene::ISceneNode*>(this)->getBoundingBox(); }  // slot 12, character-particles-fx
    void slot12__f79() { const_cast<glitch::scene::ISceneNode*>(this)->getBoundingBox(); }  // slot 12, character-start-driving
    void slot12__f84() { const_cast<glitch::scene::ISceneNode*>(this)->getBoundingBox(); }  // slot 12, character-show-fire-splash
    void slot12__f88() { const_cast<glitch::scene::ISceneNode*>(this)->getBoundingBox(); }  // slot 12, character-on-despawn
    void unknown12__f91() { const_cast<glitch::scene::ISceneNode*>(this)->getBoundingBox(); }  // slot 12, character-orient-towards
    void unknown12__f92() { const_cast<glitch::scene::ISceneNode*>(this)->getBoundingBox(); }  // slot 12, character-reparent-to-world
    void slot13__f22() { const_cast<glitch::scene::ISceneNode*>(this)->getTransformedBoundingBox(); }  // slot 13, character-collisions-splash-kick
    void slot13__f23() { const_cast<glitch::scene::ISceneNode*>(this)->getTransformedBoundingBox(); }  // slot 13, character-particles-fx
    void slot13__f79() { const_cast<glitch::scene::ISceneNode*>(this)->getTransformedBoundingBox(); }  // slot 13, character-start-driving
    void slot13__f84() { const_cast<glitch::scene::ISceneNode*>(this)->getTransformedBoundingBox(); }  // slot 13, character-show-fire-splash
    void slot13__f88() { const_cast<glitch::scene::ISceneNode*>(this)->getTransformedBoundingBox(); }  // slot 13, character-on-despawn
    void unknown13__f91() { const_cast<glitch::scene::ISceneNode*>(this)->getTransformedBoundingBox(); }  // slot 13, character-orient-towards
    void unknown13__f92() { const_cast<glitch::scene::ISceneNode*>(this)->getTransformedBoundingBox(); }  // slot 13, character-reparent-to-world
    const core::CMatrix4<float>& getRelativeTransformation__f7() const { return const_cast<glitch::scene::ISceneNode*>(this)->getAbsoluteTransformation(); }  // slot 14, character-eject-from-vehicle
    void slot14__f22() { const_cast<glitch::scene::ISceneNode*>(this)->getAbsoluteTransformation(); }  // slot 14, character-collisions-splash-kick
    void slot14__f23() { const_cast<glitch::scene::ISceneNode*>(this)->getAbsoluteTransformation(); }  // slot 14, character-particles-fx
    void slot14__f79() { const_cast<glitch::scene::ISceneNode*>(this)->getAbsoluteTransformation(); }  // slot 14, character-start-driving
    void slot14__f84() { const_cast<glitch::scene::ISceneNode*>(this)->getAbsoluteTransformation(); }  // slot 14, character-show-fire-splash
    void slot14__f88() { const_cast<glitch::scene::ISceneNode*>(this)->getAbsoluteTransformation(); }  // slot 14, character-on-despawn
    void unknown14__f91() { const_cast<glitch::scene::ISceneNode*>(this)->getAbsoluteTransformation(); }  // slot 14, character-orient-towards
    const core::vector3d<float>& getAbsolutePosition__f92() const { return (const core::vector3d<float>&)(const_cast<glitch::scene::ISceneNode*>(this)->getAbsoluteTransformation()); }  // slot 14, character-reparent-to-world
    void setRelativeTransformation__f7(const core::CMatrix4<float>& matrix) { const_cast<glitch::scene::ISceneNode*>(this)->setAbsoluteTransformation((core::CMatrix4<float>&)(matrix)); }  // slot 15, character-eject-from-vehicle
    void slot15__f22() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[15])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 15, character-collisions-splash-kick
    void slot15__f23() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[15])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 15, character-particles-fx
    void slot15__f79() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[15])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 15, character-start-driving
    void slot15__f84() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[15])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 15, character-show-fire-splash
    void slot15__f88() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[15])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 15, character-on-despawn
    void unknown15__f91() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[15])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 15, character-orient-towards
    void unknown15__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[15])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 15, character-reparent-to-world
    void slot16__f22() { const_cast<glitch::scene::ISceneNode*>(this)->getRelativeTransformation(); }  // slot 16, character-collisions-splash-kick
    void slot16__f23() { const_cast<glitch::scene::ISceneNode*>(this)->getRelativeTransformation(); }  // slot 16, character-particles-fx
    void slot16__f79() { const_cast<glitch::scene::ISceneNode*>(this)->getRelativeTransformation(); }  // slot 16, character-start-driving
    void slot16__f84() { const_cast<glitch::scene::ISceneNode*>(this)->getRelativeTransformation(); }  // slot 16, character-show-fire-splash
    void slot16__f88() { const_cast<glitch::scene::ISceneNode*>(this)->getRelativeTransformation(); }  // slot 16, character-on-despawn
    void unknown16__f91() { const_cast<glitch::scene::ISceneNode*>(this)->getRelativeTransformation(); }  // slot 16, character-orient-towards
    void unknown16__f92() { const_cast<glitch::scene::ISceneNode*>(this)->getRelativeTransformation(); }  // slot 16, character-reparent-to-world
    void slot17__f22() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[17])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 17, character-collisions-splash-kick
    void slot17__f23() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[17])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 17, character-particles-fx
    void slot17__f79() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[17])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 17, character-start-driving
    void slot17__f84() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[17])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 17, character-show-fire-splash
    void slot17__f88() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[17])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 17, character-on-despawn
    void unknown17__f91() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[17])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 17, character-orient-towards
    void setPosition__f92(const core::vector3d<float>& position) { const_cast<glitch::scene::ISceneNode*>(this)->setRelativeTransformation((const core::CMatrix4<float>&)(position)); }  // slot 17, character-reparent-to-world
    void slot18__f20(int p0) { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*, int)>((*reinterpret_cast<void* const* const*>(this))[18])(const_cast<glitch::scene::ISceneNode*>(this), p0); }  // slot 18, character-free-fire-objects
    void unknown18__f91() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[18])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 18, character-orient-towards
    void unknown18__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[18])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 18, character-reparent-to-world
    void slot19__f22() { const_cast<glitch::scene::ISceneNode*>(this)->getID(); }  // slot 19, character-collisions-splash-kick
    void slot19__f84() { const_cast<glitch::scene::ISceneNode*>(this)->getID(); }  // slot 19, character-show-fire-splash
    void unknown19__f91() { const_cast<glitch::scene::ISceneNode*>(this)->getID(); }  // slot 19, character-orient-towards
    void unknown19__f92() { const_cast<glitch::scene::ISceneNode*>(this)->getID(); }  // slot 19, character-reparent-to-world
    void slot20__f22() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[20])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 20, character-collisions-splash-kick
    void slot20__f84() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[20])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 20, character-show-fire-splash
    void unknown20__f91() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[20])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 20, character-orient-towards
    void unknown20__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[20])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 20, character-reparent-to-world
    void slot21__f22() { const_cast<glitch::scene::ISceneNode*>(this)->getUID(); }  // slot 21, character-collisions-splash-kick
    void slot21__f84() { const_cast<glitch::scene::ISceneNode*>(this)->getUID(); }  // slot 21, character-show-fire-splash
    void unknown21__f91() { const_cast<glitch::scene::ISceneNode*>(this)->getUID(); }  // slot 21, character-orient-towards
    void unknown21__f92() { const_cast<glitch::scene::ISceneNode*>(this)->getUID(); }  // slot 21, character-reparent-to-world
    void slot22__f22() { const_cast<glitch::scene::ISceneNode*>(this)->getScopeID(); }  // slot 22, character-collisions-splash-kick
    void slot22__f84() { const_cast<glitch::scene::ISceneNode*>(this)->getScopeID(); }  // slot 22, character-show-fire-splash
    void unknown22__f91() { const_cast<glitch::scene::ISceneNode*>(this)->getScopeID(); }  // slot 22, character-orient-towards
    void unknown22__f92() { const_cast<glitch::scene::ISceneNode*>(this)->getScopeID(); }  // slot 22, character-reparent-to-world
    void unknown23__f91() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[23])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 23, character-orient-towards
    void unknown24__f91() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[24])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 24, character-orient-towards
    void unknown24__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[24])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 24, character-reparent-to-world
    void unknown25__f92() { const_cast<glitch::scene::ISceneNode*>(this)->removeAll(); }  // slot 25, character-reparent-to-world
    void unknown26__f92() { const_cast<glitch::scene::ISceneNode*>(this)->remove(); }  // slot 26, character-reparent-to-world
    void unknown27__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[27])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 27, character-reparent-to-world
    void unknown28__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[28])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 28, character-reparent-to-world
    void unknown29__f92() { const_cast<glitch::scene::ISceneNode*>(this)->removeAnimators(); }  // slot 29, character-reparent-to-world
    void unknown30__f92() { return reinterpret_cast<void (*)(glitch::scene::ISceneNode*)>((*reinterpret_cast<void* const* const*>(this))[30])(const_cast<glitch::scene::ISceneNode*>(this)); }  // slot 30, character-reparent-to-world
    void setActive(bool active) { const_cast<glitch::scene::ISceneNode*>(this)->updateAbsolutePosition(active); }  // slot 46, character-show-blood-splash
    virtual ~ISceneNode();
    const SceneAnimatorList& getAnimators() const;
    core::vector3d<float> getAbsolutePosition() const;
    ISceneNode* getSceneNodeFromUID(const char* uid);
    const ISceneNodeDispatch__f37* dispatch__f37() const { return *reinterpret_cast<const ISceneNodeDispatch__f37* const*>(this); }
    void getSceneNodesFromType(E_SCENE_NODE_TYPE type,
            std::vector<ISceneNode*, core::SAllocator<ISceneNode*> >& nodes);
    const ISceneNodeDispatch__f38* dispatch__f38() const { return *reinterpret_cast<const ISceneNodeDispatch__f38* const*>(this); }
    ISceneNode* getParent() const;

    unsigned char unknown12[0xf4 - 0xc];
    SceneNodeList children;  // +0xf4
};

inline ISceneNode& SceneNodeIterator::operator*() const
{
    return *static_cast<ISceneNode*>(node);
}
}
}

namespace Data {
class AnimationSet {
public:
    const void* dispatch__f4() const { return *reinterpret_cast<const void* const*>(this); }
    unsigned char unobserved[1];  // +0x0 character-on-melee-hit-animation-end
};
}

class SceneAnimationSet {
public:
    explicit SceneAnimationSet(int database);
    virtual ~SceneAnimationSet();
    static glitch::collada::CColladaDatabase* getColladaDatabase(int index, const char* file);

    unsigned char unknown4[0x34];
};

class AnimatorTreeSelector {
public:
    AnimatorTreeSelector();
    virtual ~AnimatorTreeSelector();
    void createTrees(glitch::scene::ISceneNode* node, SceneAnimationSet* set, bool shared, bool reset);
    void reset();
    void setBlend2Weights(int blender, float first, float second);
    void setBlend9Weights(int blender, float first, float second);
    void setBlend2_5Weights(int blender, float first, float second);

    unsigned char unknown4[0x54];
};

struct SceneNode__f47 {
    const SceneNodeDispatch__f47* dispatch;
};

struct QueuedAnimation__f65 {
    bool loop;
    bool started;
    bool finished;
    int blendIn;
    int anim;
    int blendOut;
    float speed;
    int unknown18;
    int unknown1c;
    AnimationEndCallback onEnd;

    void set(int newAnim, float newSpeed, bool newLoop, int newBlendIn, int newBlendOut,
        AnimationEndCallback callback)
    {
        anim = newAnim;
        speed = newSpeed;
        loop = newLoop;
        blendIn = newBlendIn;
        started = false;
        finished = false;
        blendOut = newBlendOut;
        onEnd = callback;
    }
};

struct QueuedAnimation__f66 {
    unsigned char pad[0x14];
    int requestedAnim;
    int clipId;
    AnimationEndCallback onEnd;
};

class CharacterAnimator {
public:
    struct AnimationInfo {
        glitch::scene::ISceneNode* root;
        void* mesh;
        glitch::scene::ISceneNode* shadow;
        glitch::scene::ISceneNode* head;
        int unknown16;
        SceneAnimationSet* animationSet;  // +0x14
        AnimatorTreeSelector* treeSelector;  // +0x18
    };

    CharacterAnimator();
    ~CharacterAnimator();
    bool isCurrentMainAnimation(int animation) const;
    void animate(glitch::scene::ISceneNode* node);
    bool isMainAnimationEnded() const;
    bool isCurrentSubAnimation(int animation) const;
    bool isCurrentAnimation(int animation, bool main) const;
    bool isSubAnimationEnded() const;
    bool isAnimationEnded(bool main) const;
    bool setAnimationClip(const AnimationManager::Clip& clip, int blend);
    union {
        Data::AnimationSet animationSet;  // +0x2c character-change-weapon
        Data::AnimationSet m_animationSet;  // +0x2c character-knock-out
        unsigned char animationSet__f7[1];  // +0x2c character-eject-from-vehicle
        unsigned char unknown44[0x2e4 - 0x2c];  // +0x2c character-misc
    };
    Character* m_animatedCharacter;  // +0x2e4 character-constructor
    union {
        glitch::scene::ISceneNode* attachNode;  // +0x2e8 character-get-position
        glitch::scene::ISceneNode* mountNode;  // +0x2e8 character-check-destination
    };
    void* skinMesh;  // +0x2ec character-trivial
    union {
        SceneNode__f47* shadowNode;  // +0x2f0 character-visibility
        glitch::scene::ISceneNode* m_shadow;  // +0x2f0 character-on-despawn
        glitch::scene::ISceneNode* sceneNode__f62;  // +0x2f0 character-die
    };
    glitch::scene::ISceneNode* m_eyeNode;  // +0x2f4 character-detect-intruder
    unsigned char _g2f8[0x300 - 0x2f8];
    AnimatorTreeSelector* treeSelector;  // +0x300 character-aim
    AnimationManager::Clip m_currentClip;  // +0x304 character-set-animation
    union {
        AnimationManager::Clip m_mainClip;  // +0x324 character-init
        struct { unsigned char _p31[0x4]; int state; };  // +0x328 character-get-position
        struct { unsigned char _p32[0x14]; int m_mainAnimation; };  // +0x338 character-update-sub-animation
        struct { unsigned char _p33[0x18]; int currentAnimation; };  // +0x33c character-lower-weapon
        struct { unsigned char _p34[0x18]; int m_mainClipId; };  // +0x33c character-update-sub-animation
        struct { unsigned char _p35[0x18]; int vehicleAimAnimation; };  // +0x33c character-aim
    };
    union {
        AnimationManager::Clip m_subClip;  // +0x344 character-init
        bool m_subAnimationLoop;  // +0x344 character-update-sub-animation
        struct { unsigned char _p37[0x8]; int m_subAnimationClip; };  // +0x34c character-update-sub-animation
        struct { unsigned char _p38[0x14]; int m_subAnimation; };  // +0x358 character-update-sub-animation
        struct { unsigned char _p39[0x18]; int aimAnimation; };  // +0x35c character-aim
    };
    union {
        QueuedAnimation__f65 m_nextAnimation;  // +0x364 character-set-next-animation
        QueuedAnimation__f66 m_nextAnimation__f66;  // +0x364 character-set-next-animation2
    };
    union {
        QueuedAnimation__f65 m_nextSubAnimation;  // +0x384 character-set-next-animation
        QueuedAnimation__f66 m_nextSubAnimation__f66;  // +0x384 character-set-next-animation2
    };
    unsigned char _g3a4[0x4];
    unsigned char _g3a9[0x1];
    bool m_resetBlendOut;  // +0x3a9 character-set-animation2
    unsigned char _g3aa[0x6];
    bool cameraOffsetEnabled;  // +0x3b0
    unsigned char _end[0x1f];
};

struct CharacterPrimaryDispatch {
    
    unsigned int unconsumedWords[98];
    
    unsigned int (*setAnimation2)(Character*,int,float,bool,int,int,AnimationCallback);
};

struct VehicleDoorDispatch {
    unsigned int unobservedSlots[95];
    bool (*isDoorOpened)(const Vehicle*, bool); 
};

struct CharacterDoorDispatch {
    unsigned int unobservedSlots[98];
    
    unsigned int (*setAnimation2)(Character*, int, float, bool, int, int, DoorAnimationCallback);
};

struct CharacterOpenDoorDispatch {
    unsigned int unobserved0[62];
    void (*setWeapon)(Character*, int); 
    unsigned int unobserved252[35];
    unsigned int (*setAnimation2)(Character*, int, float, bool, int, int,
                                  OpenDoorAnimationCallback); 
};

namespace glitch {
namespace scene {
class ISceneNodeAnimator__f6 {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual ITimelineController* getTimelineCtrl(); 
};
}
}

namespace glitch {
namespace scene {
struct SceneAnimatorNode {
    SceneAnimatorNode* next;
    SceneAnimatorNode* previous;
    void* animator;
};
}
}

namespace glitch {
namespace scene {
struct SceneAnimatorList {
    SceneAnimatorNode* first;
};
}
}

struct CharacterDispatch__f8 {
    void* unknown0[45];
    void (*clean)(Character*); 
    void* unknown184[52];
    void (*setAnimation)(Character*, int animation, float speed, bool, int, int, bool); 
};

struct StopTarget {
const StopTargetDispatch* dispatch__raw; const StopTargetDispatch* dispatch__f9() const { return *reinterpret_cast<StopTargetDispatch* const*>(this); }
};

struct StopTargetDispatch {
    void* unknown0[41];
    void (*stop)(StopTarget*); 
};

struct CharacterDispatch__f9 {
    void* unknown0[11];
    void (*attachTo)(Character*, Vehicle*); 
    void* unknown48[11];
    glitch::core::vector3d<float> (*GetPosition)(const Character*); 
    void* unknown96[10];
    bool (*isDead)(Character*); 
    void* unknown140[9];
    void (*init)(Character*); 
    void* unknown180[21];
    void (*setVehicle)(Character*, Vehicle*); 
    StopTarget* (*getStopTarget)(Character*); 
    void* unknown272[16];
    void (*hide)(Character*); 
    void* unknown340[2];
    void (*setVisible)(Character*, bool); 
    void* unknown352[10];
    void (*setAnimation)(Character*, int animation, float speed, bool, int, int, bool); 
};

struct VehicleDispatch__f9 {
    void* unknown0[77];
    bool (*hasDoors)(Vehicle*); 
};

struct CharacterDispatch__f10 {
    void* unknown0[98];
    void (*setAnimation)(Character*, int animation, float speed, bool, int, int, bool); 
};

struct TimerDispatch__f11 {
    void* unknown0[4];
    int (*getTime)(void*); 
};

struct MiamiTimer__f11 {
const TimerDispatch__f11* dispatch__raw; const TimerDispatch__f11* dispatch__f11() const { return *reinterpret_cast<TimerDispatch__f11* const*>(this); }
};

struct MiamiDevice__f11 {
    unsigned char unknown0[0x20];
    MiamiTimer__f11* timer; 
};

struct SceneNodeView {
    unsigned char unknown0[0x11c];
    unsigned int flags; 
};

struct CharacterDispatch__f11 {
    void* unknown0[34];
    bool (*isDead)(Character*); 
};

struct VehicleDispatch__f12 {
    void* unknown0[23];
    glitch::core::vector3d<float> (*GetPosition)(const Vehicle*); 
};

struct LevelObjectDispatch__f13 {
    void* unknown0[31];
    b2Body* (*getBody)(LevelObject*); 
};

struct CharacterDispatch__f13 {
    void* unknown0[31];
    b2Body* (*getBody)(const Character*); 
    void* unknown128[35];
    LevelObject* (*getVehicle)(const Character*); 
};

struct LevelObjectDispatch__f15 {
    void* unknown0[23];
    glitch::core::vector3d<float> (*GetPosition)(const LevelObject*); 
};

struct CharacterDispatch__f16 {
    void* unknown0[23];
    glitch::core::vector3d<float> (*GetPosition)(const Character*); 
};

namespace glitch {
namespace scene {
class IAnimationController {
public:
    virtual void v0(); virtual void v1(); virtual void v2();
    virtual void setTime(int time);             
};
}
}

namespace glitch {
namespace scene {
class ISceneNodeAnimator__f17 {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16();
    virtual IAnimationController* getController();  
};
}
}

namespace glitch {
namespace scene {
struct AnimatorListNode__f17 {
    AnimatorListNode__f17* next;
    AnimatorListNode__f17* prev;
    ISceneNodeAnimator__f17* value;
};
}
}

namespace glitch {
namespace scene {
struct AnimatorList__f17 {
    AnimatorListNode__f17* first;
};
}
}

struct PhysicMaterialInfo {
    unsigned short materialType;        
};

struct PhysicAttributesView {
    unsigned char unobserved0[0x30];
    PhysicMaterialInfo* material;       
};

struct b2FilterData__f22 {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

namespace glitch {
namespace scene {
class ISceneNodeAnimator__f23 {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16();
    virtual ITimelineController* getTimelineController();       
};
}
}

namespace glitch {
namespace scene {
struct AnimatorList__f23 {
    struct Node {
        Node* next;
        Node* prev;
        ISceneNodeAnimator__f23* element;
    };
    Node* first;
};
}
}

class CarSounds {
public:
    static void UnregisterCallbacks();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int sound, int handle, float fade);
};

struct Vector3__f25 {
    float X, Y, Z;
    Vector3__f25() : X(0), Y(0), Z(0) {}
    Vector3__f25(float x, float y, float z) : X(x), Y(y), Z(z) {}
    Vector3__f25(const Vector3__f25& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    Vector3__f25 operator-(const Vector3__f25& other) const { return Vector3__f25(X - other.X, Y - other.Y, Z - other.Z); }
    float getLength() const { return (float)sqrt((double)(X * X + Y * Y + Z * Z)); }
};

class ITimer__f25 {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual unsigned int getTime();         
};

struct Device {
    unsigned char unknown00[0x20];
    ITimer__f25* timer;                          
};

struct VehicleDispatch__f27 {
    void* unknown0[69];
    void (*motionPitch)(Vehicle*, float); 
};

struct CharacterDispatch__f27 {
    void* unknown0[23];
    glitch::core::vector3d<float> (*GetPosition)(const Character*); 
};

struct LevelObjectDispatch__f28 {
    void* unknown0[23];
    glitch::core::vector3d<float> (*GetPosition)(const LevelObject*); 
};

struct TimerDispatch__f28 {
    void* unknown0[4];
    unsigned int (*getTime)(void*); 
};

struct MiamiTimer__f28 {
const TimerDispatch__f28* dispatch__raw; const TimerDispatch__f28* dispatch__f28() const { return *reinterpret_cast<TimerDispatch__f28* const*>(this); }
};

struct MiamiDevice__f28 {
    unsigned char unknown0[0x20];
    MiamiTimer__f28* timer; 
};

struct CharacterDispatch__f28 {
    void* unknown0[23];
    glitch::core::vector3d<float> (*GetPosition)(const Character*); 
    void* unknown96[43];
    LevelObject* (*getVehicle)(const Character*); 
    void* unknown272[30];
    void (*setAnimation)(Character*, int animation, float speed, bool, int, int, bool); 
};

namespace glitch {
namespace scene {
struct ISceneNodeAnimatorDispatch {
    void* unknown0[17];
    ITimelineController* (*getTimelineController)(void*); 
};
}
}

namespace glitch {
namespace scene {
struct ISceneNodeAnimator__f29 {
const ISceneNodeAnimatorDispatch* dispatch__raw; const ISceneNodeAnimatorDispatch* dispatch__f29() const { return *reinterpret_cast<ISceneNodeAnimatorDispatch* const*>(this); }
};
}
}

namespace glitch {
namespace scene {
struct AnimatorListNode__f29 {
    AnimatorListNode__f29* next;
    AnimatorListNode__f29* prev;
    ISceneNodeAnimator__f29* value;
};
}
}

namespace glitch {
namespace scene {
struct AnimatorList__f29 {
    AnimatorListNode__f29* first;
};
}
}

struct BoundingDispatch {
    void* unknown0[13];
    const void* (*getBoundingBox)(void*); 
};

struct BoundingSource {
const BoundingDispatch* dispatch__raw; const BoundingDispatch* dispatch__f29() const { return *reinterpret_cast<BoundingDispatch* const*>(this); }
};

struct VehicleDispatch__f29 {
    void* unknown0[35];
    float (*getSpeed)(Vehicle*); 
    void* unknown144[32];
    void (*turn)(Vehicle*, bool, float); 
};

struct PropHolderDispatch {
    void* unknown0[23];
    void (*detach)(void*, glitch::scene::ISceneNode*); 
};

struct PropHolder {
const PropHolderDispatch* dispatch__raw; const PropHolderDispatch* dispatch__f29() const { return *reinterpret_cast<PropHolderDispatch* const*>(this); }
};

struct AttachedProp {
    PropHolder* holder;   
    int unknown4;
    const char* nodeUID;  
};

struct CharacterDispatch__f29 {
    void* unknown0[11];
    void (*attachTo)(Character*, Vehicle*); 
    void* unknown48[26];
    BoundingSource* (*getBoundingSource)(Character*); 
    void* unknown156[14];
    void (*setState)(Character*, int); 
    void* unknown216[3];
    void (*stopFor)(Character*, float); 
    void* unknown232[9];
    Vehicle* (*getVehicle)(const Character*); 
    void* unknown272[11];
    Weapon* (*getWeapon)(Character*); 
    void* unknown320[17];
    void (*setAnimation)(Character*, int animation, float speed, bool, int, int, bool); 
};

struct TimerDispatch__f29 {
    void* unknown0[4];
    unsigned int (*getTime)(void*); 
};

struct MiamiTimer__f29 {
const TimerDispatch__f29* dispatch__raw; const TimerDispatch__f29* dispatch__f29() const { return *reinterpret_cast<TimerDispatch__f29* const*>(this); }
};

struct MiamiDevice__f29 {
    unsigned char unknown0[0x20];
    MiamiTimer__f29* timer; 
};

struct TimerDispatch__f30 {
    void* unknown0[4];
    unsigned int (*getTime)(void*); 
};

struct MiamiTimer__f30 {
const TimerDispatch__f30* dispatch__raw; const TimerDispatch__f30* dispatch__f30() const { return *reinterpret_cast<TimerDispatch__f30* const*>(this); }
};

struct MiamiDevice__f30 {
    unsigned char unknown0[0x20];
    MiamiTimer__f30* timer; 
};

struct LevelObjectDispatch__f33 {
    void* unknown0[67];
    LevelObject* (*getVehicle)(LevelObject*); 
};

struct CharacterDispatch__f33 {
    void* unknown0[79];
    Weapon* (*getWeapon)(Character*); 
};

struct AnimationDescriptor__f33 {
    int unknown0;
    union { int blender; int anim; };
    int unknown8;
    bool loop;
    int blendIn;
};

struct PlaneGround {
    unsigned char unknown0[0x28];
    glitch::core::vector3d<float> normal;  // +0x28
    bool onGround;  // +0x34
    unsigned char unknown53[0x58 - 0x35];
    bool unknown88;
    unsigned char unknown89[0xa4 - 0x59];
    float normalX;  
    float normalY;  
    float normalZ;  
    unsigned char unknown176[0xd0 - 0xb0];
};

struct ControlDispatch {
    void* unknown0[4];
    void (*apply)(void*, glitch::scene::ISceneNode*, int); 
};

struct Control {
const ControlDispatch* dispatch__raw; const ControlDispatch* dispatch__f33() const { return *reinterpret_cast<ControlDispatch* const*>(this); }
};

struct TreeNodeDispatch {
    void* unknown0[2];
    Control* (*getControl)(void*); 
};

struct TreeNode {
const TreeNodeDispatch* dispatch__raw; const TreeNodeDispatch* dispatch__f33() const { return *reinterpret_cast<TreeNodeDispatch* const*>(this); }
};

struct AnimatorTree {
    const void* vtable;
    TreeNode* nodes[6]; 
    int current;        
};

struct TimerDispatch__f34 {
    void* unknown0[4];
    unsigned int (*getTime)(void*); 
};

struct MiamiTimer__f34 {
const TimerDispatch__f34* dispatch__raw; const TimerDispatch__f34* dispatch__f34() const { return *reinterpret_cast<TimerDispatch__f34* const*>(this); }
};

struct MiamiDevice__f34 {
    unsigned char unknown0[0x20];
    MiamiTimer__f34* timer; 
};

struct CharacterDispatch__f34 {
    void* unknown0[67];
    Vehicle* (*getVehicle)(const Character*); 
    bool (*isAiming)(const Character*); 
    void* unknown276[10];
    Weapon* (*getWeapon)(const Character*); 
};

struct TimerDispatch__f35 {
    void* unknown0[4];
    unsigned int (*getTime)(void*); 
};

struct MiamiTimer__f35 {
const TimerDispatch__f35* dispatch__raw; const TimerDispatch__f35* dispatch__f35() const { return *reinterpret_cast<TimerDispatch__f35* const*>(this); }
};

struct MiamiDevice__f35 {
    unsigned char unknown0[0x20];
    MiamiTimer__f35* timer; 
};

struct CharacterDispatch__f35 {
    void* unknown0[51];
    int (*playShout)(Character*, int); 
};

struct CharacterDispatch__f36 {
    void* unknown0[98];
    
    bool (*playAnimation)(Character*, int anim, float speed, bool loop, int blendIn, int blendOut,
        AnimationEndCallback callback);
};

namespace glitch {
namespace core {
struct Matrix4 {
    float M[16];
    bool definitelyIdentity;  
};
}
}

namespace glitch {
namespace core {
template<class T, memory::E_MEMORY_HINT Hint> class SAllocator {
};
}
}

namespace std {
template<class T, class Allocator> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            GlitchFree(start);
    }

    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

struct AnimationDescriptor__f39 {
    int unknown0;
    int blender; 
};

struct LevelObjectDispatch__f40 {
    void* unknown0[23];
    vector3df (*getPosition)(LevelObject*); 
    void* unknown96[11];
    float (*getSpeed)(LevelObject*); 
    void* unknown144;
    float (*getSpeedLimit)(LevelObject*); 
};

struct CharacterDispatch__f40 {
    void* unknown0[11];
    void (*setVehicle)(Character*, LevelObject*); 
    void* unknown48[11];
    vector3df (*getPosition)(Character*); 
    void* unknown96[29];
    void (*setDrivingState)(Character*, int); 
    void* unknown216[14];
    bool (*isInCover)(Character*); 
};

struct LevelObjectDispatch__f41 {
    void* unknown0[23];
    vector3df (*getPosition)(LevelObject*); 
};

struct CharacterDispatch__f41 {
    void* unknown0[23];
    vector3df (*getPosition)(Character*); 
    void* unknown96[17];
    void (*onDestinationReached)(Character*); 
    void* unknown168[24];
    void (*setInVehicle)(Character*, int); 
    Vehicle* (*getVehicle)(Character*); 
    void* unknown272[19];
    void (*setCollidable)(Character*, int); 
};

struct CharacterDispatch__f42 {
    void* unknown0[23];
    vector3df (*getPosition)(const Character*); 
    void* unknown96[9];
    int (*getHealth)(Character*); 
    void* unknown136[33];
    LevelObject* (*getVehicle)(const Character*); 
};

struct CharacterDispatch__f43 {
    void* unknown0[23];
    vector3df (*getPosition)(Character*); 
    void* unknown96[2];
    vector3df (*getForward)(Character*); 
};

struct LevelObjectDispatch__f44 {
    void* unknown0[23];
    vector3df (*getPosition)(LevelObject*); 
    void* unknown96[2];
    vector3df (*getForward)(LevelObject*); 
};

struct CharacterDispatch__f44 {
    void* unknown0[23];
    vector3df (*getPosition)(Character*); 
};

struct LevelObjectDispatch__f45 {
    void* unknown0[23];
    vector3df (*getPosition)(LevelObject*); 
    void* unknown96[2];
    vector3df (*getForward)(LevelObject*); 
};

struct BoundingBox__f96 {
    unsigned char unknown0[0x8];
    float minZ;   // +8
    unsigned char unknown12[0x14 - 0xc];
    float maxZ;   // +20
};

struct SceneNodeDispatch__f96 {
    void* unknown0[14];
    const float* (*getAbsoluteTransformation)(glitch::scene::ISceneNode*); // +56
};

struct CharacterDispatch__f96 {
    void* unknown0[23];
    vector3df (*getPosition)(Character*);                          // +92
    const glitch::core::quaternion& (*getRotation)(Character*);    // +96
    void* unknown100[2];
    void (*setPosition)(Character*, const vector3df&);             // +108
    void* unknown112;
    void (*setRotation)(Character*, const glitch::core::quaternion&); // +116
    void* unknown120[9];
    const BoundingBox__f96* (*getBoundingBox)(Character*);         // +156
    void* unknown160[43];
    void (*leaveVehicle)(Character*, bool);                        // +332
};

struct CharacterDispatch__f45 {
    void* unknown0[67];
    LevelObject* (*getVehicle)(Character*); 
};

struct SceneNodeDispatch__f46 {
    void* unknown0[14];
    const matrix4& (*getRelativeTransformation)(SceneNode__f46*); 
    void (*setRelativeTransformation)(SceneNode__f46*, const matrix4&); 
    void* unknown64[30];
    void (*updateAbsolutePosition)(SceneNode__f46*, bool); 
};

class SceneNode__f46 {
public:
    const SceneNodeDispatch__f46* dispatch;
};

struct SceneNodeDispatch__f47 {
    void* unknown0[18];
    void (*setVisible)(SceneNode__f47*, bool); 
};

struct ObjectRegistryDispatch {
    void* unknown0[3];
    void (*remove)(ObjectRegistry*, Character*); 
};

struct ObjectRegistry {
    const ObjectRegistryDispatch* dispatch;
};

struct b2FilterData__f47 {
    unsigned short categoryBits;
    unsigned short maskBits;
    unsigned short groupIndex;
};

struct DriverView {
    unsigned char unknown0[0x584];
    unsigned int movementFlags;     
};

class ITimer__f50 {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual int getTime() const;      
};

class IrrlichtDevice {
public:
    unsigned char unknown0[32];
    ITimer__f50* timer;                    
};

struct BoundingBox {
    vector3df minEdge;
    vector3df maxEdge;
};

struct Wheel {
    unsigned char unknown0[12];
    vector3df position;
    unsigned char unknown18[12];
    float waterDepth;  // +0x24
};

struct CoverMarker { unsigned char unknown0[20]; bool active; };

struct CoverSlot { unsigned char unknown0[144]; CoverMarker* marker; };

struct CoverInfo { unsigned char unknown0[12]; CoverSlot* slot; };

class Camera {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual const Vector3& getAbsolutePosition() const; 
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual const Vector3& getTarget() const;           
};

class b2Vec2 {
public:
    b2Vec2(float x, float y) : x(x), y(y) {}
    b2Vec2() {}
    void SetZero() { x = 0.0f; y = 0.0f; }
    void Set(float x_, float y_) { x = x_; y = y_; }
    float x, y;  // +0x0 character-body
};

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
};

struct b2FilterData__f56 {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

class SavePositionInterface {
public:
    virtual void SavePosition();
};

class Timer {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual unsigned int getTime();            
};

struct ApplicationSubsystem {
    unsigned char unobserved0[32];
    Timer* timer;                              
};

struct Owner {
    unsigned char unobserved0[284];
    unsigned int flags; 
};

struct VehicleSeat {
    unsigned char unobserved0[292];
    bool exposed; 
};

class Toggle {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17();
    virtual void setVisible(bool visible); 
};

class Attachment {
public:
    unsigned char unobserved0[140];
    Toggle* toggle; 
};

template<class T> class GameVector {
public:
    ~GameVector()
    {
        if (start)
            CustomFree(start, 0);
    }

    unsigned int size() const { return finish - start; }
    const T& operator[](unsigned int n) const { return start[n]; }

    T* start;
    T* finish;
    T* endOfStorage;
};

struct AnimationDescriptor__f66 {
    int unknown0;
    int anim;
};

class Clock__f69 {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual int getTime();
};

struct GameTimers__f69 {
    unsigned char pad[0x20];
    Clock__f69* clock;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class FireEffect {
public:
    virtual void slot00(); virtual void slot01(); virtual void slot02(); virtual void slot03(); virtual void slot04(); virtual void slot05(); virtual void slot06(); virtual void slot07(); virtual void slot08(); virtual void slot09(); virtual void slot10(); virtual void slot11(); virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15(); virtual void slot16(); virtual void slot17();
    virtual void setActive(bool active);
    virtual void slot19(); virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23(); virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31(); virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35(); virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39(); virtual void slot40();
    virtual void setPosition(const glitch::core::vector3d<float>& position);
};

class Clock__f72 {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual unsigned int getTime();
};

struct GameTimers__f72 {
    unsigned char pad[0x20];
    Clock__f72* clock;
};

struct CoverSpot {
    unsigned char pad[20];
    bool occupied;
};

struct CoverLink {
    unsigned char pad[0x90];
    CoverSpot* spot;
};

struct CoverNode {
    unsigned char pad[12];
    CoverLink* link;
};

class Clock__f74 {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual unsigned int getTime();
};

struct GameTimers__f74 {
    unsigned char pad[0x20];
    Clock__f74* clock;
};

struct MotionState {
    unsigned char pad[64];
    int velocityX;
    int velocityY;
};

struct Controller {
    unsigned char pad[0x11c];
    unsigned int flags;
};

struct ChaseTarget {
    unsigned char pad[0x114];
    int chaser;
};

namespace glitch {
namespace core {
template <class T> struct list {
    struct Node {
        Node* next;
        Node* prev;
        T element;
    };
    Node* first;
};
}
}

class TimelineController {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void setTime(int time);
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7(); virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11(); virtual void slot12();
    virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void setLooping(bool loop);
    virtual void slot17();
    virtual void setSpeed(float speed);
    unsigned char pad[0x10 - 4];
    int m_startTime;
    int m_endTime;
};

class SceneNodeAnimator {
public:
    virtual void slot00(); virtual void slot01(); virtual void slot02(); virtual void slot03(); virtual void slot04(); virtual void slot05(); virtual void slot06(); virtual void slot07(); virtual void slot08(); virtual void slot09(); virtual void slot10(); virtual void slot11(); virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15(); virtual void slot16();
    virtual TimelineController* getTimelineController();
};

class SceneRoot__f84 {
public:
    virtual void slot00(); virtual void slot01(); virtual void slot02(); virtual void slot03(); virtual void slot04(); virtual void slot05(); virtual void slot06(); virtual void slot07(); virtual void slot08(); virtual void slot09(); virtual void slot10(); virtual void slot11(); virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15(); virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19(); virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual void addChild(glitch::scene::ISceneNode* node);
};

struct SceneHolder__f84 {
    int unknown0;
    SceneRoot__f84* root;
};

struct GameScene {
    unsigned char pad[0x1c];
    SceneHolder__f84* holder;
};

struct SceneRoot__f87 {
    int unknown0;
    glitch::scene::ISceneNode* node;
};

struct SceneHolder__f87 {
    unsigned char pad[0x1c];
    SceneRoot__f87* root;
};

namespace glitch {
namespace core {
template<class T> class position2d {
public:
    position2d() {}
    position2d(T x, T y) : X(x), Y(y) {}
    position2d(const position2d& other) : X(other.X), Y(other.Y) {}
    T X, Y;
};

template<class T> class line3d {
public:
    vector3d<T> start;
    vector3d<T> end;
};
}
namespace scene {
class ISceneCollisionManager {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual core::line3d<float> getRayFromScreenCoordinates(core::position2d<int> position, const Camera* camera);  // slot 5
};
}
}

struct SceneRoot__f92 {
    int unknown0;
    glitch::scene::ISceneNode* root; 
    int unknown8[9];
    glitch::scene::ISceneCollisionManager* collisionManager;  // +0x2c character-aim
};

struct SceneHolder__f92 {
    int unknown0[7];
    SceneRoot__f92* scene; 
};

namespace glitch {
namespace core {
class quaternion {
public:
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion& set(float x, float y, float z);
    quaternion& normalize();
    enum eRotationZ { ROTATION_Z };
    quaternion(eRotationZ, float z);
    quaternion(const CMatrix4<float>& matrix) { *this = matrix; }
    quaternion& operator=(const CMatrix4<float>& matrix);
    quaternion& operator=(const quaternion& other) { X = other.X; Y = other.Y; Z = other.Z; W = other.W; return *this; }
    quaternion& operator*=(const quaternion& other) { return *this = other * *this; }
    quaternion operator*(const quaternion& other) const;
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion& fromAngleAxis(float angle, const vector3d<float>& axis);
    vector3d<float> operator*(const vector3d<float>& v) const;
    quaternion& rotationFromTo(const vector3d<float>& from, const vector3d<float>& to);
    void toEulerDegree(vector3d<float>& euler) const;
    float X, Y, Z, W;  // +0x0 character-misc
};
}
}

namespace glitch {
namespace os {
class Randomizer {
public:
    static int rand();
};
}
}

class PhysicAttributes {
public:
    float GetHeight(const glitch::core::vector3d<float>& position, float height, int, bool);
    void Init(unsigned short room, unsigned short triangle, const glitch::core::vector3d<float>& position);
    static glitch::core::vector3d<float> GetRandomDestination(unsigned short triangle,
        unsigned short& newTriangle, const glitch::core::vector3d<float>& position, float minRadius,
        float maxRadius);
    static int MATERIAL_TYPE_WATER;
    static int MATERIAL_TYPE_DEATH_WATER;
    static b2World* s_world;
    void SetPhysicInfo(const PhysicAttributes& other, int, int);
    void ResetPlaneGrounds();
    void ClearBroadPhasePairs();
    ~PhysicAttributes();
    PhysicAttributes(int type, b2Body* body, bool owned);
    int getIndex() const { return index; }
    glitch::core::vector3d<float> GetNextRandomPos(int a, int b, glitch::core::vector3d<float> origin);
    void ResetPhysicInfo();
    int index;  // +0x0 character-init-physic
    unsigned char _g8[0x4];
    float groundHeight;  // +0x8 character-state
    unsigned char _g30[0x24];
    PlaneGround* planes;  // +0x30 character-misc
    int planeCount;  // +0x34 character-misc
    unsigned char _end[0x20];
};

class LevelObject {
public:
    static signed char s_type[];
    int getType() const { return s_type[typeIndex]; }  // inferred helper
    static unsigned char s_nodePoolID[];
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);  // slot 0
    virtual void dropSceneNode();  // slot 1
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);  // slot 2
    LevelObject();
    virtual ~LevelObject();  // slot 3
    virtual void aiSetSource(LevelObject*);  // slot 5
    virtual LevelObject* aiGetSource() const;  // slot 6
    virtual void aiSetDestination(LevelObject*);  // slot 7
    virtual LevelObject* aiGetDestination() const;  // slot 8
    virtual void aiSetTarget(LevelObject*);  // slot 9
    virtual LevelObject* aiGetTarget() const;  // slot 10
    virtual void aiSetVehicle(LevelObject*);  // slot 11
    virtual LevelObject* aiGetVehicle() const;  // slot 12
    virtual int getProperty(int) const;  // slot 13
    virtual void setProperty(int, int);  // slot 14
    virtual int getTargetingOffset() const;  // slot 15
    virtual void WarmUp();  // slot 16
    virtual void OnSpawn();  // slot 17
    virtual void OnDespawn();  // slot 18
    virtual void setSpawnType(int);  // slot 19
    virtual int getSpawnType();  // slot 20
    virtual unsigned short GetMatID() const;  // slot 21
    virtual unsigned short GetTriID() const;  // slot 22
    virtual glitch::core::vector3d<float> GetPosition() const;  // slot 23
    virtual const glitch::core::quaternion& GetRotation() const;  // slot 24
    virtual CameraVector GetRight() const;  // slot 25
    virtual CameraVector GetFront() const;  // slot 26
    virtual void SetPosition(glitch::core::vector3d<float> const&);  // slot 27
    virtual void SetRotation(glitch::core::vector3d<float> const&);  // slot 28
    virtual void SetRotation(glitch::core::quaternion const&);  // slot 29
    virtual void moveTo(LevelObject*);  // slot 30
    virtual b2Body* getBody() const;  // slot 31
    virtual int getMaxHealth() const;  // slot 32
    virtual int getHealth() const;  // slot 33
    virtual bool isDead() const;  // slot 34
    virtual float getSpeed() const;  // slot 35
    virtual glitch::core::vector3d<float> getLinearVelocity() const;  // slot 36
    virtual float getHeight() const;  // slot 37
    virtual void* getSkinMesh();  // slot 38
    virtual const void* getBoundingBox();  // slot 39
    virtual void Update(int);  // slot 40
    virtual void Stop();  // slot 41
    virtual void enable();  // slot 42
    virtual void disable();  // slot 43
    virtual void init();  // slot 44
    virtual void clean();  // slot 45
    virtual bool applyDamage(int, int, LevelObject*);  // slot 46
    virtual void setAnimation(int, int, bool, int, bool);  // slot 47
    virtual void setAnimation(int, float, bool, int, int);  // slot 48
    virtual void setNextAnimation(int, int, bool, int, bool);  // slot 49
    virtual void debug(glitch::video::IVideoDriver*);  // slot 50
    virtual void playSFX(int);  // slot 51
    void slot00__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[0])(const_cast<LevelObject*>(this)); }  // slot 0, character-start-driving
    void slot00__f82() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[0])(const_cast<LevelObject*>(this)); }  // slot 0, character-drive
    void slot0__f22() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[0])(const_cast<LevelObject*>(this)); }  // slot 0, character-collisions-splash-kick
    void slot00__f84() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[0])(const_cast<LevelObject*>(this)); }  // slot 0, character-show-fire-splash
    void unknown0__f91() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[0])(const_cast<LevelObject*>(this)); }  // slot 0, character-orient-towards
    void unknown0__f92() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[0])(const_cast<LevelObject*>(this)); }  // slot 0, character-reparent-to-world
    void slot01__f79() { const_cast<LevelObject*>(this)->dropSceneNode(); }  // slot 1, character-start-driving
    void slot01__f82() { const_cast<LevelObject*>(this)->dropSceneNode(); }  // slot 1, character-drive
    void release() { const_cast<LevelObject*>(this)->dropSceneNode(); }  // slot 1, character-on-despawn
    void slot1__f22() { const_cast<LevelObject*>(this)->dropSceneNode(); }  // slot 1, character-collisions-splash-kick
    void slot01__f84() { const_cast<LevelObject*>(this)->dropSceneNode(); }  // slot 1, character-show-fire-splash
    void unknown1__f91() { const_cast<LevelObject*>(this)->dropSceneNode(); }  // slot 1, character-orient-towards
    void unknown1__f92() { const_cast<LevelObject*>(this)->dropSceneNode(); }  // slot 1, character-reparent-to-world
    void slot02__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[2])(const_cast<LevelObject*>(this)); }  // slot 2, character-start-driving
    void slot02__f82() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[2])(const_cast<LevelObject*>(this)); }  // slot 2, character-drive
    void slot2__f22() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[2])(const_cast<LevelObject*>(this)); }  // slot 2, character-collisions-splash-kick
    void slot02__f84() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[2])(const_cast<LevelObject*>(this)); }  // slot 2, character-show-fire-splash
    void unknown2__f91() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[2])(const_cast<LevelObject*>(this)); }  // slot 2, character-orient-towards
    void unknown2__f92() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[2])(const_cast<LevelObject*>(this)); }  // slot 2, character-reparent-to-world
    void slot03__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[3])(const_cast<LevelObject*>(this)); }  // slot 3, character-start-driving
    void slot03__f82() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[3])(const_cast<LevelObject*>(this)); }  // slot 3, character-drive
    void slot3__f22() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[3])(const_cast<LevelObject*>(this)); }  // slot 3, character-collisions-splash-kick
    void slot03__f84() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[3])(const_cast<LevelObject*>(this)); }  // slot 3, character-show-fire-splash
    void unknown3__f91() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[3])(const_cast<LevelObject*>(this)); }  // slot 3, character-orient-towards
    void unknown3__f92() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[3])(const_cast<LevelObject*>(this)); }  // slot 3, character-reparent-to-world
    void slot05__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[5])(const_cast<LevelObject*>(this)); }  // slot 5, character-start-driving
    void slot05__f82() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[5])(const_cast<LevelObject*>(this)); }  // slot 5, character-drive
    void slot5__f22() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[5])(const_cast<LevelObject*>(this)); }  // slot 5, character-collisions-splash-kick
    void slot05__f84() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[5])(const_cast<LevelObject*>(this)); }  // slot 5, character-show-fire-splash
    void unknown5__f91() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[5])(const_cast<LevelObject*>(this)); }  // slot 5, character-orient-towards
    void unknown5__f92() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[5])(const_cast<LevelObject*>(this)); }  // slot 5, character-reparent-to-world
    void slot06__f79() { const_cast<LevelObject*>(this)->aiGetSource(); }  // slot 6, character-start-driving
    void slot06__f82() { const_cast<LevelObject*>(this)->aiGetSource(); }  // slot 6, character-drive
    void slot6__f22() { const_cast<LevelObject*>(this)->aiGetSource(); }  // slot 6, character-collisions-splash-kick
    void slot06__f84() { const_cast<LevelObject*>(this)->aiGetSource(); }  // slot 6, character-show-fire-splash
    void unknown6__f91() { const_cast<LevelObject*>(this)->aiGetSource(); }  // slot 6, character-orient-towards
    void unknown6__f92() { const_cast<LevelObject*>(this)->aiGetSource(); }  // slot 6, character-reparent-to-world
    void slot07__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[7])(const_cast<LevelObject*>(this)); }  // slot 7, character-start-driving
    void slot07__f82() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[7])(const_cast<LevelObject*>(this)); }  // slot 7, character-drive
    void slot7__f22() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[7])(const_cast<LevelObject*>(this)); }  // slot 7, character-collisions-splash-kick
    void setControlled(int value) { const_cast<LevelObject*>(this)->aiSetDestination((LevelObject*)(value)); }  // slot 7, character-init-as-passenger
    void slot07__f84() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[7])(const_cast<LevelObject*>(this)); }  // slot 7, character-show-fire-splash
    void unknown7__f91() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[7])(const_cast<LevelObject*>(this)); }  // slot 7, character-orient-towards
    void unknown7__f92() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[7])(const_cast<LevelObject*>(this)); }  // slot 7, character-reparent-to-world
    LevelObject* getAIDestination() { return const_cast<LevelObject*>(this)->aiGetDestination(); }  // slot 8, character-check-destination
    void slot08__f79() { const_cast<LevelObject*>(this)->aiGetDestination(); }  // slot 8, character-start-driving
    void slot08__f82() { const_cast<LevelObject*>(this)->aiGetDestination(); }  // slot 8, character-drive
    void slot8__f22() { const_cast<LevelObject*>(this)->aiGetDestination(); }  // slot 8, character-collisions-splash-kick
    void slot08__f84() { const_cast<LevelObject*>(this)->aiGetDestination(); }  // slot 8, character-show-fire-splash
    void unknown8__f91() { const_cast<LevelObject*>(this)->aiGetDestination(); }  // slot 8, character-orient-towards
    void unknown8__f92() { const_cast<LevelObject*>(this)->aiGetDestination(); }  // slot 8, character-reparent-to-world
    void slot09__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[9])(const_cast<LevelObject*>(this)); }  // slot 9, character-start-driving
    void slot09__f82() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[9])(const_cast<LevelObject*>(this)); }  // slot 9, character-drive
    void slot9__f22() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[9])(const_cast<LevelObject*>(this)); }  // slot 9, character-collisions-splash-kick
    void setAttacker(LevelObject* attacker) { const_cast<LevelObject*>(this)->aiSetTarget(attacker); }  // slot 9, character-finish-thrown-out
    void slot09__f84() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[9])(const_cast<LevelObject*>(this)); }  // slot 9, character-show-fire-splash
    void unknown9__f91() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[9])(const_cast<LevelObject*>(this)); }  // slot 9, character-orient-towards
    void unknown9__f92() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[9])(const_cast<LevelObject*>(this)); }  // slot 9, character-reparent-to-world
    void slot10__f79() { const_cast<LevelObject*>(this)->aiGetTarget(); }  // slot 10, character-start-driving
    void slot10__f82() { const_cast<LevelObject*>(this)->aiGetTarget(); }  // slot 10, character-drive
    void slot10__f88() { const_cast<LevelObject*>(this)->aiGetTarget(); }  // slot 10, character-on-despawn
    void slot10__f22() { const_cast<LevelObject*>(this)->aiGetTarget(); }  // slot 10, character-collisions-splash-kick
    LevelObject* getAttacker() { return const_cast<LevelObject*>(this)->aiGetTarget(); }  // slot 10, character-finish-thrown-out
    void slot10__f84() { const_cast<LevelObject*>(this)->aiGetTarget(); }  // slot 10, character-show-fire-splash
    void unknown10__f91() { const_cast<LevelObject*>(this)->aiGetTarget(); }  // slot 10, character-orient-towards
    void unknown10__f92() { const_cast<LevelObject*>(this)->aiGetTarget(); }  // slot 10, character-reparent-to-world
    void slot11__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<LevelObject*>(this)); }  // slot 11, character-start-driving
    void slot11__f82() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<LevelObject*>(this)); }  // slot 11, character-drive
    void slot11__f88() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<LevelObject*>(this)); }  // slot 11, character-on-despawn
    void slot11__f22() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<LevelObject*>(this)); }  // slot 11, character-collisions-splash-kick
    void slot11__f81() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<LevelObject*>(this)); }  // slot 11, character-finish-thrown-out
    void slot11__f84() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<LevelObject*>(this)); }  // slot 11, character-show-fire-splash
    void unknown11__f91() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<LevelObject*>(this)); }  // slot 11, character-orient-towards
    void unknown11__f92() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[11])(const_cast<LevelObject*>(this)); }  // slot 11, character-reparent-to-world
    void slot12__f79() { const_cast<LevelObject*>(this)->aiGetVehicle(); }  // slot 12, character-start-driving
    void slot12__f82() { const_cast<LevelObject*>(this)->aiGetVehicle(); }  // slot 12, character-drive
    void slot12__f88() { const_cast<LevelObject*>(this)->aiGetVehicle(); }  // slot 12, character-on-despawn
    void slot12__f22() { const_cast<LevelObject*>(this)->aiGetVehicle(); }  // slot 12, character-collisions-splash-kick
    void slot12__f81() { const_cast<LevelObject*>(this)->aiGetVehicle(); }  // slot 12, character-finish-thrown-out
    void slot12__f84() { const_cast<LevelObject*>(this)->aiGetVehicle(); }  // slot 12, character-show-fire-splash
    void unknown12__f91() { const_cast<LevelObject*>(this)->aiGetVehicle(); }  // slot 12, character-orient-towards
    void unknown12__f92() { const_cast<LevelObject*>(this)->aiGetVehicle(); }  // slot 12, character-reparent-to-world
    void slot13__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[13])(const_cast<LevelObject*>(this)); }  // slot 13, character-start-driving
    void slot13__f82() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[13])(const_cast<LevelObject*>(this)); }  // slot 13, character-drive
    void slot13__f88() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[13])(const_cast<LevelObject*>(this)); }  // slot 13, character-on-despawn
    void slot13__f22() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[13])(const_cast<LevelObject*>(this)); }  // slot 13, character-collisions-splash-kick
    void slot13__f81() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[13])(const_cast<LevelObject*>(this)); }  // slot 13, character-finish-thrown-out
    void slot13__f84() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[13])(const_cast<LevelObject*>(this)); }  // slot 13, character-show-fire-splash
    void unknown13__f91() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[13])(const_cast<LevelObject*>(this)); }  // slot 13, character-orient-towards
    void unknown13__f92() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[13])(const_cast<LevelObject*>(this)); }  // slot 13, character-reparent-to-world
    void slot14__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[14])(const_cast<LevelObject*>(this)); }  // slot 14, character-start-driving
    void slot14__f82() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[14])(const_cast<LevelObject*>(this)); }  // slot 14, character-drive
    void slot14__f88() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[14])(const_cast<LevelObject*>(this)); }  // slot 14, character-on-despawn
    void slot14__f22() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[14])(const_cast<LevelObject*>(this)); }  // slot 14, character-collisions-splash-kick
    void slot14__f81() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[14])(const_cast<LevelObject*>(this)); }  // slot 14, character-finish-thrown-out
    void slot14__f84() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[14])(const_cast<LevelObject*>(this)); }  // slot 14, character-show-fire-splash
    void unknown14__f91() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[14])(const_cast<LevelObject*>(this)); }  // slot 14, character-orient-towards
    void slot15__f79() { const_cast<LevelObject*>(this)->getTargetingOffset(); }  // slot 15, character-start-driving
    void slot15__f82() { const_cast<LevelObject*>(this)->getTargetingOffset(); }  // slot 15, character-drive
    void slot15__f88() { const_cast<LevelObject*>(this)->getTargetingOffset(); }  // slot 15, character-on-despawn
    void slot15__f22() { const_cast<LevelObject*>(this)->getTargetingOffset(); }  // slot 15, character-collisions-splash-kick
    void slot15__f81() { const_cast<LevelObject*>(this)->getTargetingOffset(); }  // slot 15, character-finish-thrown-out
    void slot15__f84() { const_cast<LevelObject*>(this)->getTargetingOffset(); }  // slot 15, character-show-fire-splash
    void unknown15__f91() { const_cast<LevelObject*>(this)->getTargetingOffset(); }  // slot 15, character-orient-towards
    void unknown15__f92() { const_cast<LevelObject*>(this)->getTargetingOffset(); }  // slot 15, character-reparent-to-world
    void slot16__f79() { const_cast<LevelObject*>(this)->WarmUp(); }  // slot 16, character-start-driving
    void slot16__f82() { const_cast<LevelObject*>(this)->WarmUp(); }  // slot 16, character-drive
    void slot16__f88() { const_cast<LevelObject*>(this)->WarmUp(); }  // slot 16, character-on-despawn
    void slot16__f22() { const_cast<LevelObject*>(this)->WarmUp(); }  // slot 16, character-collisions-splash-kick
    void slot16__f81() { const_cast<LevelObject*>(this)->WarmUp(); }  // slot 16, character-finish-thrown-out
    void slot16__f84() { const_cast<LevelObject*>(this)->WarmUp(); }  // slot 16, character-show-fire-splash
    void unknown16__f91() { const_cast<LevelObject*>(this)->WarmUp(); }  // slot 16, character-orient-towards
    void unknown16__f92() { const_cast<LevelObject*>(this)->WarmUp(); }  // slot 16, character-reparent-to-world
    void slot17__f79() { const_cast<LevelObject*>(this)->OnSpawn(); }  // slot 17, character-start-driving
    void slot17__f82() { const_cast<LevelObject*>(this)->OnSpawn(); }  // slot 17, character-drive
    void slot17__f88() { const_cast<LevelObject*>(this)->OnSpawn(); }  // slot 17, character-on-despawn
    void slot17__f22() { const_cast<LevelObject*>(this)->OnSpawn(); }  // slot 17, character-collisions-splash-kick
    void slot17__f81() { const_cast<LevelObject*>(this)->OnSpawn(); }  // slot 17, character-finish-thrown-out
    void slot17__f84() { const_cast<LevelObject*>(this)->OnSpawn(); }  // slot 17, character-show-fire-splash
    void unknown17__f91() { const_cast<LevelObject*>(this)->OnSpawn(); }  // slot 17, character-orient-towards
    void slot18__f82() { const_cast<LevelObject*>(this)->OnDespawn(); }  // slot 18, character-drive
    void slot18__f81() { const_cast<LevelObject*>(this)->OnDespawn(); }  // slot 18, character-finish-thrown-out
    void unknown18__f91() { const_cast<LevelObject*>(this)->OnDespawn(); }  // slot 18, character-orient-towards
    void unknown18__f92() { const_cast<LevelObject*>(this)->OnDespawn(); }  // slot 18, character-reparent-to-world
    void slot19__f82() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[19])(const_cast<LevelObject*>(this)); }  // slot 19, character-drive
    void slot19__f22() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[19])(const_cast<LevelObject*>(this)); }  // slot 19, character-collisions-splash-kick
    void slot19__f81() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[19])(const_cast<LevelObject*>(this)); }  // slot 19, character-finish-thrown-out
    void slot19__f84() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[19])(const_cast<LevelObject*>(this)); }  // slot 19, character-show-fire-splash
    void unknown19__f91() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[19])(const_cast<LevelObject*>(this)); }  // slot 19, character-orient-towards
    void unknown19__f92() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[19])(const_cast<LevelObject*>(this)); }  // slot 19, character-reparent-to-world
    void slot20__f82() { const_cast<LevelObject*>(this)->getSpawnType(); }  // slot 20, character-drive
    void slot20__f22() { const_cast<LevelObject*>(this)->getSpawnType(); }  // slot 20, character-collisions-splash-kick
    void slot20__f81() { const_cast<LevelObject*>(this)->getSpawnType(); }  // slot 20, character-finish-thrown-out
    void slot20__f84() { const_cast<LevelObject*>(this)->getSpawnType(); }  // slot 20, character-show-fire-splash
    void unknown20__f91() { const_cast<LevelObject*>(this)->getSpawnType(); }  // slot 20, character-orient-towards
    void unknown20__f92() { const_cast<LevelObject*>(this)->getSpawnType(); }  // slot 20, character-reparent-to-world
    void slot21__f82() { const_cast<LevelObject*>(this)->GetMatID(); }  // slot 21, character-drive
    void slot21__f22() { const_cast<LevelObject*>(this)->GetMatID(); }  // slot 21, character-collisions-splash-kick
    void slot21__f81() { const_cast<LevelObject*>(this)->GetMatID(); }  // slot 21, character-finish-thrown-out
    void slot21__f84() { const_cast<LevelObject*>(this)->GetMatID(); }  // slot 21, character-show-fire-splash
    void unknown21__f91() { const_cast<LevelObject*>(this)->GetMatID(); }  // slot 21, character-orient-towards
    void unknown21__f92() { const_cast<LevelObject*>(this)->GetMatID(); }  // slot 21, character-reparent-to-world
    void slot22__f82() { const_cast<LevelObject*>(this)->GetTriID(); }  // slot 22, character-drive
    void slot22__f22() { const_cast<LevelObject*>(this)->GetTriID(); }  // slot 22, character-collisions-splash-kick
    void slot22__f81() { const_cast<LevelObject*>(this)->GetTriID(); }  // slot 22, character-finish-thrown-out
    void slot22__f84() { const_cast<LevelObject*>(this)->GetTriID(); }  // slot 22, character-show-fire-splash
    void unknown22__f91() { const_cast<LevelObject*>(this)->GetTriID(); }  // slot 22, character-orient-towards
    void unknown22__f92() { const_cast<LevelObject*>(this)->GetTriID(); }  // slot 22, character-reparent-to-world
    Vector3__f25 getPosition__f25() const { return reinterpret_cast<Vector3__f25 (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[23])(const_cast<LevelObject*>(this)); }  // slot 23, character-shoot
    glitch::core::vector3d<float> getPosition__f71() const { return const_cast<LevelObject*>(this)->GetPosition(); }  // slot 23, character-set-random-destination
    void slot23__f82() { const_cast<LevelObject*>(this)->GetPosition(); }  // slot 23, character-drive
    glitch::core::vector3d<float> getPosition__f89() const { return const_cast<LevelObject*>(this)->GetPosition(); }  // slot 23, character-set-position
    glitch::core::vector3d<float> getPosition__f72() const { return const_cast<LevelObject*>(this)->GetPosition(); }  // slot 23, character-fire-update
    glitch::core::vector3d<float> getPosition__f77() const { return const_cast<LevelObject*>(this)->GetPosition(); }  // slot 23, character-climb
    void slot23__f81() { const_cast<LevelObject*>(this)->GetPosition(); }  // slot 23, character-finish-thrown-out
    glitch::core::vector3d<float> getPosition__f83() const { return const_cast<LevelObject*>(this)->GetPosition(); }  // slot 23, character-is-progressing
    glitch::core::vector3d<float> getPosition__f84() const { return const_cast<LevelObject*>(this)->GetPosition(); }  // slot 23, character-show-fire-splash
    void unknown23__f91() { const_cast<LevelObject*>(this)->GetPosition(); }  // slot 23, character-orient-towards
    glitch::core::vector3d<float> getPosition__f92() const { return const_cast<LevelObject*>(this)->GetPosition(); }  // slot 23, character-reparent-to-world
    void slot24__f82() { const_cast<LevelObject*>(this)->GetRotation(); }  // slot 24, character-drive
    void slot24__f81() { const_cast<LevelObject*>(this)->GetRotation(); }  // slot 24, character-finish-thrown-out
    void unknown24__f91() { const_cast<LevelObject*>(this)->GetRotation(); }  // slot 24, character-orient-towards
    void unknown24__f92() { const_cast<LevelObject*>(this)->GetRotation(); }  // slot 24, character-reparent-to-world
    void slot25__f82() { const_cast<LevelObject*>(this)->GetRight(); }  // slot 25, character-drive
    void slot25__f81() { const_cast<LevelObject*>(this)->GetRight(); }  // slot 25, character-finish-thrown-out
    glitch::core::vector3d<float> getForward() const { return reinterpret_cast<glitch::core::vector3d<float> (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[25])(const_cast<LevelObject*>(this)); }  // slot 25, character-orient-towards
    void unknown25__f92() { const_cast<LevelObject*>(this)->GetRight(); }  // slot 25, character-reparent-to-world
    void slot26__f82() { const_cast<LevelObject*>(this)->GetFront(); }  // slot 26, character-drive
    void slot26__f81() { const_cast<LevelObject*>(this)->GetFront(); }  // slot 26, character-finish-thrown-out
    void unknown26__f92() { const_cast<LevelObject*>(this)->GetFront(); }  // slot 26, character-reparent-to-world
    void slot27__f82() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[27])(const_cast<LevelObject*>(this)); }  // slot 27, character-drive
    void slot27__f81() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[27])(const_cast<LevelObject*>(this)); }  // slot 27, character-finish-thrown-out
    void unknown27__f92() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[27])(const_cast<LevelObject*>(this)); }  // slot 27, character-reparent-to-world
    void slot28__f82() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[28])(const_cast<LevelObject*>(this)); }  // slot 28, character-drive
    void slot28__f81() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[28])(const_cast<LevelObject*>(this)); }  // slot 28, character-finish-thrown-out
    void unknown28__f92() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[28])(const_cast<LevelObject*>(this)); }  // slot 28, character-reparent-to-world
    void slot29__f82() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[29])(const_cast<LevelObject*>(this)); }  // slot 29, character-drive
    void slot29__f81() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[29])(const_cast<LevelObject*>(this)); }  // slot 29, character-finish-thrown-out
    void unknown29__f92() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[29])(const_cast<LevelObject*>(this)); }  // slot 29, character-reparent-to-world
    void slot30__f82() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[30])(const_cast<LevelObject*>(this)); }  // slot 30, character-drive
    void slot30__f81() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[30])(const_cast<LevelObject*>(this)); }  // slot 30, character-finish-thrown-out
    void unknown30__f92() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[30])(const_cast<LevelObject*>(this)); }  // slot 30, character-reparent-to-world
    bool canBeDriven() { return reinterpret_cast<bool (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[31])(const_cast<LevelObject*>(this)); }  // slot 31, character-drive
    MotionState* getMotionState() { return (MotionState*)(const_cast<LevelObject*>(this)->getBody()); }  // slot 31, character-move-to-vehicle
    void slot31__f81() { const_cast<LevelObject*>(this)->getBody(); }  // slot 31, character-finish-thrown-out
    void slot31__f82() { const_cast<LevelObject*>(this)->getBody(); }  // slot 31, character-drive
    void slot32__f81() { const_cast<LevelObject*>(this)->getMaxHealth(); }  // slot 32, character-finish-thrown-out
    void slot32__f82() { const_cast<LevelObject*>(this)->getMaxHealth(); }  // slot 32, character-drive
    void slot33__f81() { const_cast<LevelObject*>(this)->getHealth(); }  // slot 33, character-finish-thrown-out
    void slot33__f82() { const_cast<LevelObject*>(this)->getHealth(); }  // slot 33, character-drive
    void slot34__f81() { const_cast<LevelObject*>(this)->isDead(); }  // slot 34, character-finish-thrown-out
    void slot34__f82() { const_cast<LevelObject*>(this)->isDead(); }  // slot 34, character-drive
    void slot35__f81() { const_cast<LevelObject*>(this)->getSpeed(); }  // slot 35, character-finish-thrown-out
    void slot35__f82() { const_cast<LevelObject*>(this)->getSpeed(); }  // slot 35, character-drive
    float slot37__f57() { return const_cast<LevelObject*>(this)->getHeight(); }  // slot 37, character-debug
    void onStopped() { const_cast<LevelObject*>(this)->Stop(); }  // slot 41, character-slow-to-stop
    void resetState() { const_cast<LevelObject*>(this)->clean(); }  // slot 45, character-on-despawn
    void setWeaponState(int a, int b, int c) { const_cast<LevelObject*>(this)->applyDamage(a, b, (LevelObject*)(c)); }  // slot 46, character-fire-update
    void playSound(int sound) { const_cast<LevelObject*>(this)->playSFX(sound); }  // slot 51, character-eject-from-vehicle
    void slot51__f62(int sound) { const_cast<LevelObject*>(this)->playSFX(sound); }  // slot 51, character-die
    void setMeleeState(int state) { const_cast<LevelObject*>(this)->playSFX(state); }  // slot 51, character-melee-animation-end
    void slot52__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[52])(const_cast<LevelObject*>(this)); }  // slot 52, character-start-driving
    void slot53__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[53])(const_cast<LevelObject*>(this)); }  // slot 53, character-start-driving
    void slot54__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[54])(const_cast<LevelObject*>(this)); }  // slot 54, character-start-driving
    void slot55__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[55])(const_cast<LevelObject*>(this)); }  // slot 55, character-start-driving
    void slot56__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[56])(const_cast<LevelObject*>(this)); }  // slot 56, character-start-driving
    void slot57__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[57])(const_cast<LevelObject*>(this)); }  // slot 57, character-start-driving
    void slot58__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[58])(const_cast<LevelObject*>(this)); }  // slot 58, character-start-driving
    void slot59__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[59])(const_cast<LevelObject*>(this)); }  // slot 59, character-start-driving
    void slot60__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[60])(const_cast<LevelObject*>(this)); }  // slot 60, character-start-driving
    void onDriverLeft() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[61])(const_cast<LevelObject*>(this)); }  // slot 61, character-eject-from-vehicle
    void slot61__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[61])(const_cast<LevelObject*>(this)); }  // slot 61, character-start-driving
    void slot62__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[62])(const_cast<LevelObject*>(this)); }  // slot 62, character-start-driving
    void slot63__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[63])(const_cast<LevelObject*>(this)); }  // slot 63, character-start-driving
    void slot64__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[64])(const_cast<LevelObject*>(this)); }  // slot 64, character-start-driving
    void slot65__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[65])(const_cast<LevelObject*>(this)); }  // slot 65, character-start-driving
    void slot66__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[66])(const_cast<LevelObject*>(this)); }  // slot 66, character-start-driving
    void setVehicle(Vehicle* vehicle) { return reinterpret_cast<void (*)(LevelObject*, Vehicle*)>((*reinterpret_cast<void* const* const*>(this))[66])(const_cast<LevelObject*>(this), vehicle); }  // slot 66, character-on-despawn
    Vehicle* getVehicle__f51() { return reinterpret_cast<Vehicle* (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[67])(const_cast<LevelObject*>(this)); }  // slot 67, character-lower-weapon
    bool getVehicle__f55() { return reinterpret_cast<bool (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[67])(const_cast<LevelObject*>(this)); }  // slot 67, character-check-destination
    VehicleSeat* slot67__f62() { return reinterpret_cast<VehicleSeat* (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[67])(const_cast<LevelObject*>(this)); }  // slot 67, character-die
    LevelObject* getVehicle__f71() { return reinterpret_cast<LevelObject* (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[67])(const_cast<LevelObject*>(this)); }  // slot 67, character-set-random-destination
    void slot67__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[67])(const_cast<LevelObject*>(this)); }  // slot 67, character-start-driving
    Vehicle* getVehicle__f88() { return reinterpret_cast<Vehicle* (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[67])(const_cast<LevelObject*>(this)); }  // slot 67, character-on-despawn
    bool slot68__f58() { return reinterpret_cast<bool (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[68])(const_cast<LevelObject*>(this)); }  // slot 68, character-update-camera-offset
    bool slot68__f61() { return reinterpret_cast<bool (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[68])(const_cast<LevelObject*>(this)); }  // slot 68, character-change-weapon
    void slot68__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[68])(const_cast<LevelObject*>(this)); }  // slot 68, character-start-driving
    void slot69__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[69])(const_cast<LevelObject*>(this)); }  // slot 69, character-start-driving
    void slot70__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[70])(const_cast<LevelObject*>(this)); }  // slot 70, character-start-driving
    void slot71__f62() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[71])(const_cast<LevelObject*>(this)); }  // slot 71, character-die
    void slot71__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[71])(const_cast<LevelObject*>(this)); }  // slot 71, character-start-driving
    void slot72__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[72])(const_cast<LevelObject*>(this)); }  // slot 72, character-start-driving
    void slot73__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[73])(const_cast<LevelObject*>(this)); }  // slot 73, character-start-driving
    void slot74__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[74])(const_cast<LevelObject*>(this)); }  // slot 74, character-start-driving
    void slot75__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[75])(const_cast<LevelObject*>(this)); }  // slot 75, character-start-driving
    void slot76__f79() { return reinterpret_cast<void (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[76])(const_cast<LevelObject*>(this)); }  // slot 76, character-start-driving
    bool isHighlighted() { return reinterpret_cast<bool (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[77])(const_cast<LevelObject*>(this)); }  // slot 77, character-start-driving
    Weapon* getCurrentWeapon() { return reinterpret_cast<Weapon* (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[79])(const_cast<LevelObject*>(this)); }  // slot 79, character-change-weapon
    WeaponInfos* getWeaponInfos__f90() { return reinterpret_cast<WeaponInfos* (*)(LevelObject*)>((*reinterpret_cast<void* const* const*>(this))[80])(const_cast<LevelObject*>(this)); }  // slot 80, character-set-weapon
    void slot98__f62(int animation, float speed, bool flag, int layer, int priority, int extra) { return reinterpret_cast<void (*)(LevelObject*, int, float, bool, int, int, int)>((*reinterpret_cast<void* const* const*>(this))[98])(const_cast<LevelObject*>(this), animation, speed, flag, layer, priority, extra); }  // slot 98, character-die
    bool isEnabled() const;
    bool isVisible() const { return sceneNode__f11 && (sceneNode__f11->flags & 1); }
    bool isActive() const { return isVisible() && (!m_body || (objectFlags & 0x800)); }
    const CharacterDispatch__f8* dispatch__f8() const { return *reinterpret_cast<const CharacterDispatch__f8* const*>(this); }
    const LevelObjectDispatch__f13* dispatch__f13() const { return *reinterpret_cast<const LevelObjectDispatch__f13* const*>(this); }
    const LevelObjectDispatch__f15* dispatch__f15() const { return *reinterpret_cast<const LevelObjectDispatch__f15* const*>(this); }
    const void* levelObjectDispatch__f18() const { return *reinterpret_cast<const void* const*>(this); }
    const LevelObjectDispatch__f28* dispatch__f28() const { return *reinterpret_cast<const LevelObjectDispatch__f28* const*>(this); }
    const LevelObjectDispatch__f33* dispatch__f33() const { return *reinterpret_cast<const LevelObjectDispatch__f33* const*>(this); }
    void Load(const Structs::GameObjectBasic& basic, glitch::collada::CColladaFactory* factory);
    const void* dispatch__f38() const { return *reinterpret_cast<const void* const*>(this); }
    const LevelObjectDispatch__f40* dispatch__f40() const { return *reinterpret_cast<const LevelObjectDispatch__f40* const*>(this); }
    const LevelObjectDispatch__f41* dispatch__f41() const { return *reinterpret_cast<const LevelObjectDispatch__f41* const*>(this); }
    const LevelObjectDispatch__f44* dispatch__f44() const { return *reinterpret_cast<const LevelObjectDispatch__f44* const*>(this); }
    const LevelObjectDispatch__f45* dispatch__f45() const { return *reinterpret_cast<const LevelObjectDispatch__f45* const*>(this); }
    bool canSeeLevelObject(LevelObject* object, Vector3& hit);
    bool TestRay(const Vector3& from, const Vector3& to, bool a, bool b, bool c,
                     Vector3* hit, Vector3* normal, b2Shape** shape, Vector3* lastFree);
    int GetMetatype();
    void showHighlight(int colour);
    union {
        struct { unsigned short flags; };  // +0x4 character-visibility
        struct { unsigned short m_flags; };  // +0x4 character-on-despawn
        struct { unsigned short objectFlags; };  // +0x4 character-trivial
        struct { unsigned char _pz4[0x4]; };
    };
    unsigned char _gc[0x4];
    LevelObject* next;  // +0xc character-scene-objects-and-ai
    union {
        struct { ISceneNode* sceneNode__f37; };  // +0x10 character-props
        struct { Owner* owner; };  // +0x10 character-die
        struct { SceneNodeView* sceneNode__f11; };  // +0x10 character-set-on-fire
        struct { SceneNode__f46* sceneNode__f46; };  // +0x10 character-elevate
        struct { SceneNode__f47* sceneNode__f47; };  // +0x10 character-visibility
        struct { glitch::scene::ISceneNode* m_node; };  // +0x10 character-init-as-passenger
        struct { glitch::scene::ISceneNode* sceneNode; };  // +0x10 character-change-weapon
        struct { unsigned char _pz10[0x4]; };
    };
    Controller* m_controller;  // +0x14 character-start-driving
    union {
        struct { PhysicAttributes* m_physics; };  // +0x18 character-on-despawn
        struct { PhysicAttributes* physics; };  // +0x18 character-physic-target-car
        struct { PhysicAttributes* physics__f56; };  // +0x18 character-init-physic
        struct { unsigned char _pz18[0x4]; };
    };
    union {
        struct { void* unknown28; };  // +0x1c character-helpers
        struct { b2Body* m_body; };  // +0x1c character-apply-damage
        struct { void* m_collisionBody__f8; };  // +0x1c character-throw-out-driver
    };
    ObjectRegistry* registry;  // +0x20 character-visibility
    union {
        struct { unsigned char m_type; };  // +0x24 character-on-despawn
        struct { unsigned char type; };  // +0x24 character-physic-target-car
        struct { unsigned char typeIndex; };  // +0x24 character-type-queries
        struct { unsigned char _p17[0x2]; unsigned char m_highlightColour; };  // +0x26 character-start-driving
        struct { unsigned char _pz24[0x4]; };
    };
    unsigned short unknown40;  // +0x28 character-set-property
    unsigned char _end[0x2];
};

class Vehicle : public LevelObject {
public:
    int getRightExitAnimation() { return reinterpret_cast<int (*)(Vehicle*)>((*reinterpret_cast<void* const* const*>(this))[66])(this); }  // slot 66
    int getLeftExitAnimation() { return reinterpret_cast<int (*)(Vehicle*)>((*reinterpret_cast<void* const* const*>(this))[65])(this); }  // slot 65
    void stopDriving() { reinterpret_cast<void (*)(Vehicle*)>((*reinterpret_cast<void* const* const*>(this))[61])(this); }  // slot 61
    int getClosestEntryPoint(const Character& character) { return reinterpret_cast<int (*)(Vehicle*, const Character&)>((*reinterpret_cast<void* const* const*>(this))[59])(this, character); }  // slot 59
    void openDoorFromInside(bool left);
    int getFreeRightSeat() { return reinterpret_cast<int (*)(Vehicle*)>((*reinterpret_cast<void* const* const*>(this))[64])(this); }
    int getFreeLeftSeat() { return reinterpret_cast<int (*)(Vehicle*)>((*reinterpret_cast<void* const* const*>(this))[63])(this); }
    void reverse(float value);
    bool isLeftDoor(int door) const;
    Wheel* getWheel(int index);
    bool unknown79__f98() { return reinterpret_cast<bool (*)(Vehicle*)>((*reinterpret_cast<void* const* const*>(this))[79])(this); }  // slot 79
    bool unknown80__f98() { return reinterpret_cast<bool (*)(Vehicle*)>((*reinterpret_cast<void* const* const*>(this))[80])(this); }  // slot 80
    void steer(bool left, float amount) { reinterpret_cast<void (*)(Vehicle*, bool, float)>((*reinterpret_cast<void* const* const*>(this))[68])(this, left, amount); }  // slot 68
    bool isDoorOpening(bool left) { return reinterpret_cast<bool (*)(Vehicle*, bool)>((*reinterpret_cast<void* const* const*>(this))[96])(this, left); }  // slot 96
    bool hasDoors() { return reinterpret_cast<bool (*)(Vehicle*)>((*reinterpret_cast<void* const* const*>(this))[77])(this); }  // slot 77
    int getLeftCloseDoorFromInsideAnimation();
    int getRightCloseDoorFromInsideAnimation();
    void closeDoor(bool left);
    const VehicleDoorDispatch* dispatch__f4() const { return *reinterpret_cast<const VehicleDoorDispatch* const*>(this); }
    void immobilize();
    bool isDoorClosed(bool left) const;
    void openDoor(bool left);
    int getLeftEjectAnimation();
    int getRightEjectAnimation();
    CameraVector getDoorPosition(int side) const;
    void setDriver(Character* driver);
    glitch::scene::ISceneNode* getNearestDoorDummy(glitch::core::vector3d<float> position);
    const VehicleDispatch__f9* dispatch__f9() const { return *reinterpret_cast<const VehicleDispatch__f9* const*>(this); }
    const VehicleDispatch__f12* dispatch__f12() const { return *reinterpret_cast<const VehicleDispatch__f12* const*>(this); }
    void clearChase();
    bool isRented() const { return flags & 0x10000; }
    void driveRecklessly()
        {
            const int speed = recklessSpeed;
            const unsigned int currentFlags = flags;
            if (!(currentFlags & 0x20000000))
                targetSpeed = speed;
            flags = currentFlags | 0x1000;
        }
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual void unknownSlot17();
    virtual void unknownSlot18();
    virtual void unknownSlot19();
    virtual void unknownSlot20();
    virtual void unknownSlot21();
    virtual void unknownSlot22();
    virtual void unknownSlot23();
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual void unknownSlot26();
    virtual void unknownSlot27();
    virtual void unknownSlot28();
    virtual void unknownSlot29();
    virtual void unknownSlot30();
    virtual void unknownSlot31();
    virtual void unknownSlot32();
    virtual void unknownSlot33();
    virtual void unknownSlot34();
    virtual void unknownSlot35();
    virtual void unknownSlot36();
    virtual void unknownSlot37();
    virtual void unknownSlot38();
    virtual void unknownSlot39();
    virtual void unknownSlot40();
    virtual void unknownSlot41();
    virtual void unknownSlot42();
    virtual void unknownSlot43();
    virtual void unknownSlot44();
    virtual void unknownSlot45();
    virtual void unknownSlot46();
    virtual void unknownSlot47();
    virtual void unknownSlot48();
    virtual void unknownSlot49();
    virtual void unknownSlot50();
    virtual void unknownSlot51();
    virtual void resetForMenu();
    virtual int getLightImpactSound();
    virtual int getMediumImpactSound();
    virtual int getHeavyImpactSound();
    static int getSpawnInitialSpeed(int type);
    void stopSiren();
    void menuCleanup();
    int getImpactSound(float force, int material, Vehicle* other);
    void UnRegisterCarSoundsCallbacks();
    void accelerate(float value);
    void brake(float value);
    const VehicleDispatch__f27* dispatch__f27() const { return *reinterpret_cast<const VehicleDispatch__f27* const*>(this); }
    const VehicleDispatch__f29* dispatch__f29() const { return *reinterpret_cast<const VehicleDispatch__f29* const*>(this); }
    bool isStopped() const;
    void removePassenger(Character* passenger);
    int getcarAchievementID();
    bool getHasBeenStolen();
    void setHasBeenStolen();
    void resetPreviousPos();
    void getCollisionRect(vector3df* corners, float margin);
    Character* getDriver() const { return driver__f62; }
    void addPassenger(Character* passenger);
    void mobilize();
    unsigned char _g114[0x114 - S_Vehicle];
    Character* tagger;  // +0x114 character-helpers
    unsigned char _g124[0xc];
    bool animationLocked;  // +0x124 character-eject-from-vehicle
    unsigned char _g144[0x1f];
    int m_animationSetId;  // +0x144 character-throw-out-driver
    float m_enterAnimationSpeed;  // +0x148 character-get-in-vehicle
    float m_exitAnimationSpeed;  // +0x14c character-get-out-of-vehicle
    union {
        struct { glitch::scene::ISceneNode* driverDoor; glitch::scene::ISceneNode* passengerDoor; };  // +0x150 character-move-out-of-vehicle
        struct { glitch::scene::ISceneNode* doorNodes[2]; };  // +0x150 character-move-out-of-vehicle
    };
    union {
        struct { glitch::scene::ISceneNode* doorParentNode; };  // +0x158 character-close-vehicle-door-from-inside
        struct { glitch::scene::ISceneNode* m_seatNode__f79; };  // +0x158 character-start-driving
        struct { void* m_seat; };  // +0x158 character-init-as-passenger
        struct { unsigned char _pz158[0x4]; };
    };
    glitch::scene::ISceneNode* m_seatNode;  // +0x15c character-init-as-passenger
    unsigned char _g180[0x20];
    union {
        struct { unsigned int flags; };  // +0x180 character-drive-recklessly
        struct { unsigned int m_flags; };  // +0x180 character-drive
        struct { unsigned char _pz180[0x4]; };
    };
    unsigned char _g198[0x14];
    glitch::core::vector3d<float> m_front;  // +0x198 character-correct-crash
    unsigned char _g250[0xac];
    void* unknown592;  // +0x250
    unsigned char _g280[0x2c];
    union {
        struct { Character* driver__f62; };  // +0x280 character-die
        struct { Character* m_driver; };  // +0x280 character-move-to-vehicle
        struct { DriverView* driver__f48; };  // +0x280 character-physic-target-car
        struct { LevelObject* driver; };  // +0x280 character-eject-from-vehicle
        struct { unsigned char _pz280[0x4]; };
    };
    unsigned char _g29c[0x18];
    union {
        struct { int m_savedState; };  // +0x29c character-drive
        struct { int targetSpeed; };  // +0x29c character-drive-recklessly
        struct { unsigned char _pz29c[0x4]; };
    };
    union {
        struct { int m_state; };  // +0x2a0 character-drive
        struct { int recklessSpeed; };  // +0x2a0 character-drive-recklessly
        struct { unsigned char _pz2a0[0x4]; };
    };
    int unknown676;  // +0x2a4
    unsigned char _g3f8[0x150];
    unsigned char _h3fb[0x3];
    bool m_immobile;  // +0x3fb character-drive
};

class Application {
public:
    static Application* GetInstance();
    void getScreenCenter(glitch::core::position2d<int>& center) const;
    unsigned char unknown0[0x179bc];  // +0x0 character-reparent-to-world
    union {
        struct { ApplicationSubsystem* subsystem; };  // +0x179bc character-on-melee-hit-animation-end
        struct { Device* device__f25; };  // +0x179bc character-shoot
        struct { GameScene* m_scene; };  // +0x179bc character-show-fire-splash
        struct { GameTimers__f69* m_timers; };  // +0x179bc character-melee-animation-end
        struct { GameTimers__f72* m_timers__f72; };  // +0x179bc character-fire-update
        struct { GameTimers__f74* m_timers__f74; };  // +0x179bc character-on-combat
        struct { IrrlichtDevice* device__f50; };  // +0x179bc character-melee-attack
        struct { MiamiDevice__f11* device; };  // +0x179bc character-set-on-fire
        struct { MiamiDevice__f28* device__f28; };  // +0x179bc character-queries
        struct { MiamiDevice__f29* device__f29; };  // +0x179bc character-helpers
        struct { MiamiDevice__f30* device__f30; };  // +0x179bc character-movement-helpers
        struct { MiamiDevice__f34* device__f34; };  // +0x179bc character-state
        struct { MiamiDevice__f35* device__f35; };  // +0x179bc character-shout
        struct { SceneHolder__f87* m_scene__f87; };  // +0x179bc character-show-blood-splash
        struct { SceneHolder__f92* sceneHolder; };  // +0x179bc character-reparent-to-world
        struct { unsigned char _pz179bc[0x4]; };
    };
    unsigned char _g179e4[0x24];
    CControlManager* controls;  // +0x179e4 character-melee-attack
};

struct b2Mat22 {
    b2Vec2 col1;
    b2Vec2 col2;
};

struct b2XForm {
    b2Vec2 position;
    b2Mat22 R;
};

struct b2OBB {
    b2Mat22 R;
    b2Vec2 center;
    b2Vec2 extents;
};

inline b2Vec2 b2Mul(const b2Mat22& A, const b2Vec2& v)
{
    b2Vec2 u;
    u.Set(v.x * A.col1.x + A.col2.x * v.y, v.x * A.col1.y + A.col2.y * v.y);
    return u;
}

inline b2Vec2 operator*(float s, const b2Vec2& a)
{
    return b2Vec2(s * a.x, s * a.y);
}

inline float b2Dot(const b2Vec2& a, const b2Vec2& b)
{
    return a.x * b.x + a.y * b.y;
}

inline b2Vec2 operator+(const b2Vec2& a, const b2Vec2& b)
{
    b2Vec2 v;
    v.Set(a.x + b.x, a.y + b.y);
    return v;
}

inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b)
{
    return b2Vec2(a.x - b.x, a.y - b.y);
}

struct b2Segment {
    b2Vec2 p1, p2;
};

class b2Body {
public:
    void SetXForm(const b2Vec2& position, float angle);
    void SetLinearVelocity(const b2Vec2& velocity) { linearVelocity = velocity; }
    void* GetUserData() { return m_userData; }
    void SetUserData(void* data) { m_userData = data; }
    void* CreateShape(b2ShapeDef* def);
    void SetMassFromShapes();
    float GetAngle() const { return m_angle; }
    const b2Vec2& GetPosition() const { return m_xf.position; }
    unsigned char _g4[0x4 - S_b2Body];
    b2XForm m_xf;  // +0x4 character-move-covered
    unsigned char _g1c[0x1c];
    float m_angle;  // +0x38 character-set-position
    unsigned char _g40[0x4];
    b2Vec2 linearVelocity;  // +0x40 character-body
    unsigned char _g58[0x10];
    b2World* m_world;  // +0x58
    unsigned char _g64[0x8];
    b2Shape* m_shapeList;  // +0x64 character-collisions-splash-kick
    unsigned char _g90[0x28];
    union {
        struct { void* m_userData; };  // +0x90 character-physic-target-car
        struct { void* userData; };  // +0x90 character-init-physic
        struct { unsigned char _pz90[0x4]; };
    };
};

class WeaponAnimator {
public:
    virtual void unobservedSlot0();  // slot 0
    virtual void unobservedSlot1();  // slot 1
    virtual void unobservedSlot2();  // slot 2
    virtual void setCurrentFrame(int);  // slot 3
    unsigned char unknown4[0xc];
    int endFrame;  // +0x10
};

class Weapon {
public:
    LevelObject* asLevelObject() { return reinterpret_cast<LevelObject*>(this); }
    static bool s_loadGatlingFlash;
    int getWeaponType() const;
    int getClip() const;
    int getRangeSQ() const;
    void reloadRocket(WeaponInfos* infos);
    void reloadGrenade(WeaponInfos* infos);
    void reloadMolotov(WeaponInfos* infos);
    bool isGrenade() const;
    bool shoot(class Character* owner, bool held);
    void startGrenadeTimer();
    void stopShootSound();
    int getRange() const;
    int getAngle() const;
    int getDamage() const;
    bool isTwoHanded() const;
    bool isDouble() const;
    void show();
    bool isMelee() const;
    bool isGun() const;
    bool isProjectile() const;
    bool isAutomatic() const;
    bool hasAmmo(WeaponInfos* infos) const;
    bool isReady(float delay);
    bool isVisible() const
    {
        const SceneNodeView* view = reinterpret_cast<const SceneNodeView*>(node);
        return view && (view->flags & 1);
    }
    void reload(WeaponInfos* infos);
    void playReloadSound(Character* character);
    unsigned char _g10[0x10 - S_Weapon];
    glitch::scene::ISceneNode* node;  // +0x10 character-change-weapon
    unsigned char _g6c[0x58];
    unsigned int targetDistance;  // +0x6c character-shoot
    unsigned char _g8c[0x1c];
    glitch::scene::ISceneNode* flashNode;  // +0x8c
    WeaponAnimator* animator;  // +0x90
    glitch::scene::ISceneNode* secondNode;  // +0x94 character-change-weapon
};

class Transformation {
public:
    Transformation();
    ~Transformation();
    glitch::core::vector3d<float> GetPosition() const;
    void SetPosition(const glitch::core::vector3d<float>& position);
    void SetRotation(const glitch::core::quaternion& rotation);
    unsigned char unobserved0[0x24];
    signed char unknown36;  // +0x24 character-constructor
    unsigned char unobserved37[0x4c - 0x25];
};

class Path {
public:
    struct Waypoint { float x, y, z; };
    bool getWaypoint(int index, glitch::core::vector3d<float>& position) const;
    int waypointCount() const { return waypointsEnd - waypointsBegin; }
    int getWaypointCount() const { return m_waypointsEnd - m_waypointsBegin; }
    unsigned char _g68[0x68 - S_Path];
    union {
        struct { Waypoint* waypointsBegin; };  // +0x68 character-misc
        struct { glitch::core::vector3d<float>* m_waypointsBegin; };  // +0x68 character-waypoints
        struct { unsigned char _pz68[0x4]; };
    };
    union {
        struct { Waypoint* waypointsEnd; };  // +0x6c character-misc
        struct { glitch::core::vector3d<float>* m_waypointsEnd; };  // +0x6c character-waypoints
        struct { unsigned char _pz6c[0x4]; };
    };
};

struct Prop {
    ISceneNode* root;        
    const char* parentUID;   
    const char* childUID;    
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent* event, const EventManager* manager) = 0;
};

// Names are ours. The type is an enum: with an int the range test in updatePhysic would let VRP skip the test for no fall.
enum FallState {
    FALL_NONE,
    FALL_JUMP,
    FALL_FREE,
    FALL_LAND_SOFT,
    FALL_LAND_HARD,
    FALL_LAND_DEADLY
};

class Character : public LevelObject, public CharacterAnimator, public IEventReceiver {
public:
    // Inferred helper: retail has no symbol for it, because every call was inlined.
    bool isPassenger() const { return hasFlag(0x2000000) && getVehicle(); }
    bool isInAVehicle__i() const { return (movementFlags & 0x400) && getVehicle(); }
    bool isHighlighted2() const { if (!m_controller) return false; return m_controller->flags & 1; }
    void hideHighlight() { if (m_controller && (m_controller->flags & 1)) vehicle->showHighlight(-1); }
    bool isHighlighted() const { return m_controller && (m_controller->flags & 1); }
    void playIfAvailable(int animation) { if (AnimationManager::getInstance()->getAnimation(animationSet, animation) > 0) setAnimation2(animation, 1.0f, false, 6, 125, 0); }
    void getOutOfVehicle(bool left, bool animate);
    void thrownOutOfVehicle(bool left);
    void throwOutDriver(bool left);
    void drive(const vector3df& point);
    void correctCrash();
    void getInVehicle(Vehicle& target);
    bool hasFlag(unsigned int flag) const { return (movementFlags & flag) == flag; }
    float boundingHeight() { const BoundingBox* box = static_cast<const BoundingBox*>(getBoundingBox()); return box->maxEdge.Z - box->minEdge.Z; }
    void resetTurning(bool reorient);
    bool isUnderVehicle() const;
    void steerTowardDeepWater();
    bool isLastVehicle(const Vehicle* car) const { return car == lastVehicle; }  // inferred helper
    bool isAvailable(Vehicle* car) const;
    bool isOccupied(const Vehicle* car) const;
    bool mayTakePoliceVehicle(Vehicle* car) const;
    Vehicle* getClosestVehicleFrom(bool ignoreOwn) const;
    static bool onAnimationEnd(Character* character, AnimationManager::Clip clip);
    void collisionWithVehicle(Vehicle* other, vector3df velocity);
    void useWeapon(bool held);
    void reloadWeapon();
    bool isTargetInRange(float range, float degrees);
    bool canInterruptCurrentClip() const;
    LevelObject* lastVictim() const { return m_lastVehicle; }
    LevelObject* lastAttacker() const { return target; }
    bool canBurst() const;
    void filterSpeed(int);
    void copStop();
    bool moveTo(glitch::core::vector3d<float> target);
    static bool b_isFireOn;
    static int s_bigWaterSplash;
    static int s_smallWaterSplash;
    static void freeBloodObjects();
    static void loadBloodObjects(const char* puddle, const char* splash);
    static bool b_isBloodOn;
    static int s_bloodsplash;
    static int s_bloodpuddle;
    static glitch::scene::ISceneNode* m_bloodSplash;
    virtual void aiSetVehicle(LevelObject*);  // override slot 11
    virtual void aiSetSource(LevelObject*);  // override slot 5
    virtual LevelObject* aiGetSource() const;  // override slot 6
    virtual void aiSetDestination(LevelObject*);  // override slot 7
    virtual LevelObject* aiGetDestination() const;  // override slot 8
    virtual void aiSetTarget(LevelObject*);  // override slot 9
    virtual LevelObject* aiGetTarget() const;  // override slot 10
    virtual LevelObject* aiGetVehicle() const;  // override slot 12
    virtual int getProperty(int) const;  // override slot 13
    virtual void setProperty(int, int);  // override slot 14
    virtual int getTargetingOffset() const;  // override slot 15
    virtual void OnSpawn();  // override slot 17
    virtual void OnDespawn();  // override slot 18
    virtual void setSpawnType(int);  // override slot 19
    virtual int getSpawnType();  // override slot 20
    virtual glitch::core::vector3d<float> GetPosition() const;  // override slot 23
    virtual void SetPosition(glitch::core::vector3d<float> const&);  // override slot 27
    virtual b2Body* getBody() const;  // override slot 31
    virtual int getMaxHealth() const;  // override slot 32
    virtual int getHealth() const;  // override slot 33
    virtual bool isDead() const;  // override slot 34
    virtual float getSpeed() const;  // override slot 35
    virtual glitch::core::vector3d<float> getLinearVelocity() const;  // override slot 36
    virtual float getHeight() const;  // override slot 37
    virtual void* getSkinMesh();  // override slot 38
    virtual const void* getBoundingBox();  // override slot 39
    virtual void Update(int);  // override slot 40
    virtual void Stop();  // override slot 41
    virtual void enable();  // override slot 42
    virtual void disable();  // override slot 43
    virtual void init();  // override slot 44
    virtual void clean();  // override slot 45
    virtual bool applyDamage(int, int, LevelObject*);  // override slot 46
    virtual void debug(glitch::video::IVideoDriver*);  // override slot 50
    virtual void playSFX(int);  // override slot 51
    virtual void Load(Structs::GameObjectBasic const&, glitch::collada::CColladaFactory*);  // slot 52
    virtual void aiSetIntention(int);  // slot 53
    virtual void finishedStopDriving();  // slot 54
    virtual bool hasMeleeToken() const;  // slot 55
    virtual void accelerate(float);  // slot 56
    virtual void brake(float);  // slot 57
    virtual void turn(bool, float);  // slot 58
    virtual void motionPitch(float);  // slot 59
    virtual bool hasFinishedEnteringVehicle() const;  // slot 60
    virtual void die(bool, bool);  // slot 61
    virtual void setWeapon(int);  // slot 62
    virtual void updatePhysic(int);  // slot 63
    virtual void updateSceneNode(int);  // slot 64
    void updateSceneNode();
    virtual void render();  // slot 65
    virtual void setVehicle(Vehicle*);  // slot 66
    virtual Vehicle* getVehicle() const;  // slot 67
    virtual bool isCovered() const;  // slot 68
    virtual void pollForCover();  // slot 69
    virtual void takeCover();  // slot 70
    virtual void leaveCover();  // slot 71
    virtual void setLockTarget(Character*);  // slot 72
    virtual LevelObject* getLockTarget() const;  // slot 73
    virtual void setCameraOffset(glitch::core::vector3d<float> const&);  // slot 74
    virtual const glitch::core::vector3d<float>& getCameraOffset() const;  // slot 75
    virtual void leaveCombat();  // slot 76
    virtual void fall();  // slot 77
    virtual void land();  // slot 78
    virtual Weapon* getWeapon() const;  // slot 79
    virtual WeaponInfos* getWeaponInfos() const;  // slot 80
    virtual void teleportTo(LevelObject const*);  // slot 81
    virtual bool orientTowards(glitch::core::vector3d<float>&);  // slot 82
    virtual void moveOutOfVehicle(bool);  // slot 83
    virtual void startDriving();  // slot 84
    virtual void drive();  // slot 85
    virtual void stopDrive();  // slot 86
    virtual void show(bool);  // slot 87
    virtual void hide();  // slot 88
    virtual int damageArmor(int);  // slot 89
    virtual void onEvent(IEvent const*, EventManager const*);  // slot 90
    virtual AIController* getAIController() const;  // slot 91
    virtual bool hasGun() const;  // slot 92
    virtual bool isInSnipingHUD();  // slot 93
    virtual void AOEDamage(LevelObject*, glitch::core::vector3d<float>, glitch::core::vector3d<float>, float, float, int);  // slot 94
    virtual void move(float, float);  // slot 95
    virtual void setNextAnimation(int, int, bool, int);  // slot 96
    virtual bool setAnimation(int, float, bool, int, int, bool (*)(Character*, AnimationManager::Clip));  // slot 97
    virtual bool setAnimation2(int, float, bool, int, int, bool (*)(Character*, AnimationManager::Clip));  // slot 98
    virtual bool isTargetable();  // slot 99
    virtual bool canDetect(Character* other);  // slot 100
    virtual float getThreatFactor(Character* other);  // slot 101
    void slot52__f79() { return reinterpret_cast<void (*)(Character*)>((*reinterpret_cast<void* const* const*>(this))[52])(const_cast<Character*>(this)); }  // slot 52, character-start-driving
    void slot53__f79() { return reinterpret_cast<void (*)(Character*)>((*reinterpret_cast<void* const* const*>(this))[53])(const_cast<Character*>(this)); }  // slot 53, character-start-driving
    void slot54__f79() { const_cast<Character*>(this)->finishedStopDriving(); }  // slot 54, character-start-driving
    void slot55__f79() { const_cast<Character*>(this)->hasMeleeToken(); }  // slot 55, character-start-driving
    void slot56__f79() { return reinterpret_cast<void (*)(Character*)>((*reinterpret_cast<void* const* const*>(this))[56])(const_cast<Character*>(this)); }  // slot 56, character-start-driving
    void slot57__f79() { return reinterpret_cast<void (*)(Character*)>((*reinterpret_cast<void* const* const*>(this))[57])(const_cast<Character*>(this)); }  // slot 57, character-start-driving
    void slot58__f79() { return reinterpret_cast<void (*)(Character*)>((*reinterpret_cast<void* const* const*>(this))[58])(const_cast<Character*>(this)); }  // slot 58, character-start-driving
    void slot59__f79() { return reinterpret_cast<void (*)(Character*)>((*reinterpret_cast<void* const* const*>(this))[59])(const_cast<Character*>(this)); }  // slot 59, character-start-driving
    void slot60__f79() { const_cast<Character*>(this)->hasFinishedEnteringVehicle(); }  // slot 60, character-start-driving
    void slot61__f79() { return reinterpret_cast<void (*)(Character*)>((*reinterpret_cast<void* const* const*>(this))[61])(const_cast<Character*>(this)); }  // slot 61, character-start-driving
    void slot62__f79() { return reinterpret_cast<void (*)(Character*)>((*reinterpret_cast<void* const* const*>(this))[62])(const_cast<Character*>(this)); }  // slot 62, character-start-driving
    void slot63__f79() { return reinterpret_cast<void (*)(Character*)>((*reinterpret_cast<void* const* const*>(this))[63])(const_cast<Character*>(this)); }  // slot 63, character-start-driving
    void slot64__f79() { return reinterpret_cast<void (*)(Character*)>((*reinterpret_cast<void* const* const*>(this))[64])(const_cast<Character*>(this)); }  // slot 64, character-start-driving
    void slot65__f79() { const_cast<Character*>(this)->render(); }  // slot 65, character-start-driving
    void slot66__f79() { return reinterpret_cast<void (*)(Character*)>((*reinterpret_cast<void* const* const*>(this))[66])(const_cast<Character*>(this)); }  // slot 66, character-start-driving
    void slot67__f79() { const_cast<Character*>(this)->getVehicle(); }  // slot 67, character-start-driving
    bool isInCover() { return const_cast<Character*>(this)->isCovered(); }  // slot 68, character-shoot
    bool isMeleeBlocked() { return const_cast<Character*>(this)->isCovered(); }  // slot 68, character-melee-attack
    bool hasWeaponDrawn() const { return const_cast<Character*>(this)->isCovered(); }  // slot 68, character-is-ready-to-shoot
    void slot68__f79() { const_cast<Character*>(this)->isCovered(); }  // slot 68, character-start-driving
    void slot69__f79() { const_cast<Character*>(this)->pollForCover(); }  // slot 69, character-start-driving
    void slot70__f79() { const_cast<Character*>(this)->takeCover(); }  // slot 70, character-start-driving
    void slot71__f79() { const_cast<Character*>(this)->leaveCover(); }  // slot 71, character-start-driving
    void slot72__f79() { return reinterpret_cast<void (*)(Character*)>((*reinterpret_cast<void* const* const*>(this))[72])(const_cast<Character*>(this)); }  // slot 72, character-start-driving
    void slot73__f79() { const_cast<Character*>(this)->getLockTarget(); }  // slot 73, character-start-driving
    void slot74__f79() { return reinterpret_cast<void (*)(Character*)>((*reinterpret_cast<void* const* const*>(this))[74])(const_cast<Character*>(this)); }  // slot 74, character-start-driving
    void slot75__f79() { const_cast<Character*>(this)->getCameraOffset(); }  // slot 75, character-start-driving
    void onLeaveCover() { const_cast<Character*>(this)->leaveCombat(); }  // slot 76, character-leave-cover
    void slot76__f79() { const_cast<Character*>(this)->leaveCombat(); }  // slot 76, character-start-driving
    Weapon* getCurrentWeapon() { return const_cast<Character*>(this)->getWeapon(); }  // slot 79, character-set-move-animation
    void onEnterVehicle() { const_cast<Character*>(this)->startDriving(); }  // slot 84, character-drive
    bool isCoverBlocked() { return const_cast<Character*>(this)->isInSnipingHUD(); }  // slot 93, character-take-cover
    bool playAnimation__f80(int anim, float speed, bool loop, int blendIn, int blendOut, AnimationEndCallback callback) { return reinterpret_cast<bool (*)(Character*, int, float, bool, int, int, AnimationEndCallback)>((*reinterpret_cast<void* const* const*>(this))[98])(const_cast<Character*>(this), anim, speed, loop, blendIn, blendOut, callback); }  // slot 98, character-melee-flinch-end
    bool playAnimation__f85(int anim, float speed, bool loop, int blendIn, int blendOut, AnimationEndCallback callback) { return reinterpret_cast<bool (*)(Character*, int, float, bool, int, int, AnimationEndCallback)>((*reinterpret_cast<void* const* const*>(this))[98])(const_cast<Character*>(this), anim, speed, loop, blendIn, blendOut, callback); }  // slot 98, character-knock-out
    bool playAnimation__f86(int anim, float speed, bool loop, int blendIn, int blendOut, AnimationEndCallback callback) { return reinterpret_cast<bool (*)(Character*, int, float, bool, int, int, AnimationEndCallback)>((*reinterpret_cast<void* const* const*>(this))[98])(const_cast<Character*>(this), anim, speed, loop, blendIn, blendOut, callback); }  // slot 98, character-melee-flinch
    bool turnToward(CameraVector direction,float step);
    bool turnTowardTarget(LevelObject* object,float step);
    void startTurn(float speed);
    const CharacterPrimaryDispatch* primary__f2() const { return *reinterpret_cast<const CharacterPrimaryDispatch* const*>(this); }
    bool isFacingTarget(LevelObject* object) const;
    void closeVehicleDoorFromInside(bool left);
    void reparentNodeAndInheritOrientation(glitch::scene::ISceneNode* parent,
                                              glitch::scene::ISceneNode* child);
    const CharacterDoorDispatch* dispatch__f4() const { return *reinterpret_cast<const CharacterDoorDispatch* const*>(this); }
    void openVehicleDoor(bool left);
    bool isPlayer() const;
    void changeWeapon(int weapon);
    const CharacterOpenDoorDispatch* dispatch__f5() const { return *reinterpret_cast<const CharacterOpenDoorDispatch* const*>(this); }
    void ejectFromVehicle(bool left);
    void reparentToWorld();
    void resetCollisions();
    bool removeSubAnimation(int layer);
    void setTurnDirection(glitch::core::vector3d<float> direction);
    void setDestination(const glitch::core::vector3d<float>& point, int limit);
    void turnTowardTarget(float step);
    void goToIdle();
    bool isInAVehicle() const;
    void openVehicleDoorFromInside(bool left);
    void initInVehicle(Vehicle* value);
    void enterVehicle(bool left, bool getIn, bool);
    void removeCollisions();
    bool isInDeepWater() const;
    LevelObject* asLevelObject() { return reinterpret_cast<LevelObject*>(this); }
    const CharacterDispatch__f9* dispatch__f9() const { return *reinterpret_cast<const CharacterDispatch__f9* const*>(this); }
    unsigned char* unknown28__nv() { return reinterpret_cast<unsigned char*>(reinterpret_cast<char*>(this) + 0x1c); }
    const unsigned char* unknown28__nv() const { return reinterpret_cast<const unsigned char*>(reinterpret_cast<const char*>(this) + 0x1c); }
    void getUp();
    Data::AnimationSet& animationSetRef()
        {
            return *reinterpret_cast<Data::AnimationSet*>(unknown44__f10__nv());
        }
    const CharacterDispatch__f10* dispatch__f10() const { return *reinterpret_cast<const CharacterDispatch__f10* const*>(this); }
    unsigned char* unknown44__f10__nv() { return reinterpret_cast<unsigned char*>(reinterpret_cast<char*>(this) + 0x2c); }
    const unsigned char* unknown44__f10__nv() const { return reinterpret_cast<const unsigned char*>(reinterpret_cast<const char*>(this) + 0x2c); }
    void setOnFire();
    void showFireSplash();
    void reloadWeaponImmediately();
    int shout(int id);
    bool isVisible() const
        {
            return sceneNode__f11 && (sceneNode__f11->flags & 1);
        }
    static int currentTime()
        {
            MiamiTimer__f11* timer = Application::GetInstance()->device->timer;
            return timer->dispatch__f11()->getTime(timer);
        }
    const CharacterDispatch__f11* dispatch__f11() const { return *reinterpret_cast<const CharacterDispatch__f11* const*>(this); }
    const void* dispatch__f12() const { return *reinterpret_cast<const void* const*>(this); }
    void teleportShapeToVehicle();
    const CharacterDispatch__f13* dispatch__f13() const { return *reinterpret_cast<const CharacterDispatch__f13* const*>(this); }
    void setDriveRecklessly(bool reckless);
    const void* dispatch__f14() const { return *reinterpret_cast<const void* const*>(this); }
    void bumpManeuver();
    const void* dispatch__f15() const { return *reinterpret_cast<const void* const*>(this); }
    void hurdle(glitch::core::vector3d<float> target);
    void turnToward(const glitch::core::vector3d<float>& direction, bool immediate);
    const CharacterDispatch__f16* dispatch__f16() const { return *reinterpret_cast<const CharacterDispatch__f16* const*>(this); }
    bool isInWater() const;
    int isWatchedCharacterAttackingEnemy() const;
    bool hasMovementFlag(int flag) const { return (movementFlags & flag) == flag; }
    bool isCurrentPlayer() const;
    void stopFire();
    void freeFireObjects();
    void loadFireObjects(const char* file);
    static void freeWaterObjects();
    static void loadWaterObjects(const char* bigSplash, const char* smallSplash);
    static void hearGunshot();
    void shutDown(bool shutDown);
    void setHeardGunshot(bool heard);
    void triggerBigWaterSplash();
    void meleeKicked();
    static void startParticlesFX(glitch::scene::ISceneNode* node, bool, bool);
    static bool onMeleeKickedAnimationEnd(Character* character, AnimationManager::Clip clip);
    void triggerSmallWaterSplash(float height);
    void shoot(bool held);
    void setNextAnimation2(int animation, float speed, bool loop, int blendIn, int blendOut);
    void drawWeapon();
    Character* getAttackableTarget();
    LevelObject* detectIntruder();
    void parkVehicle(const glitch::core::vector3d<float>& position, bool any);
    void onCombat();
    void allowCatchup();
    int getCoverIdleAnim() const;
    static void loadAnimationFiles();
    glitch::core::vector3d<float> getCoverDestination() const;
    void lowerWeapon(bool immediate);
    const CharacterDispatch__f27* dispatch__f27() const { return *reinterpret_cast<const CharacterDispatch__f27* const*>(this); }
    bool wantToMeleeHit() const;
    void startBurst();
    bool isThrowingDriver() const;
    bool isGoingBehindCover() const;
    bool isDown() const;
    bool isDriving() const;
    void setFollowPath(const Path* path, bool loop, int waypoint);
    glitch::core::vector3d<float> getGuardZoneCenter() const;
    const CharacterDispatch__f28* dispatch__f28() const { return *reinterpret_cast<const CharacterDispatch__f28* const*>(this); }
    void stopForObject();
    static void stopParticlesFX(glitch::scene::ISceneNode* node);
    void initDriving(Vehicle* value);
    bool removeMainAnimation(int blend);
    void setTaggedVehicle(Vehicle* value);
    void detachProp();
    glitch::core::vector3d<float> getCoverFacing() const;
    bool hasAttacked(unsigned int within);
    void stopShooting();
    const CharacterDispatch__f29* dispatch__f29() const { return *reinterpret_cast<const CharacterDispatch__f29* const*>(this); }
    bool currentWaypoint(glitch::core::vector3d<float>& position);
    void fallDown();
    void sail();
    const void* dispatch__f30() const { return *reinterpret_cast<const void* const*>(this); }
    void resetProgression();
    void onBumped();
    void onVehicleBumped();
    void setCanFight(bool value);
    bool canFight() const;
    void setCanFightPlayer(bool value);
    bool canFightPlayer() const;
    bool isSeatedInVehicle() const;
    bool heardGunshot() const;
    int getPreviousWeapon() const;
    void setPreviousWeapon(int weapon);
    int getNameStrID() const;
    void stopSprinting();
    void clearFollowPath();
    float setMoveAnimation(float speed, bool sprint);
    const void* dispatch__f31() const { return *reinterpret_cast<const void* const*>(this); }
    void loadAnimationSet(int set);
    void ready(float delay);
    void onRocketLaunched();
    void onGrenadeLaunched();
    void onMolotovLaunched();
    void moveUpdate();
    bool isKnockedOut() const;
    bool hasReachedDestination() const;
    bool getAnimationDataBaseID();
    void bindAnimation(AnimationInfo& info, glitch::scene::ISceneNode* node, bool attachShadow);
    const void* dispatch__f32() const { return *reinterpret_cast<const void* const*>(this); }
    void setGuardZone(glitch::core::vector3d<float> position, glitch::core::quaternion rotation);
    bool lastWaypoint(glitch::core::vector3d<float>& position);
    float getMinSweetSpotWeaponRange();
    float getMaxSweetSpotWeaponRange();
    void lean(int animation, float first, float second);
    const Data::AnimationSet& animationSetRef() const
        {
            return *reinterpret_cast<const Data::AnimationSet*>(unknown44__nv());
        }
    const CharacterDispatch__f33* dispatch__f33() const { return *reinterpret_cast<const CharacterDispatch__f33* const*>(this); }
    bool canClimb();
    bool isStopped() const;
    void onAttacked();
    float calculateScale(float height);
    bool isBehindCover() const;
    void lean(float first, float second);
    bool isIncapacitated();
    void aimAlong(float angle, const Vector3& direction, const Vector3& front);
    static bool isNodeVisible(const glitch::scene::ISceneNode* node) { return reinterpret_cast<const SceneNodeView*>(node)->flags & 1; }
    bool isLocked() const;
    const CharacterDispatch__f34* dispatch__f34() const { return *reinterpret_cast<const CharacterDispatch__f34* const*>(this); }
    const CharacterDispatch__f35* dispatch__f35() const { return *reinterpret_cast<const CharacterDispatch__f35* const*>(this); }
    static bool onMeleeHitReturnAnimationEnd(Character* character, AnimationManager::Clip clip);
    static bool onMeleeKickAnimationEnd(Character* character, AnimationManager::Clip clip);
    bool playAnimation(int anim, float speed, bool loop, int blendIn, int blendOut,
            AnimationEndCallback callback)
        {
            return setAnimation2(anim, speed, loop, blendIn, blendOut, callback);
        }
    const CharacterDispatch__f36* dispatch__f36() const { return *reinterpret_cast<const CharacterDispatch__f36* const*>(this); }
    void attachProp(const Prop* prop);
    const void* dispatch__f37() const { return *reinterpret_cast<const void* const*>(this); }
    void aim(float first, float second);
    bool aim(bool force);
    const void* dispatch__f39() const { return *reinterpret_cast<const void* const*>(this); }
    unsigned char* unknown44__nv() { return reinterpret_cast<unsigned char*>(reinterpret_cast<char*>(this) + 0x2c); }
    const unsigned char* unknown44__nv() const { return reinterpret_cast<const unsigned char*>(reinterpret_cast<const char*>(this) + 0x2c); }
    void stopDriving();
    void updateCoverFacing();
    vector3df getPosition() { return dispatch__f40()->getPosition(this); }
    const CharacterDispatch__f40* dispatch__f40() const { return *reinterpret_cast<const CharacterDispatch__f40* const*>(this); }
    void checkDistance(vector3df target);
    bool isDriving()
        {
            if (movementFlags & 0x400)
                return getVehicle() != 0;
            return false;
        }
    const CharacterDispatch__f41* dispatch__f41() const { return *reinterpret_cast<const CharacterDispatch__f41* const*>(this); }
    bool isInMeleeRange() const;
    Character* getTarget() const { return target__f42; }
    vector3df getPosition() const { return dispatch__f42()->getPosition(this); }
    const CharacterDispatch__f42* dispatch__f42() const { return *reinterpret_cast<const CharacterDispatch__f42* const*>(this); }
    void followWall(const vector3df& wall);
    const CharacterDispatch__f43* dispatch__f43() const { return *reinterpret_cast<const CharacterDispatch__f43* const*>(this); }
    void roundCorner(const vector3df& corner);
    void cutoffManeuver();
    const CharacterDispatch__f44* dispatch__f44() const { return *reinterpret_cast<const CharacterDispatch__f44* const*>(this); }
    void pitManeuver();
    const CharacterDispatch__f45* dispatch__f45() const { return *reinterpret_cast<const CharacterDispatch__f45* const*>(this); }
    unsigned short teleportToNearestTriangle(unsigned short triangle);
    const CharacterDispatch__f96* dispatch__f96() const { return *reinterpret_cast<const CharacterDispatch__f96* const*>(this); }
    float getHeight__f96() { const BoundingBox__f96* box = dispatch__f96()->getBoundingBox(this); return box->maxZ - box->minZ; }
    void elevate(float height);
    const void* vtable__f46() const { return *reinterpret_cast<const void* const*>(this); }
    const void* vtable__f47() const { return *reinterpret_cast<const void* const*>(this); }
    void cleanPhysic();
    Character();
    virtual ~Character();
    void meleeAttack();
    void meleeKick();
    void meleeHit();
    int meleeChance() const
        {
            if (meleeCombo <= 0)
                return 2;
            return 8;
        }
    void updateSubAnimation();
    void slowToStop();
    void updateCoverMovementDirection(float angle);
    void checkDestination();
    void setDestinationFromAIDestination(LevelObject* destination);
    int chooseDoor(Vehicle* car);
    void initPhysic();
    void updateCameraOffset(float amount);
    static bool onMeleeHitAnimationEnd(Character* character, AnimationManager::Clip clip);
    void moveCovered(float x, float y);
    static int getCoverPoint(b2Shape* shape, float& fraction, b2Vec2& point, b2Segment& segment, bool side, bool);
    bool canMoveInCover(bool left) const;
    bool canUseAsCover(const Box2DUserInfo* info, LevelObject* owner) const;
    void resetCover();
    void showBloodPuddle(const glitch::core::vector3d<float>& position, bool idleDeath);
    void removeBloodPuddle();
    bool getNextWaypoint(glitch::core::vector3d<float>& out);
    bool nextWaypoint(glitch::core::vector3d<float>& out);
    void setNextAnimation(int anim, float speed, bool loop, int blendIn, int blendOut,
            AnimationEndCallback callback);
    unsigned char* m_animationSet__f66__nv() { return reinterpret_cast<unsigned char*>(reinterpret_cast<char*>(this) + 0x2c); }
    const unsigned char* m_animationSet__f66__nv() const { return reinterpret_cast<const unsigned char*>(reinterpret_cast<const char*>(this) + 0x2c); }
    void setGuardZone(glitch::core::vector3d<float> position, glitch::core::vector3d<float> direction);
    bool isReadyToShoot() const;
    static bool onMeleeFlinchReturnAnimationEnd(Character* character, AnimationManager::Clip clip);
    void setRandomDestination();
    void fireUpdate();
    void rotate(float angle, float speed);
    void moveToVehicle(Vehicle* vehicle);
    void initAsPassenger();
    void climb(Box2DUserInfo* info, glitch::core::vector3d<float> target);
    bool canRotate(float angle, float target, float tolerance);
    glitch::core::quaternion calculateRotation(float angle, float speed);
    bool hasMeleeWeapon() const { return getWeapon() && getWeapon()->isMelee(); }
    static bool onMeleeFlinchAnimationEnd(Character* character, AnimationManager::Clip clip);
    void finishThrownOutOfVehicle();
    bool isProgressingTowardDestination();
    void knockOut();
    void meleeFlinch();
    void showBloodSplash(const glitch::core::vector3d<float>& position, const glitch::core::vector3d<float>& direction);
    union {
        struct { bool coverEntered; };  // +0x3d4 character-take-cover
        struct { bool m_crouched; };  // +0x3d4 character-leave-cover
        struct { unsigned char _p46[0x1]; bool coverRequested; };  // +0x3d5 character-take-cover
        struct { unsigned char _p47[0x2]; bool coverCrouched; };  // +0x3d6 character-take-cover
        struct { unsigned char _p48[0x2]; bool coverFacingLeft; };  // +0x3d6 character-accessors
        struct { unsigned char _p49[0x2]; bool coverForward; };  // +0x3d6 character-update-cover-movement-direction
        struct { unsigned char _p50[0x2]; bool m_facingWall; };  // +0x3d6 character-leave-cover
        struct { unsigned char _p51[0x3]; bool coverMoving; };  // +0x3d7 character-take-cover
        struct { unsigned char _pz3d4[0x4]; };
    };
    bool coverMovingLeft;  // +0x3d8
    bool coverMovingRight;  // +0x3d9
    unsigned char _g3dc[0x2];
    int coverAnimation;  // +0x3dc
    int coverDirection;  // +0x3e0 character-take-cover
    float coverAngle;  // +0x3e4
    glitch::core::vector3d<float> coverDestination;  // +0x3e8 character-accessors
    glitch::core::vector3d<float> coverNormal;  // +0x3f4 character-helpers
    Vector3 movementNormal;  // +0x400 character-update-cover-movement-direction
    Vector3 unknown1036;  // +0x40c
    Vector3 cameraDirection;  // +0x418 character-update-cover-movement-direction
    b2Vec2 coverEdge;  // +0x424
    union {
        struct { b2Shape* coverShape; };  // +0x42c
        struct { CoverInfo* cover; };  // +0x42c character-take-cover
        struct { CoverNode* m_coverNode; };  // +0x42c character-leave-cover
        struct { b2PolygonShape* m_coverShape; };  // +0x42c character-move-covered
        struct { unsigned char _pz42c[0x4]; };
    };
    union {
        struct { bool m_meleeActive; };  // +0x430 character-knock-out
        struct { bool meleeChained; };  // +0x430 character-melee-attack
        struct { bool meleeHitChaining; };  // +0x430 character-on-melee-hit-animation-end
        struct { unsigned char _pz430[0x4]; };
    };
    union {
        struct { int kickCount; };  // +0x434 character-melee-callbacks
        struct { int m_meleeTarget; };  // +0x434 character-knock-out
        struct { int meleeHits; };  // +0x434 character-melee-attack
        struct { int meleeHitsPending; };  // +0x434 character-on-melee-hit-animation-end
        struct { int meleeTarget; };  // +0x434 character-queries
        struct { unsigned char _pz434[0x4]; };
    };
    union {
        struct { int kickState; };  // +0x438 character-melee-callbacks
        struct { int m_meleeCombo; };  // +0x438 character-knock-out
        struct { int meleeAnimation; };  // +0x438 character-queries
        struct { int meleeCombo; };  // +0x438 character-melee-attack
        struct { int meleeHitIndex; };  // +0x438 character-on-melee-hit-animation-end
        struct { unsigned char _pz438[0x4]; };
    };
    int m_flinchVariant;  // +0x43c character-drive
    int m_lastFlinchVariant;  // +0x440 character-melee-flinch
    bool shootingStopped;  // +0x444 character-helpers
    bool unknown1093;  // +0x445
    unsigned char _u446[0x2];
    float unknown1096;  // +0x448
    float filteredSpeed;  // +0x44c character-helpers
    union {
        struct {
            bool destinationPending;  // +0x450 character-members
            bool b1105;  // +0x451 character-die
            bool unknown1106;  // +0x452
            bool inVehicleTransition;  // +0x453 character-eject-from-vehicle
        };
        struct { bool followingDestination; };  // +0x450 character-state
        struct { unsigned char _p70[0x1]; bool m_thrown; };  // +0x451 character-finish-thrown-out
        struct { unsigned char _p72[0x3]; bool m_isPassenger; };  // +0x453 character-finish-thrown-out
        struct { unsigned char _p73[0x3]; bool seatedInVehicle; };  // +0x453 character-tiny-accessors
        struct { unsigned char _p74[0x3]; bool unknown1107; };  // +0x453 character-vehicle
        struct { unsigned char _pz450[0x4]; };
    };
    union {
        struct {
            bool unknown1108;  // +0x454
            bool hurdling;  // +0x455 character-hurdle
            bool coverLeft;  // +0x456 character-take-cover
            bool coverRight;  // +0x457 character-take-cover
        };
        struct { unsigned char _p77[0x2]; bool m_climbing; };  // +0x456 character-climb
        struct { unsigned char _p79[0x3]; bool m_highClimb; };  // +0x457 character-climb
        struct { unsigned char _pz454[0x4]; };
    };
    union {
        struct {
            bool coverPeekLeft;  // +0x458 character-take-cover
            bool coverPeekRight;  // +0x459 character-take-cover
            bool unknown1114;  // +0x45a
            bool unknown1115;  // +0x45b
        };
        struct { bool m_lowClimb; };  // +0x458 character-climb
        struct { unsigned char _p83[0x1]; bool m_waterClimb; };  // +0x459 character-climb
        struct { unsigned char _pz458[0x4]; };
    };
    bool m_positionChanged;  // +0x45c character-set-position
    bool unknown1117;  // +0x45d
    bool unknown1118;  // +0x45e
    bool unknown1119;  // +0x45f
    union {
        struct { int intentions; };  // +0x460 character-tiny-accessors
        struct { unsigned int m_physicsFlags; };  // +0x460 character-drive
        struct { unsigned char _pz460[0x4]; };
    };
    int unknown1124;  // +0x464
    float acceleration;  // +0x468 character-accessors
    float braking;  // +0x46c character-accessors
    float turnAmount;  // +0x470 character-helpers
    bool turnLeft;  // +0x474 character-helpers
    unsigned char _g478[0x3];
    float pitch;  // +0x478 character-accessors
    union {
        struct {
            bool gunshotHeard;  // +0x47c character-tiny-accessors
            bool b1149;  // +0x47d character-die
            bool unknown1150;  // +0x47e
        };
        struct { unsigned char _pz47c[0x4]; };
    };
    int unknown1152;  // +0x480
    union {
        struct { int coverState; };  // +0x484 character-helpers
        struct { int movementState; };  // +0x484 character-take-cover
        struct { void* m_cover; };  // +0x484 character-leave-cover
        struct { unsigned char _pz484[0x4]; };
    };
    float unknown1160;  // +0x488
    FallState state__f62;  // +0x48c character-die
    float unknown1168;  // +0x490
    bool unknown1172;  // +0x494
    unsigned char _g498[0x3];
    int crashSide;  // +0x498
    int maneuver;  // +0x49c character-bump-maneuver
    bool isShutDown;  // +0x4a0 character-scene-objects-and-ai
    bool unknown1185;  // +0x4a1
    bool unknown1186;  // +0x4a2
    unsigned char _g4a4[0x1];
    int unknown1188;  // +0x4a4
    union {
        struct {
            bool aiming;  // +0x4a8 character-lower-weapon
            bool hitReturned;  // +0x4a9 character-melee-callbacks
            bool unknown1194;  // +0x4aa
            bool unknown1195;  // +0x4ab
        };
        struct { bool field4a8; };  // +0x4a8 character-set-move-animation
        struct { unsigned char _p94[0x1]; bool weaponRaised; };  // +0x4a9 character-lower-weapon
        struct { unsigned char _pz4a8[0x4]; };
    };
    bool hidden;  // +0x4ac character-visibility
    unsigned char _g4b0[0x3];
    int m_positionCounter;  // +0x4b0 character-set-position
    int previousWeapon;  // +0x4b4 character-tiny-accessors
    int unknown1208;  // +0x4b8
    int unknown1212;  // +0x4bc
    bool unknown1216;  // +0x4c0
    unsigned char _u4c1[0x3];
    union {
        struct { FireEffect* m_fireEffect; };  // +0x4c4 character-fire-update
        struct { glitch::scene::ISceneNode* fireNode; };  // +0x4c4 character-free-fire-objects
        struct { glitch::scene::ISceneNode* m_fireEffect__f84; };  // +0x4c4 character-show-fire-splash
        struct { void* fireObjects; };  // +0x4c4 character-stop-fire
        struct { unsigned char _pz4c4[0x4]; };
    };
    glitch::scene::ISceneNode* bigWaterSplash;  // +0x4c8 character-collisions-splash-kick
    glitch::scene::ISceneNode* smallWaterSplash;  // +0x4cc character-particles-fx
    LevelObject* aiSource;  // +0x4d0 character-trivial
    LevelObject* aiDestination;  // +0x4d4 character-tiny-accessors
    LevelObject* aiTarget;  // +0x4d8 character-trivial
    LevelObject* aiVehicle;  // +0x4dc character-misc
    Vehicle* lastVehicle;  // +0x4e0 character-helpers
    union {
        struct { ChaseTarget* m_chaseTarget; };  // +0x4e4 character-start-driving
        struct { Vehicle* taggedVehicle; };  // +0x4e4 character-helpers
        struct { void* m_followTarget; };  // +0x4e4 character-finish-thrown-out
        struct { unsigned char _pz4e4[0x4]; };
    };
    AIController* aiController;  // +0x4e8 character-scene-objects-and-ai
    int behaviorId;  // +0x4ec character-scene-objects-and-ai
    LevelObject* unknown1264;  // +0x4f0
    union {
        struct { b2FilterData__f22 collisionFilter; };  // +0x4f4 character-collisions-splash-kick
        struct { b2FilterData__f56 collisionFilter__f56; };  // +0x4f4 character-init-physic
        struct { unsigned char _pz4f4[0x8]; };
    };
    Vector3 unknown1276;  // +0x4fc
    glitch::core::vector3d<float> cameraOffset;  // +0x508 character-members
    Vector3 destination;  // +0x514 character-check-destination
    Vector3 reachableDestination;  // +0x520 character-check-destination
    glitch::core::vector3d<float> m_progressPosition;  // +0x52c character-is-progressing
    union {
        struct { int m_progressFrames; };  // +0x538 character-is-progressing
        struct { int progression; };  // +0x538 character-tiny-accessors
        struct { unsigned char _pz538[0x4]; };
    };
    union {
        struct { int arrivalRadius; };  // +0x53c character-vehicle-moves
        struct { int destinationLimitSquared; };  // +0x53c character-members
        struct { unsigned char _pz53c[0x4]; };
    };
    Vector3 cornerOffset;  // +0x540
    float waterLevel;  // +0x54c character-state
    union {
        struct { b2Body* body; };  // +0x550 character-collisions-splash-kick
        struct { b2Body* collisionBody; };  // +0x550 character-init-physic
        struct { b2Body* m_body; };  // +0x550 character-set-position
        struct { unsigned char _pz550[0x4]; };
    };
    LevelObject* lockTarget;  // +0x554 character-tiny-accessors
    union {
        struct { LevelObject* m_vehicle__f71; };  // +0x558 character-set-random-destination
        struct { LevelObject* vehicle__f25; };  // +0x558 character-shoot
        struct { LevelObject* vehicle__f39; };  // +0x558 character-aim
        struct { LevelObject* vehicle__f40; };  // +0x558 character-world-queries
        struct { LevelObject* vehicle__f41; };  // +0x558 character-vehicle-moves
        struct { LevelObject* vehicle__f44; };  // +0x558 character-cutoff-maneuver
        struct { LevelObject* vehicle__f45; };  // +0x558 character-pit-maneuver
        struct { LevelObject* vehicle__f55; };  // +0x558 character-check-destination
        struct { Vehicle* m_vehicle; };  // +0x558 character-drive
        struct { Vehicle* vehicle; };  // +0x558 character-accessors
        struct { unsigned char _pz558[0x4]; };
    };
    int unknown1372;  // +0x55c
    union {
        struct { LevelObject* m_lastVehicle; };  // +0x560 character-finish-thrown-out
        struct { int unknown1376; };  // +0x560 character-get-up
        struct { unsigned char _pz560[0x4]; };
    };
    int unknown1380;  // +0x564
    unsigned char _g574[0xc];
    int maxHealth;  // +0x574 character-tiny-accessors
    union {
        struct { int health; };  // +0x578 character-trivial
        struct { int m_damageTaken; };  // +0x578 character-knock-out
        struct { unsigned char _pz578[0x4]; };
    };
    int armor;  // +0x57c character-accessors
    unsigned int m_lastDamageTime;  // +0x580
    union {
        struct { unsigned int m_flags; };  // +0x584 character-drive
        struct { unsigned int m_stateFlags; };  // +0x584 character-set-position
        struct { unsigned int movementFlags; };  // +0x584 character-accessors
        struct { unsigned int stateFlags; };  // +0x584 character-check-destination
        struct { unsigned char _pz584[0x4]; };
    };
    int unknown1416;  // +0x588
    int unknown1420;  // +0x58c
    int unknown1424;  // +0x590
    int unknown1428;  // +0x594
    int faction;  // +0x598 character-threat
    int unknown1436;  // +0x59c
    int unknown1440;  // +0x5a0
    union {
        struct {
            bool unknown1444;  // +0x5a4
            bool unknown1445;  // +0x5a5
            bool fallen;  // +0x5a6 character-movement-helpers
            bool unknown1447;  // +0x5a7
        };
        struct { unsigned char _p130[0x2]; bool m_flinching; };  // +0x5a6 character-finish-thrown-out
        struct { unsigned char _p131[0x2]; bool m_meleeFlinching; };  // +0x5a6 character-melee-animation-end
        struct { unsigned char _pz5a4[0x4]; };
    };
    union {
        struct {
            bool knockedOut;  // +0x5a8 character-trivial
            bool unknown1449;  // +0x5a9 character-get-up
            bool unknown1450;  // +0x5aa
        };
        struct { bool m_knocked; };  // +0x5a8 character-knock-out
        struct { unsigned char _pz5a8[0x4]; };
    };
    union {
        struct { int m_hitCount; };  // +0x5ac character-knock-out
        struct { int subAnimation; };  // +0x5ac character-die
        struct { LevelObject* meleeOpponent; };  // +0x5ac character-aoe-damage
        struct { int unknown1452; };  // +0x5ac character-get-up
        struct { unsigned int fallTime; };  // +0x5ac character-movement-helpers
        struct { unsigned char _pz5ac[0x4]; };
    };
    int m_meleeRecoverTime;  // +0x5b0 character-melee-animation-end
    unsigned int targetDistance;  // +0x5b4 character-shoot
    int unknown1464;  // +0x5b8
    int nameStrID;  // +0x5bc character-tiny-accessors
    Vector3 unknown1472;  // +0x5c0
    unsigned char _u5cc[0x4];
    union {
        struct { AttachedProp* prop; };  // +0x5d0 character-helpers
        struct { const Prop* attachedProp; };  // +0x5d0 character-props
        struct { unsigned char _pz5d0[0x4]; };
    };
    union {
        struct {
            bool fightAllowed;  // +0x5d4 character-tiny-accessors
            bool fightPlayerAllowed;  // +0x5d5 character-tiny-accessors
        };
        struct { unsigned char _pz5d4[0x4]; };
    };
    unsigned char _g5dc[0x4];
    int* unknown1500;  // +0x5dc
    union {
        struct { Path* m_path; };  // +0x5e0 character-waypoints
        struct { const Path* followPath; };  // +0x5e0 character-misc
        struct { LevelObject* guardObject; };  // +0x5e0 character-queries
        struct { unsigned char _pz5e0[0x4]; };
    };
    union {
        struct { bool followLoop; };  // +0x5e4 character-queries
        struct { bool m_loopPath; };  // +0x5e4 character-waypoints
        struct { unsigned char _pz5e4[0x4]; };
    };
    int followWaypoint;  // +0x5e8 character-queries
    union {
        struct { int followDirection; };  // +0x5ec character-queries
        struct { int m_waypointIndex; };  // +0x5ec character-waypoints
        struct { int waypointIndex; };  // +0x5ec character-movement-helpers
        struct { unsigned char _pz5ec[0x4]; };
    };
    Transformation guardZone;  // +0x5f0 character-misc
    float m_farDetectionRadius;  // +0x63c
    float m_nearDetectionRadius;  // +0x640
    float m_detectionAngle;  // +0x644
    union {
        struct {
            bool closeToDestination;  // +0x648 character-vehicle-moves
            bool exitingVehicle;  // +0x649
        };
        struct { bool destinationReached; };  // +0x648 character-members
        struct { unsigned char _pz648[0x4]; };
    };
    union {
        struct { Character* target__f42; };  // +0x64c character-threat
        struct { Character* target__f45; };  // +0x64c character-pit-maneuver
        struct { LevelObject* bumpTarget; };  // +0x64c character-bump-maneuver
        struct { LevelObject* cameraTarget; };  // +0x64c character-update-camera-offset
        struct { LevelObject* m_lastAttacker; };  // +0x64c character-finish-thrown-out
        struct { LevelObject* m_target; };  // +0x64c character-on-combat
        struct { LevelObject* target; };  // +0x64c character-cutoff-maneuver
        struct { int bumpTarget__f34; };  // +0x64c character-state
        struct { unsigned char _pz64c[0x4]; };
    };
    int spawnType;  // +0x650 character-trivial
    glitch::core::vector3d<float> turnDirection;  // +0x654 character-members
    float turnSpeed;  // +0x660 character-start-turn
    union {
        struct {
            bool turning;  // +0x664 character-start-turn
            bool b1637;  // +0x665 character-die
            bool running;  // +0x666 character-set-move-animation
            bool unknown1639;  // +0x667
        };
        struct { unsigned char _p162[0x1]; bool field665; };  // +0x665 character-set-move-animation
        struct { unsigned char _pz664[0x4]; };
    };
    glitch::scene::ISceneNode* m_bloodPuddle;  // +0x668
    union {
        struct { int fireNodeId; };  // +0x66c character-free-fire-objects
        struct { int m_fireEffectId; };  // +0x66c character-show-fire-splash
        struct { unsigned char _pz66c[0x4]; };
    };
    union {
        struct { int doorIndex; };  // +0x670 character-close-vehicle-door-from-inside
        struct { int m_state; };  // +0x670 character-drive
        struct { int unknown1648; };  // +0x670 character-vehicle
        struct { unsigned char _pz670[0x4]; };
    };
    union {
        struct {
            bool cameraFacesFront;  // +0x674 character-update-camera-offset
            bool lockOnWeapon;  // +0x675 character-state
            bool cameraTracksTarget;  // +0x676 character-update-camera-offset
            bool turnPending;  // +0x677
        };
        struct { bool m_rotateDirection; };  // +0x674 character-can-rotate
        struct { unsigned char _p173[0x2]; bool lockOn; };  // +0x676 character-state
        struct { unsigned char _pz674[0x4]; };
    };
    bool unknown1656;  // +0x678
    bool stoppedDriving;  // +0x679
    unsigned char _u67a[0x2];
    float unknown1660;  // +0x67c
    int unknown1664;  // +0x680
    union {
        struct { int lastCombatTime; };  // +0x684 character-lower-weapon
        struct { int weaponRaised__f61; };  // +0x684 character-change-weapon
        struct { unsigned char _pz684[0x4]; };
    };
    union {
        struct { int combatTarget; };  // +0x688 character-accessors
        struct { int lastMeleeTime; };  // +0x688 character-melee-attack
        struct { unsigned int lastAttackTime; };  // +0x688 character-helpers
        struct { unsigned int lastCombatTime__f25; };  // +0x688 character-shoot
        struct { unsigned int lastMeleeHitTime; };  // +0x688 character-on-melee-hit-animation-end
        struct { unsigned char _pz688[0x4]; };
    };
    unsigned int lastShotTime;  // +0x68c character-shoot
    union {
        struct { int aimTime; };  // +0x690 character-lower-weapon
        struct { unsigned int burstStartTime; };  // +0x690 character-queries
        struct { unsigned char _pz690[0x4]; };
    };
    int unknown1684;  // +0x694
    unsigned int lastClimbTime;  // +0x698 character-state
    unsigned int lastShoutTime;  // +0x69c character-shout
    union {
        struct { unsigned int lastAttackedTime; };  // +0x6a0 character-state
        struct { unsigned int m_lastShoutTime; };  // +0x6a0 character-on-combat
        struct { unsigned char _pz6a0[0x4]; };
    };
    float m_lastTarget;  // +0x6a4 character-can-rotate
    union {
        struct {
            bool m_lastSmall;  // +0x6a8 character-can-rotate
            bool m_lastNegative;  // +0x6a9 character-can-rotate
            bool m_savedDirection;  // +0x6aa character-can-rotate
            bool coverLocked;  // +0x6ab character-take-cover
        };
        struct { unsigned char _pz6a8[0x4]; };
    };
    union {
        struct {
            bool unknown1708;  // +0x6ac
            bool coverPending;  // +0x6ad character-take-cover
        };
        struct { bool m_weaponOffsetValid; };  // +0x6ac character-use-weapon
        struct { unsigned char _p190[0x1]; bool coverShotPending; };  // +0x6ad character-shoot
        struct { unsigned char _p191[0x1]; bool m_aimReady; };  // +0x6ad character-is-ready-to-shoot
        struct { unsigned char _pz6ac[0x4]; };
    };
    union {
        struct { Weapon* m_weapon; };  // +0x6b0 character-set-weapon
        struct { Weapon* weapon; };  // +0x6b0 character-change-weapon
        struct { unsigned char _pz6b0[0x4]; };
    };
    union {
        struct { int m_weaponId; };  // +0x6b4 character-set-weapon
        struct { int weaponType; };  // +0x6b4 character-accessors
        struct { unsigned char _pz6b4[0x4]; };
    };
    unsigned char _g6bc[0x4];
    int burstDelay;  // +0x6bc
    int burstDuration;  // +0x6c0
    float unknown1732;  // +0x6c4
    unsigned char _u6c8[0x8];
    float minSweetSpot;  // +0x6d0 character-misc
    float maxSweetSpot;  // +0x6d4 character-misc
    int unknown1752;  // +0x6d8
    unsigned char _g6e0[0x4];
    int nextAnimation;  // +0x6e0 character-helpers
    union {
        struct {
            bool m_firing;  // +0x6e4 character-fire-update
            bool burning;  // +0x6e5 character-die
        };
        struct { bool onFire; };  // +0x6e4 character-set-on-fire
        struct { unsigned char _pz6e4[0x4]; };
    };
    int fireStartTime;  // +0x6e8 character-set-on-fire
    union {
        struct { int fireTime; };  // +0x6ec character-set-on-fire
        struct { unsigned int m_fireStartTime; };  // +0x6ec character-fire-update
        struct { unsigned char _pz6ec[0x4]; };
    };
    bool coverTransition;  // +0x6f0 character-take-cover
    bool unknown1777;  // +0x6f1
    bool unknown1778;  // +0x6f2
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    virtual void unobservedSlot0();  // slot 0
    virtual void unobservedSlot1();  // slot 1
    virtual void unobservedSlot2();  // slot 2
    virtual void releaseWeapon(Weapon* weapon);  // slot 3
    void slot0__f61() { const_cast<GameObjectManager*>(this)->unobservedSlot0(); }  // slot 0, character-change-weapon
    void slot1__f61() { const_cast<GameObjectManager*>(this)->unobservedSlot1(); }  // slot 1, character-change-weapon
    void slot2__f61() { const_cast<GameObjectManager*>(this)->unobservedSlot2(); }  // slot 2, character-change-weapon
    void destroy(Weapon* weapon) { const_cast<GameObjectManager*>(this)->releaseWeapon(weapon); }  // slot 3, character-set-weapon
    static bool isVehicle(const LevelObject* object);
    static bool isHelicopter(LevelObject* object);
    static bool isMoto(LevelObject* object);
    static bool isCar(LevelObject* object);
    static bool isBoat(LevelObject* object);
    LevelObject* GetFirst(int list);
    static bool isCritter(LevelObject* object);
    static bool isCharacter(const LevelObject* object);
    void Add(LevelObject* object, int list);
    static bool isCop(LevelObject* object);
    static bool isCop(const Character* character);
};

namespace glitch {
namespace scene {
class ITimelineController {
public:
    virtual void unobservedSlot0();  // slot 0
    virtual void unobservedSlot1();  // slot 1
    virtual void unobservedSlot2();  // slot 2
    virtual void setCurrentTime(float time);  // slot 3
    virtual void unobservedSlot4();  // slot 4
    virtual void unobservedSlot5();  // slot 5
    virtual void unobservedSlot6();  // slot 6
    virtual void unobservedSlot7();  // slot 7
    virtual void unobservedSlot8();  // slot 8
    virtual void unobservedSlot9();  // slot 9
    virtual void unobservedSlot10();  // slot 10
    virtual void unobservedSlot11();  // slot 11
    virtual void unobservedSlot12();  // slot 12
    virtual void unobservedSlot13();  // slot 13
    virtual void unobservedSlot14();  // slot 14
    virtual void unobservedSlot15();  // slot 15
    virtual void unobservedSlot16();  // slot 16
    virtual void unobservedSlot17();  // slot 17
    virtual void setScale(float scale);  // slot 18
    void slot0__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot0(); }  // slot 0, character-particles-fx
    void slot1__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot1(); }  // slot 1, character-particles-fx
    void slot2__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot2(); }  // slot 2, character-particles-fx
    void slot4__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot4(); }  // slot 4, character-particles-fx
    void slot5__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot5(); }  // slot 5, character-particles-fx
    void slot6__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot6(); }  // slot 6, character-particles-fx
    void slot7__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot7(); }  // slot 7, character-particles-fx
    void slot8__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot8(); }  // slot 8, character-particles-fx
    void slot9__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot9(); }  // slot 9, character-particles-fx
    void slot10__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot10(); }  // slot 10, character-particles-fx
    void slot11__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot11(); }  // slot 11, character-particles-fx
    void slot12__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot12(); }  // slot 12, character-particles-fx
    void slot13__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot13(); }  // slot 13, character-particles-fx
    void slot14__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot14(); }  // slot 14, character-particles-fx
    void slot15__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot15(); }  // slot 15, character-particles-fx
    void slot16__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot16(); }  // slot 16, character-particles-fx
    void slot17__f23() { const_cast<glitch::scene::ITimelineController*>(this)->unobservedSlot17(); }  // slot 17, character-particles-fx
    void setSpeed(float speed) { const_cast<glitch::scene::ITimelineController*>(this)->setScale(speed); }  // slot 18, character-particles-fx
    unsigned char _g8[0x8 - S_ITimelineController];
    void (*callback)(ITimelineController* controller, void* userData);  // +0x8 character-particles-fx
    void* userData;  // +0xc character-particles-fx
    union {
        struct { float startTime__f23; };  // +0x10 character-particles-fx
        struct { int startTime; };  // +0x10 blood-splash-anim-callback
        struct { unsigned char _pz10[0x4]; };
    };
    float endTime;  // +0x14 character-particles-fx
};
}
}

class Lock {
public:
    void animate();
    void* vtable__f17() const { return *reinterpret_cast<void* const*>(this); }
    static Lock* getInstance();
    void setTarget(LevelObject* target);
    const void* vtable__f47() const { return *reinterpret_cast<const void* const*>(this); }
    unsigned char _g4[0x4 - S_Lock];
    Character* target;  // +0x4 character-visibility
    glitch::scene::ISceneNode* node;  // +0x8 lock-animate
};

class PlayerPrimary {
protected:
const void* dispatch__f18() const { return *reinterpret_cast<const void* const*>(this); }
};

class Player : public SavePositionInterface, public Character {
public:
    Vehicle* playerVehicle() { return reinterpret_cast<Vehicle* (*)(Player*)>((*reinterpret_cast<void* const* const*>(this))[17])(this); }  // slot 17 of the Player vtable at +0
    static Player* s_player;
    Attachment* attachment() { return reinterpret_cast<Attachment* (*)(Player*)>((*reinterpret_cast<void* const* const*>(this))[18])(this); }  // slot 18 of the Player vtable at +0
    virtual void unobservedSlot1();  // slot 1
    virtual void unobservedSlot2();  // slot 2
    virtual void unobservedSlot3();  // slot 3
    virtual void unobservedSlot4();  // slot 4
    virtual void unobservedSlot5();  // slot 5
    virtual void unobservedSlot6();  // slot 6
    virtual void unobservedSlot7();  // slot 7
    virtual void unobservedSlot8();  // slot 8
    virtual void unobservedSlot9();  // slot 9
    virtual void unobservedSlot10();  // slot 10
    virtual void unobservedSlot11();  // slot 11
    virtual void unobservedSlot12();  // slot 12
    virtual void unobservedSlot13();  // slot 13
    virtual void unobservedSlot14();  // slot 14
    virtual void unobservedSlot15();  // slot 15
    virtual void unobservedSlot16();  // slot 16
    virtual void unobservedSlot17();  // slot 17
    virtual void unobservedSlot18();  // slot 18
    virtual void unobservedSlot19();  // slot 19
    virtual void unobservedSlot20();  // slot 20
    virtual void unobservedSlot21();  // slot 21
    virtual void unobservedSlot22();  // slot 22
    virtual void unobservedSlot23();  // slot 23
    virtual void unobservedSlot24();  // slot 24
    virtual void unobservedSlot25();  // slot 25
    virtual void unobservedSlot26();  // slot 26
    virtual void unobservedSlot27();  // slot 27
    virtual void unobservedSlot28();  // slot 28
    virtual void unobservedSlot29();  // slot 29
    virtual void unobservedSlot30();  // slot 30
    virtual void unobservedSlot31();  // slot 31
    virtual void unobservedSlot32();  // slot 32
    virtual void unobservedSlot33();  // slot 33
    virtual void unobservedSlot34();  // slot 34
    virtual void unobservedSlot35();  // slot 35
    virtual WeaponInfos* getWeaponInfos();  // slot 36
    void slot00__f82() { const_cast<Player*>(this)->SavePosition(); }  // slot 0, character-drive
    void slot01__f82() { const_cast<Player*>(this)->unobservedSlot1(); }  // slot 1, character-drive
    void slot02__f82() { const_cast<Player*>(this)->unobservedSlot2(); }  // slot 2, character-drive
    void slot03__f82() { const_cast<Player*>(this)->unobservedSlot3(); }  // slot 3, character-drive
    void slot05__f82() { const_cast<Player*>(this)->unobservedSlot5(); }  // slot 5, character-drive
    void slot06__f82() { const_cast<Player*>(this)->unobservedSlot6(); }  // slot 6, character-drive
    void slot07__f82() { const_cast<Player*>(this)->unobservedSlot7(); }  // slot 7, character-drive
    void slot08__f82() { const_cast<Player*>(this)->unobservedSlot8(); }  // slot 8, character-drive
    void slot09__f82() { const_cast<Player*>(this)->unobservedSlot9(); }  // slot 9, character-drive
    void slot10__f82() { const_cast<Player*>(this)->unobservedSlot10(); }  // slot 10, character-drive
    void slot11__f81() { const_cast<Player*>(this)->unobservedSlot11(); }  // slot 11, character-finish-thrown-out
    void slot11__f82() { const_cast<Player*>(this)->unobservedSlot11(); }  // slot 11, character-drive
    void slot12__f81() { const_cast<Player*>(this)->unobservedSlot12(); }  // slot 12, character-finish-thrown-out
    void slot12__f82() { const_cast<Player*>(this)->unobservedSlot12(); }  // slot 12, character-drive
    void slot13__f81() { const_cast<Player*>(this)->unobservedSlot13(); }  // slot 13, character-finish-thrown-out
    void slot13__f82() { const_cast<Player*>(this)->unobservedSlot13(); }  // slot 13, character-drive
    void slot14__f81() { const_cast<Player*>(this)->unobservedSlot14(); }  // slot 14, character-finish-thrown-out
    void slot14__f82() { const_cast<Player*>(this)->unobservedSlot14(); }  // slot 14, character-drive
    void slot15__f81() { const_cast<Player*>(this)->unobservedSlot15(); }  // slot 15, character-finish-thrown-out
    void slot15__f82() { const_cast<Player*>(this)->unobservedSlot15(); }  // slot 15, character-drive
    void slot16__f81() { const_cast<Player*>(this)->unobservedSlot16(); }  // slot 16, character-finish-thrown-out
    void slot16__f82() { const_cast<Player*>(this)->unobservedSlot16(); }  // slot 16, character-drive
    void slot17__f81() { const_cast<Player*>(this)->unobservedSlot17(); }  // slot 17, character-finish-thrown-out
    void slot17__f82() { const_cast<Player*>(this)->unobservedSlot17(); }  // slot 17, character-drive
    void slot18__f81() { const_cast<Player*>(this)->unobservedSlot18(); }  // slot 18, character-finish-thrown-out
    void slot18__f82() { const_cast<Player*>(this)->unobservedSlot18(); }  // slot 18, character-drive
    void slot19__f81() { const_cast<Player*>(this)->unobservedSlot19(); }  // slot 19, character-finish-thrown-out
    void slot19__f82() { const_cast<Player*>(this)->unobservedSlot19(); }  // slot 19, character-drive
    void slot20__f81() { const_cast<Player*>(this)->unobservedSlot20(); }  // slot 20, character-finish-thrown-out
    void slot20__f82() { const_cast<Player*>(this)->unobservedSlot20(); }  // slot 20, character-drive
    void slot21__f81() { const_cast<Player*>(this)->unobservedSlot21(); }  // slot 21, character-finish-thrown-out
    void slot21__f82() { const_cast<Player*>(this)->unobservedSlot21(); }  // slot 21, character-drive
    void slot22__f81() { const_cast<Player*>(this)->unobservedSlot22(); }  // slot 22, character-finish-thrown-out
    void slot22__f82() { const_cast<Player*>(this)->unobservedSlot22(); }  // slot 22, character-drive
    void slot23__f81() { const_cast<Player*>(this)->unobservedSlot23(); }  // slot 23, character-finish-thrown-out
    void slot23__f82() { const_cast<Player*>(this)->unobservedSlot23(); }  // slot 23, character-drive
    void slot24__f81() { const_cast<Player*>(this)->unobservedSlot24(); }  // slot 24, character-finish-thrown-out
    void slot24__f82() { const_cast<Player*>(this)->unobservedSlot24(); }  // slot 24, character-drive
    void slot25__f81() { const_cast<Player*>(this)->unobservedSlot25(); }  // slot 25, character-finish-thrown-out
    void slot25__f82() { const_cast<Player*>(this)->unobservedSlot25(); }  // slot 25, character-drive
    void slot26__f81() { const_cast<Player*>(this)->unobservedSlot26(); }  // slot 26, character-finish-thrown-out
    void slot26__f82() { const_cast<Player*>(this)->unobservedSlot26(); }  // slot 26, character-drive
    void slot27__f81() { const_cast<Player*>(this)->unobservedSlot27(); }  // slot 27, character-finish-thrown-out
    void slot27__f82() { const_cast<Player*>(this)->unobservedSlot27(); }  // slot 27, character-drive
    void slot28__f81() { const_cast<Player*>(this)->unobservedSlot28(); }  // slot 28, character-finish-thrown-out
    void slot28__f82() { const_cast<Player*>(this)->unobservedSlot28(); }  // slot 28, character-drive
    void slot29__f81() { const_cast<Player*>(this)->unobservedSlot29(); }  // slot 29, character-finish-thrown-out
    void slot29__f82() { const_cast<Player*>(this)->unobservedSlot29(); }  // slot 29, character-drive
    void slot30__f81() { const_cast<Player*>(this)->unobservedSlot30(); }  // slot 30, character-finish-thrown-out
    void slot30__f82() { const_cast<Player*>(this)->unobservedSlot30(); }  // slot 30, character-drive
    void slot31__f81() { const_cast<Player*>(this)->unobservedSlot31(); }  // slot 31, character-finish-thrown-out
    void slot31__f82() { const_cast<Player*>(this)->unobservedSlot31(); }  // slot 31, character-drive
    void slot32__f81() { const_cast<Player*>(this)->unobservedSlot32(); }  // slot 32, character-finish-thrown-out
    void slot32__f82() { const_cast<Player*>(this)->unobservedSlot32(); }  // slot 32, character-drive
    void slot33__f81() { const_cast<Player*>(this)->unobservedSlot33(); }  // slot 33, character-finish-thrown-out
    void slot33__f82() { const_cast<Player*>(this)->unobservedSlot33(); }  // slot 33, character-drive
    void slot34__f81() { const_cast<Player*>(this)->unobservedSlot34(); }  // slot 34, character-finish-thrown-out
    void slot34__f82() { const_cast<Player*>(this)->unobservedSlot34(); }  // slot 34, character-drive
    void slot35__f81() { const_cast<Player*>(this)->unobservedSlot35(); }  // slot 35, character-finish-thrown-out
    void slot35__f82() { const_cast<Player*>(this)->unobservedSlot35(); }  // slot 35, character-drive
    void setCollisionMask(int mask);
    void justStoleCar(Vehicle* car);
    void _SetTarget(LevelObject* target, bool force);
    Character* character() { return (Character*)((unsigned char*)this + 4); }
    void delockTarget();
    void onObjectKilled(LevelObject* object);
    unsigned char _g708[0x10];
    Vehicle* lastUsedVehicle;  // +0x708
    unsigned char _g4f8[0x4f8 - 0x14 - S_Player];
    b2FilterData__f47 collisionFilter;  // +0x4f8 character-visibility
    unsigned char _g554[0x56];
    b2Body* body;  // +0x554 character-visibility
    unsigned char _g650[0xf8];
    union {
        struct { Character* m_lockedTarget; };  // +0x650 character-knock-out
        struct { LevelObject* target; };  // +0x650 character-physic-target-car
        struct { unsigned char _pz650[0x4]; };
    };
    unsigned char _g678[0x24];
    unsigned char _h67a[0x2];
    bool hasTarget;  // +0x67a character-physic-target-car
};

struct SpawnPoint {
    int type;
    glitch::core::vector3d<float> position;  // +4
    glitch::core::quaternion rotation;       // +0x10
};

class SpawnZone {
public:
    static SpawnPoint* GetClosestSpawnPoint(const glitch::core::vector3d<float>& position, int type,
        const LevelObject* object, bool any, bool water, bool air);
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    void drop(int id, glitch::scene::ISceneNode* node);
    int findOrCreatePool(const char* file, int count, glitch::collada::CColladaFactory* factory);
    glitch::scene::ISceneNode* grab(int id, LevelObject* owner, int flags, void*** userData);
};

class BehaviorManager {
public:
    static BehaviorManager* getInstance();
    const Behavior* getBehavior(int id) const;
    static const Behavior* SHUTDOWN;
    static const Behavior* DIE;
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void incrementMayhemPoints(int points);
    int unknown0;
    int level;  // +0x4
    unsigned char unknown8[0x5b];
    bool playerSeen;  // +0x63
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    bool isInWalkHud() const;
};

class AIController {
public:
    explicit AIController(LevelObject* object);
    ~AIController();
    void setBehavior(const Behavior* behavior);
    const Behavior* getBehavior() const;
    void update(int elapsed);
    void reset();
    unsigned char unobserved[0x188];
};

class b2Shape {
public:
    virtual void unknownSlot0();
    virtual int TestSegment(const b2XForm& xf, float* lambda, b2Vec2* normal, const b2Segment& segment,
                            float maxLambda) const;  // slot 1 (+4)

    int m_type;  // +0x4 character-move-covered
    b2Shape* m_next;  // +0x8 character-collisions-splash-kick
    b2Body* m_body;  // +0xc character-aoe-damage
    unsigned char _g20[0x10];
    union {
        struct { unsigned char _p235[0x2]; b2FilterData__f22 m_filter; };  // +0x22 character-collisions-splash-kick
        struct { unsigned char _p236[0x2]; b2FilterData__f47 m_filter__f47; };  // +0x22 character-visibility
        struct { unsigned char _pz20[0x8]; };
    };
    bool m_isSensor;  // +0x28
};

class b2PolygonShape : public b2Shape {
public:
    unsigned char _g28[0xc];
    b2OBB m_obb;  // +0x38 character-move-covered
    b2Vec2 m_vertices[4];  // +0x58
    b2Vec2 m_normals[4];
    b2Vec2 m_coreVertices[4];
    int m_vertexCount;  // +0xb8
};

class b2CircleShape : public b2Shape {
public:
    unsigned char _g28[0x4];
    b2Vec2 m_localPosition;  // +0x30
};

struct b2AABB {
    b2Vec2 lowerBound;
    b2Vec2 upperBound;
};

class b2World {
public:
    int Query(const b2AABB& aabb, b2Shape** shapes, int maxCount);
    void Refilter(b2Shape* shape);
    void DestroyBody(b2Body* body);
    b2Body* CreateBody(const b2BodyDef* def);
};

static const char kCharacterSFXManagerFile[] = "..\\..\\..\\project_vs2008/..\\sources/IO/Audio/CharacterSFXManager.h";

class CharacterSFXManager {
public:
    static CharacterSFXManager* s_instance;
    CharacterSFXManager();
    __attribute__((noinline)) static CharacterSFXManager* getInstance()
        {
            if (!s_instance)
                s_instance = new (kCharacterSFXManagerFile, 48, 1)
                    CharacterSFXManager();
            return s_instance;
        }
    void playSFX(Character* character, int id) const;
    void playMeleeWooshSFX(Character* character, int combo) const;
    void playMeleeAttackSFX(Character* character, int combo) const;
    unsigned char _size[0x14];
};

class FactionsManager {
public:
    bool isFriendly(int first, int second);
    static FactionsManager* getInstance();
    bool isHostile(int first, int second);
    int getReputationLevel(int first, int second);
};

class CameraController {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual Vector3 getRight() const;  // slot 5
};

class CameraManager {
public:
    static CameraManager* getInstance();
    const Vector3& getLookAt() const;
    const Vector3& getPosition() const;
    void enterMode(int mode, LevelObject* target, float blend, int flags);
    Camera* camera;  // +0x0 character-update-cover-movement-direction
    int unknown4;
    CameraController* controller;  // +0x8 character-use-weapon
};

class NPC {
public:
    void notifyTargeted(bool targeted, Character* by);
};

class AchievementManager {
public:
    static AchievementManager* s_achievementManager;
    void recordAllCar(int car);
    void recordCarStolen(int car);
    void recordNumPplBurntStat();
    void recordDeath(Character& character);
    void recordFallToDeath();
    void recordRanOverPed();
};

class Box2DUserInfo {
public:
    ~Box2DUserInfo();
    static void Free(void* pointer);
    Box2DUserInfo(LevelObject* owner, float, float, float, float, bool, void*, float, float);
    LevelObject* m_owner;  // +0x0 character-aoe-damage
    float bottom;  // +0x4
    float height;  // +0x8 character-climb
    unsigned char _g14[0x8];
    bool active;  // +0x14
    int segmentIndex;  // +0x18
    unsigned char _end[0x8];
};

class CControlManager {
public:
    void exitVehicle(bool animated);
    bool isLocked() const;
    void lock();
    void unlock();
    void enterSniping(bool animated);
    void exitSniping(bool animated, bool force);
    bool isInTransition();
};

struct b2BodyDef {
    b2BodyDef()
    {
        massData.center.SetZero();
        massData.mass = 0.0f;
        massData.I = 0.0f;
        userData = 0;
        position.Set(0.0f, 0.0f);
        angle = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        isSleeping = false;
        fixedRotation = false;
        isBullet = false;
    }
    b2MassData massData;
    void* userData;
    b2Vec2 position;
    float angle;
    float linearDamping;
    float angularDamping;
    bool allowSleep;
    bool isSleeping;
    bool fixedRotation;
    bool isBullet;
};

// Shared header statics; their dynamic initialisation is the TU's static initializer. Retail keeps
// them and their tables in the plain .bss and .rodata sections, one block with shared anchors each,
// so they are placed there explicitly; the rest of the file is built with -fdata-sections.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf __attribute__((section(".bss")))(0.5f, 0.5f, 0.5f);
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

static const int civ_vehicle_trans[] __attribute__((section(".rodata"))) = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] __attribute__((section(".rodata"))) = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] __attribute__((section(".rodata"))) = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle __attribute__((section(".bss")))(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle __attribute__((section(".bss")))(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle __attribute__((section(".bss")))(scripted_vehicle_trans, 18);

}
}

struct b2ShapeDef {
    b2ShapeDef()
    {
        type = e_unknownShape;
        userData = 0;
        friction = 0.2f;
        restitution = 0.0f;
        density = 0.0f;
        filter.categoryBits = 0x0001;
        filter.maskBits = 0xFFFF;
        filter.groupIndex = 0;
        isSensor = false;
    }
    virtual ~b2ShapeDef() {}
    b2ShapeType type;
    void* userData;
    float friction;
    float restitution;
    float density;
    bool isSensor;
    b2FilterData__f56 filter;
};

struct b2CircleDef : public b2ShapeDef {
    b2CircleDef()
    {
        type = e_circleShape;
        localPosition.SetZero();
        radius = 1.0f;
    }
    b2Vec2 localPosition;
    float radius;
};

namespace glitch {
namespace video {
class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : b(blue), g(green), r(red), a(alpha) {}

    unsigned char b, g, r, a;
};
}
}

// A segment of the level mesh. Types 4 and 5 can be used as cover.
struct SSegmentExt {
    int getType() const { return type; }
    short type;
};

class BatchMesh {
public:
    void grab() { ++referenceCount; }
    void drop() const { reinterpret_cast<const glitch::IReferenceCounted*>(this)->drop(); }
    const SSegmentExt* getSegment(int index) const
    {
        if (index == -1)
            return 0;
        return *reinterpret_cast<SSegmentExt**>(segments + segmentStride * index + 44);
    }

    void* dispatch;
    int referenceCount;
    char* segments;  // +0x8
    unsigned char unknown12[100];
    int segmentStride;  // +0x70
};

namespace boost {
template<class T> class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr& other) : p(other.p)
    {
        if (p)
            p->grab();
    }
    ~intrusive_ptr()
    {
        if (p)
            p->drop();
    }
    T* operator->() const { return p; }

private:
    T* p;
};
}

class GS3DStuff {
public:
    static boost::intrusive_ptr<BatchMesh> s_batchMesh;
    static void drawAABB(const b2AABB& aabb, glitch::video::SColor color);
    static void drawPoint(glitch::core::vector3d<float> point, float height, float size, glitch::video::SColor color);
    static void drawLine(glitch::core::vector3d<float> from, glitch::core::vector3d<float> to, float height,
        glitch::video::SColor color);
    static void* FindAMesh(glitch::scene::ISceneNode* node);
    static unsigned int s_dt;
    static void draw3DLineBuffered(const Vector3& origin, const Vector3& endpoint, glitch::video::SColor color);
    static void drawShape(b2Shape* shape, glitch::video::SColor color);
    static void drawSegment(b2Segment segment, float height, glitch::video::SColor color);
    static int TestSegment(const b2PolygonShape& shape, const b2XForm& xf, float* lambda, b2Vec2* normal,
                           const b2Segment& segment, float maxLambda);
};

class WeaponManager {
public:
    static WeaponManager* const s_weaponManager;
    static Weapon* createWeapon(int id);
    void lockWeapon(int weapon, WeaponInfos& infos);
    void unlockWeapon(int weapon, WeaponInfos& infos, bool notify);
    bool isWeaponUsableFromVehicle(Character& character, Weapon* weapon);
};

template<class T> class GameAllocator {};

namespace std {
template<class T> class allocator {
public:
    void deallocate(T* pointer, unsigned int count);
};
struct __true_type {};

// STLport keeps the end of the storage in a proxy that derives from the allocator.
template<class T> struct _STLP_alloc_proxy : public allocator<T> {
    _STLP_alloc_proxy(T* data) : _M_data(data) {}

    T* _M_data;
};

// The STLport vector, with the members that this unit uses.
template<class T> class vector<T, allocator<T> > {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            endOfStorage.deallocate(start, endOfStorage._M_data - start);
    }

    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
    void resize(unsigned int count, const T& value = T());

private:
    T* start;
    T* finish;
    _STLP_alloc_proxy<T> endOfStorage;
};

// push_back appends one element through this helper. The Character* vector calls the local clone
// that retail made of _M_insert_overflow with the last three arguments constant (0x313c20).
template<class T> void appendOverflow(vector<T, GameAllocator<T> >& v, T* position, const T& value)
{
    v._M_insert_overflow(position, value, __true_type(), 1, true);
}
static void insertCharacterOverflow(vector<Character*, GameAllocator<Character*> >& v, Character** position, Character* const& value);
inline void appendOverflow(vector<Character*, GameAllocator<Character*> >& v, Character** position, Character* const& value)
{
    insertCharacterOverflow(v, position, value);
}
template<class T> class vector<T, GameAllocator<T> > {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    vector(const vector& other);
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }

    unsigned int size() const { return finish - start; }
    const T& operator[](unsigned int index) const { return start[index]; }
    T* begin() { return start; }
    T* end() { return finish; }
    T* erase(T* first, T* last)
    {
        if (first != last)
            finish = first;
        return first;
    }
    void insert(T* position, unsigned int count, const T& value) { _M_fill_insert(position, count, value); }
    void resize(unsigned int count, const T& value = T())
    {
        if (count < size())
            erase(begin() + count, end());
        else
            insert(end(), count - size(), value);
    }
    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            appendOverflow(*this, finish, value);
        }
    }
    void _M_fill_insert(T* position, unsigned int count, const T& value);
    void _M_insert_overflow(T* position, const T& value, const __true_type& trivial, unsigned int count, bool atEnd);

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

namespace glitch {
namespace collada {
class CColladaFactory {
};

struct SGeometry {
    int unknown0;
    const char* name;
};

struct SLibraries {
    unsigned char unknown0[0x64];
    unsigned int geometryCount;
};

struct SCollada {
    unsigned char unknown0[0x20];
    SLibraries* libraries;
};

struct CResFile {
    unsigned char unknown0[0x24];
    SCollada* collada;
};

class CColladaDatabase {
public:
    CColladaDatabase(const char* file, CColladaFactory* factory);
    scene::ISceneNode* constructScene(video::IVideoDriver* driver, bool shared) const;
    const SGeometry* getGeometry(int index) const;
    ISceneNodeAnimator* constructAnimator() const;
    CColladaDatabase() : resource(0), factory(&DefaultFactory) {}
    CColladaDatabase(const CColladaDatabase& other);
    ~CColladaDatabase();
    CColladaDatabase& operator=(const CColladaDatabase& other);

    static CColladaFactory DefaultFactory;

    CResFile* resource;
    CColladaFactory* factory;
};
}
}

extern "C" void* memmove(void* destination, const void* source, unsigned int size);
void* CustomAlloc(unsigned int size);

namespace std {
template<class T> inline const T& (max)(const T& a, const T& b) { return a < b ? b : a; }

template<class T> inline T* __copy_trivial(const T* first, const T* last, T* result)
{
    unsigned int size = reinterpret_cast<const char*>(last) - reinterpret_cast<const char*>(first);
    if (__builtin_expect(size != 0, 1))
        return reinterpret_cast<T*>(static_cast<char*>(memmove(result, first, size)) + size);
    return result;
}

template<class T> inline T* __fill_n(T* first, unsigned int count, const T& value)
{
    for (; count > 0; --count, ++first)
        *first = value;
    return first;
}

template<class T> inline void vector<T, GameAllocator<T> >::_M_insert_overflow(T* position, const T& value,
    const __true_type&, unsigned int count, bool atEnd)
{
    const unsigned int oldSize = size();
    unsigned int length = oldSize + (max)(oldSize, count);
    T* newStart = static_cast<T*>(CustomAlloc(length * sizeof(T)));
    T* newFinish = __copy_trivial(start, position, newStart);
    newFinish = __fill_n(newFinish, count, value);
    if (!atEnd)
        newFinish = __copy_trivial(position, finish, newFinish);
    CustomFree(start, 0);
    start = newStart;
    finish = newFinish;
    endOfStorage = newStart + length;
}

// Defined out of line in the retail unit.
template<> void vector<const char*, GameAllocator<const char*> >::_M_insert_overflow(const char** position,
    const char* const& value, const __true_type& trivial, unsigned int count, bool atEnd);
}

namespace std {
static __attribute__((noinline)) void insertCharacterOverflow(vector<Character*, GameAllocator<Character*> >& v, Character** position, Character* const& value)
{
    v._M_insert_overflow(position, value, __true_type(), 1, true);
}
}

class AllInOneDefinition {
public:
    int GetMeshIdx(const char* name) const;

    const char* file;
    unsigned int count;
    int unknown8;
    glitch::collada::CColladaDatabase database;  // +0xc
    std::vector<const char*, GameAllocator<const char*> > meshNames;  // +0x14
};

struct AllInOneAnimation {
    AllInOneAnimation() : root(0), mesh(0), shadow(0), animationSet(0), treeSelector(0) {}

    glitch::scene::ISceneNode* root;
    void* mesh;
    glitch::scene::ISceneNode* shadow;
    glitch::scene::ISceneNode* head;
    int unknown16;
    SceneAnimationSet* animationSet;
    AnimatorTreeSelector* treeSelector;
};

class AllInOneInfo {
public:
    AllInOneInfo()
    {
        inUse = false;
        node = 0;
        rootNode = 0;
        shadowNode = 0;
    }
    __attribute__((used, noinline)) ~AllInOneInfo();
    void Construct(AllInOneDefinition& definition);

    bool inUse;
    glitch::scene::ISceneNode* node;
    std::vector<glitch::scene::ISceneNode*, GameAllocator<glitch::scene::ISceneNode*> > meshes;
    glitch::scene::ISceneNode* rootNode;
    glitch::scene::ISceneNode* shadowNode;
    AllInOneAnimation animation;  // +0x1c
};

// Drops a node. The first child that carries all-in-one data is detached, hidden and given back for reuse.
bool dropAllInOne(glitch::scene::ISceneNode* node)
{
    if (!node)
        return false;
    if (node->getUserPointer()) {
        for (glitch::scene::SceneNodeIterator it = node->children.begin(); it != node->children.end(); ++it) {
            glitch::scene::ISceneNode* child = &*it;
            AllInOneInfo* info = static_cast<AllInOneInfo*>(child->getUserPointer());
            if (info) {
                child->setUserPointer(0);
                child->setVisible(false);
                node->drop();
                info->inUse = false;
                return true;
            }
        }
    }
    node->drop();
    return false;
}

// push_back has several callers in the retail unit. The explicit instantiation declaration keeps
// GCC from inlining it early, as it does with a function that has a single caller.
extern template void std::vector<const char*, GameAllocator<const char*> >::push_back(const char* const&);
extern template void std::vector<glitch::scene::ISceneNode*, GameAllocator<glitch::scene::ISceneNode*> >::
    _M_insert_overflow(glitch::scene::ISceneNode** position, glitch::scene::ISceneNode* const& value,
    const std::__true_type& trivial, unsigned int count, bool atEnd);

void InitAllInOnes();

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    static CLightFactory* getInstance();
};

struct MemStat {
    int values[2];
};

void GetMemStat(MemStat& stat);

static const char kCharacterMeshPrefix[] = "char_";
static const char kRootNodeName[] = "root-node";
static const char kBipNodeName[] = "Bip01-node";
static const char kShadowNodeName[] = "shadow-node";

glitch::video::IVideoDriver* GetVideoDriver();

bool gUseAllInOneAnims = true;
bool gTempFirstTime = true;

// The four all-in-one scenes and the number of characters that each one holds.
static const char kPedestriansFemaleFile[] = "./char_pedestrians_female.bdae";
static const char kPedestriansMaleFile[] = "./char_pedestrians_male.bdae";
static const char kCutscenesFemaleFile[] = "./char_cutscenes_female.bdae";
static const char kCutscenesMaleFile[] = "./char_cutscenes_male.bdae";

AllInOneDefinition gAllInOneDefinitions[4] = {
    {kPedestriansFemaleFile, 6, 30},
    {kPedestriansMaleFile, 8, 8},
    {kCutscenesFemaleFile, 3, 8},
    {kCutscenesMaleFile, 3, 8},
};
std::vector<AllInOneInfo*, std::allocator<AllInOneInfo*> > gAllInOnes[4];

extern "C" double sin(double);
extern "C" double cos(double);
extern "C" float acosf(float);
extern "C" float cosf(float);
extern "C" float sqrtf(float);

template<class T> void glitch::core::vector3d<T>::rotateXYBy(double degrees, const vector3d<T>& center)
{
    degrees *= 3.14159265358979323846 / 180.0;
    const T cs = (T)cos(degrees);
    const T sn = (T)sin(degrees);
    X -= center.X;
    Y -= center.Y;
    set((T)(X * cs - Y * sn), (T)(X * sn + Y * cs), Z);
    X += center.X;
    Y += center.Y;
}

extern "C" void* memcpy(void* destination, const void* source, unsigned int size);

namespace glitch {
namespace core {
template<class T>
inline CMatrix4<T>& CMatrix4<T>::makeIdentity()
{
    memset(M, 0, 16 * sizeof(T));
    M[0] = M[5] = M[10] = M[15] = (T)1;
    definitelyIdentityMatrix = true;
    return *this;
}

template<class T>
inline CMatrix4<T>& CMatrix4<T>::operator=(const CMatrix4<T>& other)
{
    memcpy(M, other.M, sizeof(M) + sizeof(definitelyIdentityMatrix));
    return *this;
}

template<class T>
CMatrix4<T>::CMatrix4(const CMatrix4<T>& other, eConstructor constructor) : definitelyIdentityMatrix(false)
{
    switch (constructor) {
    case EM4CONST_IDENTITY:
        makeIdentity();
        break;
    case EM4CONST_NOTHING:
        break;
    case EM4CONST_COPY:
        *this = other;
        break;
    case EM4CONST_TRANSPOSED:
        other.getTransposed(*this);
        break;
    case EM4CONST_INVERSE:
        if (!other.getInverse(*this))
            memset(M, 0, 16 * sizeof(T));
        break;
    case EM4CONST_INVERSE_TRANSPOSED:
        if (!other.getInverse(*this))
            memset(M, 0, 16 * sizeof(T));
        else
            *this = getTransposed();
        break;
    }
}

inline quaternion& quaternion::set(float x, float y, float z)
{
    double angle;

    angle = x * 0.5;
    const double sr = sin(angle);
    const double cr = cos(angle);

    angle = y * 0.5;
    const double sp = sin(angle);
    const double cp = cos(angle);

    angle = z * 0.5;
    const double sy = sin(angle);
    const double cy = cos(angle);

    const double cpcy = cp * cy;
    const double spcy = sp * cy;
    const double cpsy = cp * sy;
    const double spsy = sp * sy;

    X = (float)(sr * cpcy - cr * spsy);
    Y = (float)(cr * spcy + sr * cpsy);
    Z = (float)(cr * cpsy - sr * spcy);
    W = (float)(cr * cpcy + sr * spsy);

    return normalize();
}
}
}

// Stand-in for the IPA-CP clone GCC makes of quaternion::set(0, 0, z) in the
// retail TU (a LOCAL function at 0x313269, 200 bytes). With only part of the TU
// present GCC inlines set instead, so this file-local function is linked at the
// clone's retail address as an uncredited, byte-verified local extra (got-tools
// item F). It returns a reference, as set does: that decides the argument order
// before the call in Character::rotate.
static __attribute__((noinline)) glitch::core::quaternion& setAroundZ(glitch::core::quaternion& rotation, float z)
{
    return rotation.set(0.0f, 0.0f, z);
}

inline glitch::core::quaternion::quaternion(eRotationZ, float z)
{
    setAroundZ(*this, z);
}

static inline glitch::core::quaternion rotationAroundZ(float z)
{
    return glitch::core::quaternion(glitch::core::quaternion::ROTATION_Z, z);
}

// ---- functions

// Scene node pools of the effects, -1 while they are not loaded.
int Character::s_bloodpuddle = -1;
int Character::s_bloodsplash = -1;
bool Character::b_isBloodOn = true;
bool Character::b_isFireOn = true;
int Character::s_bigWaterSplash = -1;
int Character::s_smallWaterSplash = -1;
glitch::scene::ISceneNode* Character::m_bloodSplash;

bool Character::turnToward(CameraVector direction,float step)
{
    const float dot = GetRight().dotProduct(direction);
    const float sign = dot > 0.0f ? 1.0f : -1.0f;
    const float radiansPerDegree = 0.017453292519943295f;
    sceneNode->setRotation(sceneNode->getRotation()
        * rotationAroundZ(sign * step * -radiansPerDegree));
    return GetFront().dotProduct(direction) < -0.99f;
}

bool Character::turnTowardTarget(LevelObject* object,float step)
{
    CameraVector direction = GetPosition() - object->GetPosition();
    direction.normalize();
    const CameraVector right = GetRight();
    const float dot = right.dotProduct(direction);
    const float sign = dot > 0.0f ? 1.0f : -1.0f;
    const float radiansPerDegree = 0.017453292519943295f;
    sceneNode->setRotation(sceneNode->getRotation()
        * rotationAroundZ(sign * step * -radiansPerDegree));
    return dot < 0.01f && dot > -0.01f;
}

void Character::startTurn(float speed)
{
    const glitch::core::vector3d<float> direction = turnDirection;
    if (direction.getLengthSQ() > 0.0f) {
        turnSpeed = speed;
        turning = true;
        
        setAnimation2(141,1.0f,false,6,125,0);
    }
}

bool Character::isFacingTarget(LevelObject* object) const
{
    
    const float threshold = GameObjectManager::isVehicle(object) ? 0.95f : 0.99f;
    CameraVector direction = object->GetPosition() - GetPosition();
    direction.Z = 0.0f;
    direction.normalize();
    CameraVector front = GetFront();
    front.Z = 0.0f;
    front.normalize();
    
    return threshold < front.dotProduct(direction);
}

void Character::closeVehicleDoorFromInside(bool left)
{
    if (!vehicle)
        return;

    glitch::scene::ISceneNode* parent = vehicle->doorParentNode;
    if (parent)
        reparentNodeAndInheritOrientation(parent, sceneNode);

    int sourceAnimation;
    if (left) {
        doorIndex = 1;
        sourceAnimation = vehicle->getLeftCloseDoorFromInsideAnimation();
    } else {
        doorIndex = 2;
        sourceAnimation = vehicle->getRightCloseDoorFromInsideAnimation();
    }

    if (!vehicle->dispatch__f4()->isDoorOpened(vehicle, left))
        return;

    const int closeDoorAnimation = 142;
    AnimationManager::getInstance()->switchAnimation(animationSet, closeDoorAnimation,
                                                      animationSet, sourceAnimation);
    dispatch__f4()->setAnimation2(this, closeDoorAnimation, 1.0f, false, 0, 0, 0);
    vehicle->closeDoor(left);
}

void Character::openVehicleDoor(bool left)
{
    if (!vehicle)
        return;

    
    
    if (isPlayer())
        dispatch__f5()->setWeapon(this, 1);
    else
        changeWeapon(1);

    vehicle->immobilize();
    if (left) {
        if (vehicle->isDoorClosed(true)) {
            
            dispatch__f5()->setAnimation2(this, 31, 1.0f, false, 6, 125, 0);
            vehicle->openDoor(true);
        }
    } else if (vehicle->isDoorClosed(false)) {
        dispatch__f5()->setAnimation2(this, 32, 1.0f, false, 6, 125, 0);
        vehicle->openDoor(false);
    }
}

// Throws the driver out of the vehicle that this character is about to take.
void Character::throwOutDriver(bool left)
{
    if (!vehicle || !vehicle->m_driver)
        return;

    // Inferred: the three null tests marked here are redundant. GCC removes them, but retail's block order needs them.
    // They probably come from inline helpers.
    if (vehicle)
        vehicle->immobilize();
    Character* driver = vehicle->m_driver;
    physics->SetPhysicInfo(*vehicle->physics, 0, 0);
    if (!driver->isCurrentPlayer()) {
        if (!driver->m_collisionBody__f8)
            driver->objectFlags |= 0x80;
        driver->aiSetTarget(this);
        if (GameObjectManager::isCop(driver)) {
            if (driver)  // inferred
                WantedLevelManager::getInstance()->incrementMayhemPoints(7);
        }
    }

    AnimationManager* manager = AnimationManager::getInstance();
    manager->getDrivingAnimList(*this, *vehicle);
    if (left) {
        manager->switchAnimation(animationSet, 160, manager->getAnimationSet(vehicle->m_animationSetId), 160);
        if (AnimationManager::getInstance()->getAnimation(animationSet, 160) > 0)
            setAnimation2(160, 1.0f, false, 6, 125, 0);
        driver->doorIndex = 1;
    } else if (this && vehicle->hasDoors() && isSeatedInVehicle()) {  // inferred: the test of `this`
        vehicle->openDoorFromInside(true);
    } else {
        manager->switchAnimation(animationSet, 160, manager->getAnimationSet(vehicle->m_animationSetId), 161);
        if (AnimationManager::getInstance()->getAnimation(animationSet, 161) > 0)
            setAnimation2(161, 1.0f, false, 6, 125, 0);
        driver->doorIndex = 2;
    }

    driver->movementFlags |= 0x40000000;
    if (GameObjectManager::isCop(this))
        driver->movementFlags |= 0x40000;
    driver->aiSetVehicle(vehicle);
    playSound(16);
}

void BloodSplashAnimCallback(glitch::scene::ITimelineController*, void* data)
{
    glitch::scene::ISceneNode* node = static_cast<glitch::scene::ISceneNode*>(data);
    glitch::scene::ITimelineController* timeline = reinterpret_cast<glitch::scene::ISceneNodeAnimator__f6*>(node->getAnimators().first->animator)->getTimelineCtrl();
    timeline->setCurrentTime(timeline->startTime__f23);
    timeline->setScale(0.0f);
}

void FireSplashAnimCallback(glitch::scene::ITimelineController*, void* data)
{
    glitch::scene::ISceneNode* node = static_cast<glitch::scene::ISceneNode*>(data);
    glitch::scene::ITimelineController* timeline = reinterpret_cast<glitch::scene::ISceneNodeAnimator__f6*>(node->getAnimators().first->animator)->getTimelineCtrl();
    timeline->setCurrentTime(timeline->startTime__f23);
    timeline->setScale(0.0f);
}

void particlesFXCallback(glitch::scene::ITimelineController* timeline, void*)
{
    if (timeline) {
        timeline->setCurrentTime(timeline->startTime__f23);
        timeline->setScale(0.0f);
    }
}

void Character::ejectFromVehicle(bool left)
{
    if (!vehicle)
        return;

    stateFlags |= 0x20;
    if (GameObjectManager::isMoto(vehicle))
        stateFlags |= 0x80000;
    else if (GameObjectManager::isHelicopter(vehicle))
        stateFlags |= 0x100000;
    reparentToWorld();
    resetCollisions();

    glitch::core::CMatrix4<float> transform(sceneNode->getRelativeTransformation__f7());
    transform[14] = vehicle->GetPosition().Z;
    sceneNode->setRelativeTransformation__f7(transform);
    stateFlags &= ~0x800000u;
    inVehicleTransition = false;
    stateFlags |= 0x10000;

    int animation;
    if (left)
        animation = vehicle->getLeftEjectAnimation();
    else
        animation = vehicle->getRightEjectAnimation();
    removeSubAnimation(0);
    if (!vehicle->animationLocked
        && AnimationManager::getInstance()->getAnimation(*reinterpret_cast<const Data::AnimationSet*>(animationSet__f7), animation) > 0) {
        setAnimation2(animation, 1.0f, false, 6, 125, 0);
        if (GameObjectManager::isCar(vehicle))
            playSound(27);
    } else {
        SetPosition(vehicle->getDoorPosition(left));
        stateFlags &= ~0x20u;
        inVehicleTransition = false;
    }

    if (this != vehicle->driver)
        return;
    vehicle->onDriverLeft();
    vehicle->setDriver(0);
}

inline void Character::setCameraOffset(const glitch::core::vector3d<float>& offset)
{
    cameraOffset = offset;
}

void Character::setTurnDirection(glitch::core::vector3d<float> direction)
{
    turnDirection = direction;
}

void Character::setDestination(const glitch::core::vector3d<float>& point, int limit)
{
    destinationPending = true;
    destination = point;
    destinationLimitSquared = limit * limit;
    destinationReached = false;
}

void Character::turnTowardTarget(float step)
{
    if (!target || isFacingTarget(target))
        return;
    turnTowardTarget(target, step);
}

void Character::disable()
{
    if (isEnabled()) {
        reparentToWorld();
        LevelObject::disable();
        dispatch__f8()->clean(this);
    }
}

void Character::goToIdle()
{
    if (isInAVehicle())
        return;
    if (!isCurrentMainAnimation(83))
        dispatch__f8()->setAnimation(this, 83, 1.0f, false, 6, 125, false);
}

// Puts the character at the door it uses (2 is the passenger door) and leaves the vehicle.
void Character::moveOutOfVehicle(bool)
{
    switch (doorIndex) {
    case 2:
        reparentNodeAndInheritOrientation(getVehicle()->passengerDoor, sceneNode);
        break;
    default:
        reparentNodeAndInheritOrientation(getVehicle()->driverDoor, sceneNode);
        break;
    }
    if (isPassenger())
        getVehicle()->removePassenger(this);
    else
        getVehicle()->setDriver(0);
    setVehicle(0);
    show(true);
    reparentToWorld();
    goToIdle();
    intentions = 0;
    movementFlags &= ~0x10000u;
    resetCollisions();
}

namespace {
inline unsigned int withMovementMode(unsigned int flags, unsigned int mode)
{
    
    const int upperFlags = static_cast<int>(flags) >> 8;
    const unsigned int preservedFlags = static_cast<unsigned int>(upperFlags) << 8;
    return preservedFlags | mode;
}
}

void Character::openVehicleDoorFromInside(bool left)
{
    dispatch__f9()->setVisible(this, false);
    if (vehicle->isDoorClosed(left))
        vehicle->openDoor(left);
}

void Character::initInVehicle(Vehicle* value)
{
    if (value->unknown28)
        lastVehicle = value;
    setVehicle(value);
    physics->SetPhysicInfo(*value->physics, 0, 0);
    value->setDriver(this);
    removeCollisions();
    startDriving();
    movementFlags |= 0x800000;
    aiSetVehicle(value);
    unknown1107 = true;
    unknown1648 = 1;
}

void Character::Stop()
{
    LevelObject::Stop();
    movementFlags = withMovementMode(movementFlags, 0);
    if (dispatch__f9()->isDead(this) || isInAVehicle()) {
        if (dispatch__f9()->getStopTarget(this)) {
            StopTarget* target = dispatch__f9()->getStopTarget(this);
            target->dispatch__f9()->stop(target);
        }
        return;
    }
    if (!isInDeepWater()) {
        dispatch__f9()->setAnimation(this, 83, 1.0f, false, 6, 125, false);
        dispatch__f9()->setAnimation(this, 91, 1.0f, false, 6, 125, false);
    } else {
        dispatch__f9()->setAnimation(this, 134, 1.0f, false, 6, 125, false);
    }
}

void Character::getUp()
{
    AnimationManager::getInstance()->switchAnimation(animationSetRef(), 103, animationSetRef(), 75);
    if (AnimationManager::getInstance()->getAnimation(animationSetRef(), 103) > 0) {
        dispatch__f10()->setAnimation(this, 103, 1.0f, false, 6, 125, false);
        unknown1452 = 0;
        unknown1449 = true;
    }
    resetCollisions();
    unknown1376 = 0;
}

void Character::setOnFire()
{
    if (isVisible()) {
        onFire = true;
        showFireSplash();
        fireStartTime = currentTime();
        fireTime = currentTime();
        burning = true;
        if (!isDead())
            shout(15);
    }
}

unsigned short Character::teleportToNearestTriangle(unsigned short triangle)
{
    if (isInAVehicle())
        dispatch__f96()->leaveVehicle(this, false);
    unsigned short newTriangle;
    vector3df destination = PhysicAttributes::GetRandomDestination(triangle, newTriangle,
        dispatch__f96()->getPosition(this), 0.0f, 0.0f);
    dispatch__f96()->setPosition(this, destination);
    glitch::core::quaternion rotation;
    const vector3df& up = vector3df(0.0f, 0.0f, 1.0f);
    const float* transform = (*reinterpret_cast<const SceneNodeDispatch__f96* const*>(sceneNode))
        ->getAbsoluteTransformation(sceneNode);
    rotation.rotationFromTo(up, vector3df(transform[8], transform[9], transform[10]));
    dispatch__f96()->setRotation(this, rotation * dispatch__f96()->getRotation(this));
    physics->Init(triangle, newTriangle, dispatch__f96()->getPosition(this));
    destination.Z = physics->GetHeight(destination, getHeight__f96(), 0, false);
    dispatch__f96()->setPosition(this, destination);
    goToIdle();
    return newTriangle;
}

glitch::core::vector3d<float> Character::GetPosition() const
{
    if (isInAVehicle())
        return vehicle->dispatch__f12()->GetPosition(vehicle);
    glitch::core::vector3d<float> position;
    if (state == 8) {
        glitch::core::vector3d<float> absolute = attachNode->getAbsolutePosition();
        position.X = absolute.X;
        position.Y = absolute.Y;
        position.Z = LevelObject::GetPosition().Z;
    } else {
        position = LevelObject::GetPosition();
    }
    return position;
}

// Inferred. The switch is never written, so GCC removes the test after the branches were estimated, and
// retail cannot show it.
static int s_ignoreVehicleDoors = 0;

// Inferred helper: picks the door of a vehicle that the character goes to. 0 means that no door can be used.
inline int Character::chooseDoor(Vehicle* car)
{
    if (doorIndex == 1)
        return 1;
    if (doorIndex != 2) {
        if (!isCurrentPlayer()) {
            if (car->m_driver) {
                if (FactionsManager::getInstance()->isFriendly(faction, car->m_driver->faction)) {
                    doorIndex = 2;
                    goto chosen;
                }
            }
        }
        const int door = reinterpret_cast<int (*)(Vehicle*, const Character&)>(
            (*reinterpret_cast<void* const* const*>(car))[59])(car, *this);  // getClosestEntryPoint()
        doorIndex = door;
        return door;
    }
chosen:
    return doorIndex;
}

void Character::setDestinationFromAIDestination(LevelObject* object)
{
    if ((GameObjectManager::isVehicle(object) || GameObjectManager::isCharacter(object)) && !object->sceneNode)
        destinationPending = false;
    if (GameObjectManager::isVehicle(object)) {
        Vehicle* car = static_cast<Vehicle*>(object);
        if (s_ignoreVehicleDoors) {
        noDoor:
            destinationPending = false;
            return;
        }
        const int door = chooseDoor(car);
        if (!door)
            goto noDoor;
        const vector3df position = car->getDoorPosition(door);
        destination = position;
        if (position.X == -1.0f && position.Y == -1.0f && position.Z == -1.0f)
            destinationPending = false;
        else
            destinationPending = true;
    } else {
        destination = object->GetPosition();
        destinationPending = true;
    }
}

void Character::teleportShapeToVehicle()
{
    if (getBody() && getVehicle()) {
        glitch::core::vector3d<float> door = vehicle->getDoorPosition(1);
        getBody()->SetXForm(b2Vec2(door.X / 100.0f, door.Y / 100.0f), 0.0f);
    }
}

glitch::core::vector3d<float> Character::getLinearVelocity() const
{
    if (isInAVehicle()) {
        return glitch::core::vector3d<float>(getVehicle()->getBody()->linearVelocity.x,
                                             getVehicle()->getBody()->linearVelocity.y, 0.0f);
    }
    return glitch::core::vector3d<float>(getBody()->linearVelocity.x,
                                         getBody()->linearVelocity.y, 0.0f);
}

// Speed of the physics body in kilometres per hour. The name is descriptive; no original name is known.
inline float getBodySpeed(const LevelObject* object)
{
    const b2Body* body = object->getBody();
    const float x = body->linearVelocity.x;
    const float y = body->linearVelocity.y;
    return sqrtf(x * x + y * y) / 1000.0f * 3600.0f;
}

// Low-pass filter over the speed of the character or of the vehicle it is in.
void Character::filterSpeed(int)
{
    const float speed = isInAVehicle() ? getBodySpeed(getVehicle()) : getBodySpeed(this);
    filteredSpeed = speed * 0.0100000007f + filteredSpeed * 0.99f;
}

void Character::setDriveRecklessly(bool reckless)
{
    if (reckless) {
        if (vehicle)
            vehicle->driveRecklessly();
        movementFlags |= 4;
    } else {
        if (vehicle)
            vehicle->clearChase();
        movementFlags &= ~4u;
    }
}

void Character::bumpManeuver()
{
    destination = bumpTarget->dispatch__f15()->GetPosition(bumpTarget);
    if (movementFlags & 0x40)
        maneuver = 4;
}

void Character::hurdle(glitch::core::vector3d<float> target)
{
    turnToward(dispatch__f16()->GetPosition(this) - target, false);
    hurdling = true;
}

inline __attribute__((used)) void Lock::animate()
{
    reinterpret_cast<glitch::scene::ISceneNodeAnimator__f17*>(node->getAnimators().first->animator)->getController()->setTime(0);
}

bool Character::isPlayer() const
{
    return s_type[typeIndex] == LEVEL_OBJECT_TYPE_PLAYER;
}

bool Character::isInWater() const
{
    return reinterpret_cast<PhysicMaterialInfo*>(physics->planes)->materialType == PhysicAttributes::MATERIAL_TYPE_WATER;
}

bool Character::isCurrentPlayer() const
{
    return Player::s_player == this;
}

void Character::stopFire()
{
    if (b_isFireOn && fireObjects)
        freeFireObjects();
}

void Character::freeFireObjects()
{
    if (b_isFireOn) {
        SceneNodeManager::getInstance()->drop(fireNodeId, fireNode);
        fireNodeId = -1;
        fireNode->slot18__f20(0);
        fireNode = 0;
    }
}

void Character::loadFireObjects(const char* file)
{
    if (b_isFireOn)
        fireNodeId = SceneNodeManager::getInstance()->findOrCreatePool(file, 8, 0);
}

void Character::freeWaterObjects()
{
    SceneNodeManager::getInstance()->drop(s_bigWaterSplash, 0);
    SceneNodeManager::getInstance()->drop(s_smallWaterSplash, 0);
    s_bigWaterSplash = -1;
    s_smallWaterSplash = -1;
}

void Character::loadWaterObjects(const char* bigSplash, const char* smallSplash)
{
    s_bigWaterSplash = SceneNodeManager::getInstance()->findOrCreatePool(bigSplash, 8, 0);
    s_smallWaterSplash = SceneNodeManager::getInstance()->findOrCreatePool(smallSplash, 8, 0);
}

void Character::freeBloodObjects()
{
    if (b_isBloodOn) {
        SceneNodeManager::getInstance()->drop(s_bloodpuddle, 0);
        SceneNodeManager::getInstance()->drop(s_bloodsplash, m_bloodSplash);
        s_bloodpuddle = -1;
        s_bloodsplash = -1;
        m_bloodSplash = 0;
    }
}

void Character::loadBloodObjects(const char* puddle, const char* splash)
{
    if (b_isBloodOn) {
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        s_bloodpuddle = manager->findOrCreatePool(puddle, 8, CLightFactory::getInstance());
        manager = SceneNodeManager::getInstance();
        s_bloodsplash = manager->findOrCreatePool(splash, 8, CLightFactory::getInstance());
    }
}

static const char kFireObjectsFile[] = "./p_fire_00.bdae";

void Character::init()
{
    EventManager* events = EventManager::s_eventManager;
    events->attach(22, this);
    events->attach(21, this);
    removeMainAnimation(0);
    unknown1452 = 0;
    health = maxHealth;
    LevelObject::m_flags &= ~0x10;
    movementFlags = 0;
    gunshotHeard = false;
    unknown1444 = false;
    unknown1445 = false;
    m_thrown = false;
    unknown1119 = true;
    unknown1449 = false;
    unknown1106 = false;
    destinationPending = false;
    destinationReached = false;
    lastCombatTime = 0;
    lastMeleeTime = 0;
    lastShotTime = 0;
    aimTime = 0;
    turnPending = false;
    m_flinching = false;
    unknown1447 = false;
    knockedOut = false;
    m_meleeActive = false;
    unknown1118 = false;
    m_meleeTarget = 0;
    m_meleeCombo = -1;
    m_flinchVariant = -1;
    m_lastFlinchVariant = -1;
    maneuver = 0;
    crashSide = 2;
    aiSetDestination(0);
    state__f62 = FALL_NONE;
    unknown1160 = 0.0f;
    isShutDown = false;
    unknown1185 = false;
    unknown1188 = -5000;
    intentions = 0;
    aiController->setBehavior(BehaviorManager::getInstance()->getBehavior(behaviorId));
    aiController->reset();
    loadFireObjects(kFireObjectsFile);
    doorIndex = 0;
    unknown1752 = 0;
    seatedInVehicle = false;
    if (coverEntered && cover)
        cover->slot->marker->active = false;
    coverEntered = false;
    coverMoving = true;
    coverMovingLeft = false;
    coverMovingRight = false;
    coverAnimation = 4;
    coverDirection = -1;
    coverAngle = 0.0f;
    cover = 0;
    unknown1108 = true;
    unknown1380 = 0;
    for (int i = 0; i < 39; ++i)
        unknown1500[i] = -1;
    m_mainClip.reset();
    m_subClip.reset();
    if (!GameObjectManager::isCritter(this))
        AnimationManager::getInstance()->resetCombatAnimList(*this);
    setAnimation2(83, 1.0f, false, 6, 125, 0);
    setAnimation2(91, 1.0f, false, 6, 125, 0);
    fightAllowed = true;
    unknown1118 = true;
    fightPlayerAllowed = true;
    coverLocked = false;
    removeBloodPuddle();
}

void Character::OnSpawn()
{
    if (s_nodePoolID[m_type] != 255 && !sceneNode)
        grabSceneNode(0, 0);
    LevelObject::m_flags |= 2;
    LevelObject::OnSpawn();
    sceneNode->setVisible(true);
    m_shadow->setVisible(true);
    init();
    setAnimation2(83, 1.0f, false, 0, 0, 0);
    setAnimation2(91, 1.0f, false, 0, 0, 0);
}

void Character::hearGunshot()
{
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        if (s_type[object->type] == LEVEL_OBJECT_TYPE_CHARACTER)
            static_cast<Character*>(object)->setHeardGunshot(true);
    }
}

void Character::shutDown(bool shutDown)
{
    if (shutDown)
        aiController->setBehavior(BehaviorManager::SHUTDOWN);
    else
        aiController->setBehavior(BehaviorManager::getInstance()->getBehavior(behaviorId));
    isShutDown = shutDown;
}

void Character::resetCollisions()
{
    if (!body)
        return;
    for (b2Shape* shape = body->m_shapeList; shape; shape = shape->m_next) {
        shape->m_filter = collisionFilter;
        PhysicAttributes::s_world->Refilter(shape);
    }
}

void Character::removeCollisions()
{
    if (!body)
        return;
    for (b2Shape* shape = body->m_shapeList; shape; shape = shape->m_next) {
        if (shape->m_filter.maskBits) {
            shape->m_filter.groupIndex = 0;
            shape->m_filter.categoryBits = 0;
            shape->m_filter.maskBits = 0;
            PhysicAttributes::s_world->Refilter(shape);
        }
    }
}

void Character::triggerBigWaterSplash()
{
    if (!bigWaterSplash)
        bigWaterSplash = SceneNodeManager::getInstance()->grab(s_bigWaterSplash, 0, 0, 0);
    bigWaterSplash->setVisible(true);
    sceneNode->addChild(bigWaterSplash);
    startParticlesFX(bigWaterSplash, false, false);
}

void Character::meleeKicked()
{
    AnimationManager::getInstance()->switchAnimation(animationSet, ANIMATION_MELEE_KICKED, animationSet,
                                                     ANIMATION_MELEE_KICKED_BLEND);
    if (AnimationManager::getInstance()->getAnimation(animationSet, ANIMATION_MELEE_KICKED) > 0)
        playAnimation(ANIMATION_MELEE_KICKED, 1.0f, 0, 1, ANIMATION_MELEE_KICKED_END_TIME,
                      onMeleeKickedAnimationEnd);
}

void Character::startParticlesFX(glitch::scene::ISceneNode* node, bool stop, bool reverse)
{
    if (!node)
        return;
    glitch::scene::ITimelineController* controller =
        reinterpret_cast<glitch::scene::ISceneNodeAnimator__f23*>(node->getAnimators().first->animator)->getTimelineController();
    if (!controller)
        return;
    if (!stop) {
        controller->setCurrentTime(!reverse ? controller->startTime__f23 : controller->endTime);
        controller->setSpeed(1.0f);
        controller->userData = node;
        controller->callback = particlesFXCallback;
    } else {
        controller->setCurrentTime(!reverse ? controller->endTime : controller->startTime__f23);
        controller->setSpeed(0.0f);
    }
}

void Character::showBloodPuddle(const glitch::core::vector3d<float>&, bool animate)
{
    if (b_isBloodOn) {
        if (!m_bloodPuddle)
            m_bloodPuddle = SceneNodeManager::getInstance()->grab(s_bloodpuddle, 0, 0, 0);
        sceneNode->addChild(m_bloodPuddle);
        m_bloodPuddle->setVisible(true);
        TimelineController* controller =
            reinterpret_cast<SceneNodeAnimator*>(m_bloodPuddle->getAnimators().first->animator)->getTimelineController();
        if (!animate)
            controller->setTime(controller->m_endTime);
        controller->setLooping(false);
        m_bloodPuddle->setPosition(glitch::core::vector3d<float>(0.0f, 0.0f, 3.0f));
    }
    m_shadow->setVisible(false);
}

void Character::triggerSmallWaterSplash(float height)
{
    if (!smallWaterSplash)
        smallWaterSplash = SceneNodeManager::getInstance()->grab(s_smallWaterSplash, 0, 0, 0);
    smallWaterSplash->setVisible(true);
    sceneNode->addChild(smallWaterSplash);
    vector3df position = smallWaterSplash->getPosition();
    position.Z = height;
    smallWaterSplash->setPosition(position);
    startParticlesFX(smallWaterSplash, true, false);
}

inline __attribute__((noinline)) void Vehicle::clearChase()
{
    stopSiren();
    int speed = getSpawnInitialSpeed(0);
    if (!(flags & 0x20000000))
        targetSpeed = speed;
    flags &= ~0x5000u;
}

void Character::shoot(bool held)
{
    if (getWeapon() && getWeapon()->getWeaponType() == 1)
        return;
    if (!getWeapon())
        return;

    if (!isCurrentPlayer() && target)
        targetDistance = (unsigned int)(getPosition__f25() - target->getPosition__f25()).getLength();
    getWeapon()->targetDistance = targetDistance;
    if (getWeapon() && !isCurrentPlayer())
        getWeapon()->startGrenadeTimer();

    if (getWeapon()->shoot(this, held)) {
        if (getWeapon()->getWeaponType() != 15)
            hearGunshot();
        if (!getWeapon()->isGrenade()) {
            if (isInAVehicle() &&
                (GameObjectManager::isBoat(vehicle__f25) || GameObjectManager::isMoto(vehicle__f25))) {
                setNextAnimation2(2, 1.0f, true, 1, 125);
            } else {
                setAnimation2(127, 1.0f, false, 6, 125, 0);
                setNextAnimation2(1, 1.0f, true, 1, 125);
            }
        }
        if (isInCover())
            coverShotPending = false;
    }
    unsigned int now = Application::GetInstance()->device__f25->timer->getTime();
    lastCombatTime__f25 = now;
    lastShotTime = now;
    onCombat();
}

// The cross product of the reversed right vector and the Z axis.
inline Vector3 getForwardFromRight(const Vector3& right)
{
    const float y = -right.Y;
    const float z = -right.Z;
    const float forwardY = z * 0.0f + right.X;
    const float x = -right.X;
    return Vector3(y + right.Z * 0.0f, forwardY, x * 0.0f + right.Y * 0.0f);
}

void Character::useWeapon(bool held)
{
    if (getWeapon()->getWeaponType() == 10)
        shootingStopped = false;
    coverLocked = false;
    if (isCurrentPlayer() && !isInSnipingHUD() && !hurdling && !m_climbing && !state__f62
        && (getWeapon()->getWeaponType() == 14 || getWeapon()->getWeaponType() == 15)) {
        if (!isCurrentAnimation(121, isCovered()) || isAnimationEnded(isCovered())) {
            if (target) {
                turnToward(target->GetPosition(), false);
                aim(0.0f, 0.0f);
            } else if (isCovered()) {
                turnToward(GetPosition()
                        - getForwardFromRight(CameraManager::getInstance()->controller->getRight()),
                    false);
            }
            if (isCovered())
                coverLocked = true;
            else
                Application::GetInstance()->controls->enterSniping(true);
            lastShotTime = Application::GetInstance()->subsystem->timer->getTime() + 300;
        }
    } else if (isInSnipingHUD()) {
        shoot(false);
    } else if (isCovered()) {
        if (!isCurrentAnimation(121, true) || isAnimationEnded(true)) {
            if (target)
                turnToward(target->GetPosition(), false);
            else
                turnToward(GetPosition()
                        - getForwardFromRight(CameraManager::getInstance()->controller->getRight()),
                    false);
            coverLocked = true;
        }
    } else if (isVisible()) {
        if (!isCurrentSubAnimation(1)) {
            if (isInAVehicle() && isCurrentMainAnimation(2)) {
                if (isMainAnimationEnded())
                    coverLocked = true;
            } else if (isInAVehicle()
                && (GameObjectManager::isBoat(vehicle__f39) || GameObjectManager::isMoto(vehicle__f39))
                && (isCurrentMainAnimation(159) || isCurrentMainAnimation(156))) {
                if (isMainAnimationEnded())
                    setAnimation2(2, 1.0f, false, 6, 125, 0);
            }
        } else if (isSubAnimationEnded()) {
            coverLocked = true;
        }
    } else {
        shoot(false);
    }

    lastCombatTime = Application::GetInstance()->subsystem->timer->getTime();
    if (getWeapon() && getWeapon()->isGrenade()) {
        coverLocked = false;
        if (held) {
            setAnimation2(127, 1.0f, false, 6, 125, 0);
            if (!isCovered()) {
                if (isLocked())
                    setNextAnimation2(1, 1.0f, true, 1, 125);
                else
                    setNextAnimation2(91, 1.0f, true, 1, 125);
            }
            if (target || isCurrentPlayer()) {
                Vector3 delta;
                glitch::core::position2d<int> center;
                if (target) {
                    delta = target->GetPosition() - GetPosition();
                } else if (isCurrentPlayer()) {
                    center = glitch::core::position2d<int>(0, 0);
                    Application::GetInstance()->getScreenCenter(center);
                    delta = Application::GetInstance()->sceneHolder->scene->collisionManager->getRayFromScreenCoordinates(
                                center, CameraManager::getInstance()->camera).end - GetPosition();
                }

                Vector3 direction(delta);
                direction.Z = 0.0f;
                direction.normalize();
                const glitch::core::CMatrix4<float>& transform = mountNode->getAbsoluteTransformation();
                const Vector3 side(transform.M[0], transform.M[1], transform.M[2]);
                const Vector3 forward(transform.M[4], transform.M[5], transform.M[6]);
                const Vector3 backward = -forward;
                const float sideCosine = glitch::core::clamp(side.dotProduct(direction), -1.0f, 1.0f);
                const float forwardCosine = glitch::core::clamp(backward.dotProduct(direction), -1.0f, 1.0f);
                const float sideAngle = acosf(sideCosine) * 57.295776f;
                const float forwardAngle = acosf(forwardCosine) * 57.295776f;
                const float horizontal = (90.0f - forwardAngle) / 90.0f;
                const float front = glitch::core::clamp(GetFront().dotProduct(direction), -1.0f, 1.0f);
                const float right = glitch::core::clamp(GetRight().dotProduct(direction), -1.0f, 1.0f);
                const float frontAngle = acosf(front) * 57.295776f;
                const float rightAngle = acosf(right) * 57.295776f;

                delta.normalize();
                const glitch::core::CMatrix4<float>& orientation = m_node->getAbsoluteTransformation();
                const float upAngle = acosf(delta.X * orientation.M[8] + delta.Y * orientation.M[9]
                        + delta.Z * orientation.M[10])
                    * 57.295776f;
                treeSelector->setBlend9Weights(
                    AnimationManager::getInstance()->getAnimation(animationSetRef(), 127), horizontal,
                    (90.0f - upAngle) / 45.0f);
            }
            unknown1472 = reinterpret_cast<LevelObject*>(getWeapon())->GetPosition() - GetPosition();
            m_weaponOffsetValid = true;
        }
    }
}

// Reloads the current weapon, with the animation when the character is on screen.
void Character::reloadWeapon()
{
    if (isVisible()) {
        if (isCurrentMainAnimation(121))
            return;
    } else {
        getWeapon()->reload(getWeaponInfos());
        getWeapon()->playReloadSound(this);
        return;
    }

    if (isInAVehicle()) {
        if (getWeapon()) {
            getWeapon()->reload(getWeaponInfos());
            return;
        }
    }
    if (getWeapon() && getWeapon()->isGrenade()) {
        getWeapon()->reload(getWeaponInfos());
        if (getWeapon()->getWeaponType() == 12)
            getWeapon()->reloadGrenade(getWeaponInfos());
        else
            getWeapon()->reloadMolotov(getWeaponInfos());
        lastCombatTime = Application::GetInstance()->device__f50->timer->getTime();
    }
    if (isInCover() && !isBehindCover() && !isMainAnimationEnded()
        && (getWeapon()->getWeaponType() != 14 || getWeapon()->getWeaponType() != 15))
        return;
    if (!isInCover()) {
        if (!isSubAnimationEnded()) {
            if (this)  // inferred, like the test of `this` below: GCC removes both, but retail's block order needs them
                return;
        }
    }
    if (this && isInSnipingHUD()) {
        Application::GetInstance()->controls->exitSniping(true, false);
    } else if (AnimationManager::getInstance()->getAnimation(animationSet, 121) > 0) {
        coverRequested = true;
        setAnimation2(121, 1.0f, false, 6, 125, 0);
        getWeapon()->playReloadSound(this);
        if (isInCover())
            coverShotPending = true;
    }
}

// Called when an animation has ended. Returns whether it started the next one.
bool Character::onAnimationEnd(Character* character, AnimationManager::Clip clip)
{
    bool result = false;
    switch (clip.requestedAnim) {
    case 0x5e:
        character->applyDamage(character->maxHealth, 6, 0);
        character->die(false, true);
        // fall through
    case 0x5f:
    case 0x60:
        character->state__f62 = FALL_NONE;
        if (character->isCurrentPlayer())
            Application::GetInstance()->controls->unlock();
        break;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
        character->unknown1380 = 0;
        character->fallDown();
        break;
    case 0x22:
    case 0x23:
    case 0x24:
        character->coverRight = false;
        character->coverPeekLeft = false;
        character->coverPeekRight = false;
        character->unknown1778 = true;
        break;
    case 0x25:
        character->unknown1447 = false;
        character->fallen = false;
        break;
    case 0x48:
        character->movementFlags &= ~0x2000u;
        character->movementFlags |= 0x4000;
        break;
    case 0x49:
        character->setAnimation2(-1, 1.0f, false, 6, 125, 0);
        break;
    case 0x4a:
    case 0x59:
        if (character->movementFlags & 0x2000) {
            character->movementFlags &= ~0x2000u;
            character->movementFlags |= 0x4000;
        }
        break;
    case 0x5c:
    case 0x5d:
        character->state__f62 = FALL_FREE;
        character->unknown1117 = true;
        break;
    case 0x93:
        if (character->GetPosition().Z - character->waterLevel < 300.0f) {
            if (!character->hasFlag(0x80000) && !character->hasFlag(0x100000)) {
                character->fallDown();
            } else {
                if (character->hasFlag(0x100000))
                    character->state__f62 = FALL_FREE;
                character->movementFlags &= ~0x180000u;
                result = character->setAnimation2(83, 1.0f, false, 6, 125, 0);
                character->unknown1452 = 0;
                character->unknown1449 = false;
                character->fallen = false;
                if (character->isCurrentPlayer())
                    Application::GetInstance()->controls->unlock();
            }
        } else {
            character->state__f62 = FALL_FREE;
            character->movementFlags |= 8;
        }
        character->movementFlags &= ~0x20u;
        character->seatedInVehicle = false;
        break;
    case 0x94:
        character->seatedInVehicle = true;
        break;
    case 0x97:
    case 0x98:
        character->seatedInVehicle = false;
        break;
    case 0x9c:
    case 0x9d:
    case 0x9f:
        if (character->getVehicle() && character->getVehicle()->hasDoors()
            && character->getVehicle()->isDoorClosed(true) && !character->getVehicle()->isDoorOpening(true)
            && character->getVehicle()->isDoorClosed(false) && !character->getVehicle()->isDoorOpening(false))
            character->hide();
        break;
    case 0x85:
    case 0x86:
        if (character->hasFlag(8)) {
            if (character->isCurrentPlayer()) {
                character->resetCollisions();
                Application::GetInstance()->controls->unlock();
            }
            character->movementFlags &= ~8u;
        }
        break;
    case 0x91:
    case 0x92:
        character->finishThrownOutOfVehicle();
        break;
    case 0x79:
        if (character->getWeapon()) {
            if (!character->isCurrentPlayer() && character->getWeapon()->getClip() > 0)
                character->removeSubAnimation(125);
            character->getWeapon()->reload((WeaponInfos*)character->getWeaponInfos());
            if ((character->isCurrentPlayer() && character->getWeapon()->getWeaponType() == 14)
                || (character->isCurrentPlayer() && character->getWeapon()->getWeaponType() == 15))
                character->useWeapon(false);
            else if (character->getWeapon()->getWeaponType() == 11)
                character->getWeapon()->reloadRocket((WeaponInfos*)character->getWeaponInfos());
            else if (character->getWeapon() && character->getWeapon()->getWeaponType() == 12)
                character->getWeapon()->reloadGrenade((WeaponInfos*)character->getWeaponInfos());
            else if (character->getWeapon() && character->getWeapon()->getWeaponType() == 13)
                character->getWeapon()->reloadMolotov((WeaponInfos*)character->getWeaponInfos());
            character->aiming = false;
            character->weaponRaised = false;
            character->lastCombatTime = Application::GetInstance()->subsystem->timer->getTime();
        }
        break;
    default:
        if (AnimationManager::getInstance()->getAnimation(character->animationSet, 0x4b) == clip.clipId) {
            character->unknown1452 = 0;
            character->unknown1449 = false;
            character->fallen = false;
            character->m_flinchVariant = -1;
            character->lastCombatTime = 0;
            character->aiming = false;
            if (character->isCurrentPlayer()) {
                if (character->hasFlag(0x40000)) {
                    character->movementFlags &= ~0x40000u;
                    CameraManager::getInstance()->enterMode(0, Player::s_player, 0.3f, 0);
                }
                Application::GetInstance()->controls->unlock();
            }
            if (character->isInDeepWater())
                result = character->setAnimation2(134, 1.0f, false, 6, 125, 0);
            else
                result = character->setAnimation2(83, 1.0f, false, 6, 125, 0);
        }
        break;
    }
    return result;
}

inline bool Character::isDead() const
{
    if (movementFlags & 0x4000)
        return true;
    return (movementFlags >> 13) & 1;
}

void Character::allowCatchup()
{
    movementFlags |= 0x100;
}

int Character::getCoverIdleAnim() const
{
    return coverFacingLeft ? 84 : 86;
}

void Character::playSFX(int id)
{
    CharacterSFXManager::getInstance()->playSFX(this, id);
}

typedef std::vector<const char*, GameAllocator<const char*> > BoneNames;

class CustomSceneNodeAnimatorFilter {
public:
    static CustomSceneNodeAnimatorFilter* createFilter(glitch::collada::ISceneNodeAnimator* animator, int set,
        BoneNames bones, int mask);
};

static const char kIngameAnimationsFile[] = "./anim_ingame.bdae";
static const char kSpineBone[] = "Bip01_Spine";
static const char kSpine1Bone[] = "Bip01_Spine1";
static const char kNeckBone[] = "Bip01_Neck";
static const char kHeadBone[] = "Bip01_Head";
static const char kHeadNubBone[] = "Bip01_HeadNub";
static const char kLClavicleBone[] = "Bip01_L_Clavicle";
static const char kLUpperArmBone[] = "Bip01_L_UpperArm";
static const char kLForearmBone[] = "Bip01_L_Forearm";
static const char kLHandBone[] = "Bip01_L_Hand";
static const char kLeftHandWeaponBone[] = "l_h_weapon";
static const char kRClavicleBone[] = "Bip01_R_Clavicle";
static const char kRUpperArmBone[] = "Bip01_R_UpperArm";
static const char kRForearmBone[] = "Bip01_R_Forearm";
static const char kRHandBone[] = "Bip01_R_Hand";
static const char kRightHandWeaponBone[] = "r_h_weapon";
static const char kPelvisBone[] = "Bip01_Pelvis";
static const char kLThighNodeName[] = "Bip01_L_Thigh-node";
static const char kLCalfNodeName[] = "Bip01_L_Calf-node";
static const char kLFootNodeName[] = "Bip01_L_Foot-node";
static const char kLToe0NodeName[] = "Bip01_L_Toe0-node";
static const char kRThighNodeName[] = "Bip01_R_Thigh-node";
static const char kRCalfNodeName[] = "Bip01_R_Calf-node";
static const char kRFootNodeName[] = "Bip01_R_Foot-node";
static const char kRToe0NodeName[] = "Bip01_R_Toe0-node";
static const char kAlligatorAnimationsFile[] = "./anim_alligator.bdae";

// Creates the animation filters. The masks select all bones, the upper body, the lower body and
// the two aiming sets.
void Character::loadAnimationFiles()
{
    glitch::collada::ISceneNodeAnimator* animator
        = SceneAnimationSet::getColladaDatabase(0, kIngameAnimationsFile)->constructAnimator();

    BoneNames allBones;
    CustomSceneNodeAnimatorFilter::createFilter(animator, 0, allBones, 1);

    BoneNames upperBody;
    upperBody.push_back(kSpineBone);
    upperBody.push_back(kSpine1Bone);
    upperBody.push_back(kNeckBone);
    upperBody.push_back(kHeadBone);
    upperBody.push_back(kHeadNubBone);
    upperBody.push_back(kLClavicleBone);
    upperBody.push_back(kLUpperArmBone);
    upperBody.push_back(kLForearmBone);
    upperBody.push_back(kLHandBone);
    upperBody.push_back(kLeftHandWeaponBone);
    upperBody.push_back(kRClavicleBone);
    upperBody.push_back(kRUpperArmBone);
    upperBody.push_back(kRForearmBone);
    upperBody.push_back(kRHandBone);
    upperBody.push_back(kRightHandWeaponBone);
    CustomSceneNodeAnimatorFilter::createFilter(animator, 0, upperBody, 2);

    BoneNames lowerBody;
    lowerBody.push_back(kPelvisBone);
    lowerBody.push_back(kBipNodeName);
    lowerBody.push_back(kLThighNodeName);
    lowerBody.push_back(kLCalfNodeName);
    lowerBody.push_back(kLFootNodeName);
    lowerBody.push_back(kLToe0NodeName);
    lowerBody.push_back(kRThighNodeName);
    lowerBody.push_back(kRCalfNodeName);
    lowerBody.push_back(kRFootNodeName);
    lowerBody.push_back(kRToe0NodeName);
    CustomSceneNodeAnimatorFilter::createFilter(animator, 0, lowerBody, 16);

    BoneNames rightArm;
    rightArm.push_back(kNeckBone);
    rightArm.push_back(kHeadBone);
    rightArm.push_back(kHeadNubBone);
    rightArm.push_back(kRClavicleBone);
    rightArm.push_back(kRUpperArmBone);
    rightArm.push_back(kRForearmBone);
    rightArm.push_back(kRHandBone);
    rightArm.push_back(kRightHandWeaponBone);
    rightArm.push_back(kSpineBone);
    rightArm.push_back(kSpine1Bone);
    CustomSceneNodeAnimatorFilter::createFilter(animator, 0, rightArm, 4);

    BoneNames bothArms;
    bothArms.push_back(kNeckBone);
    bothArms.push_back(kHeadBone);
    bothArms.push_back(kHeadNubBone);
    bothArms.push_back(kRClavicleBone);
    bothArms.push_back(kRUpperArmBone);
    bothArms.push_back(kRForearmBone);
    bothArms.push_back(kRHandBone);
    bothArms.push_back(kRightHandWeaponBone);
    bothArms.push_back(kSpineBone);
    bothArms.push_back(kSpine1Bone);
    bothArms.push_back(kLClavicleBone);
    bothArms.push_back(kLUpperArmBone);
    bothArms.push_back(kLForearmBone);
    bothArms.push_back(kLHandBone);
    bothArms.push_back(kLeftHandWeaponBone);
    CustomSceneNodeAnimatorFilter::createFilter(animator, 0, bothArms, 8);

    animator = SceneAnimationSet::getColladaDatabase(1, kAlligatorAnimationsFile)->constructAnimator();
    CustomSceneNodeAnimatorFilter::createFilter(animator, 1, allBones, 1);
    InitAllInOnes();
}

// Sets a numbered property of the character. Scripts and the AI use the same numbers.
void Character::setProperty(int property, int value)
{
    Character* driver;
    switch (property) {
    case 0xa0:
        unknown1445 = value;
        break;
    case 0x9f:
        unknown1444 = value;
        break;
    case 0x90:
        if (aiGetVehicle())
            aiGetVehicle()->setProperty(0x90, value);
        break;
    case 0x85:
        if (value)
            unknown1380 = 7;
        else
            unknown1380 = 0;
        break;
    case 0x7c:
        b1149 = value;
        break;
    case 0x7a:
        setTaggedVehicle(getClosestVehicleFrom(false));
        aiSetVehicle(taggedVehicle);
        if (taggedVehicle->m_driver)
            taggedVehicle->m_driver->b1105 = true;
        break;
    case 0x76:
        if (value)
            movementFlags |= 0x800000;
        else
            movementFlags &= ~0x800000u;
        break;
    case 0x75:
        if (value)
            movementFlags |= 0x200000;
        else
            movementFlags &= ~0x200000u;
        break;
    case 0x73:
        if (value)
            intentions |= 0x100;
        else
            intentions &= ~0x100;
        break;
    case 0x74:
        if (value)
            movementFlags |= 0x400000;
        else
            movementFlags &= ~0x400000u;
        break;
    case 0x72:
        unknown1152 = value ? 2 : 0;
        coverCrouched = false;
        break;
    case 0x71:
        unknown1152 = value ? 1 : 0;
        coverCrouched = true;
        break;
    case 0x70:
        if (value)
            intentions |= 0x80;
        else
            intentions &= ~0x80;
        break;
    case 0x6f:
        if (value) {
            intentions |= 0x40;
            unknown1118 = true;
        } else {
            intentions &= ~0x40;
        }
        break;
    case 0x6c:
        if (value)
            intentions |= 8;
        else
            intentions &= ~8;
        break;
    case 0x6b:
        if (value)
            intentions |= 4;
        else
            intentions &= ~4;
        break;
    case 0x67:
        if (!value) {
            target = 0;
            aiTarget = 0;
        }
        break;
    case 0x6a:
        if (value)
            intentions |= 2;
        else
            intentions &= ~2;
        break;
    case 0x63:
        unknown1195 = value;
        break;
    case 0x62:
        maneuver = value ? 6 : (maneuver == 6 ? 0 : maneuver);
        break;
    case 0x61:
        maneuver = value ? 4 : (maneuver == 4 ? 0 : maneuver);
        break;
    case 0x60:
        maneuver = value ? 1 : (maneuver == 1 ? 0 : maneuver);
        break;
    case 0x5f:
        maneuver = value ? 5 : (maneuver == 5 ? 0 : maneuver);
        break;
    case 0x5e:
        maneuver = value ? 3 - (glitch::os::Randomizer::rand() & 1)
                         : (maneuver == 2 || maneuver == 3 ? 0 : maneuver);
        break;
    case 0x5c:
        isShutDown = value;
        break;
    case 0x5b:
        setDriveRecklessly(value);
        break;
    case 0x57:
        crashSide = 2;
        break;
    case 0x55:
        if (vehicle)
            vehicle->physics->planes->unknown88 = value;
        break;
    case 0x54:
        resetProgression();
        break;
    case 0x53:
        if (value)
            unknown40 |= 0x40;
        else
            unknown40 &= ~0x40;
        break;
    case 0x50:
        destinationPending = value;
        break;
    case 0x43:
        aiming = value;
        weaponRaised = false;
        break;
    case 0x3e:
        if (value)
            movementFlags |= 1;
        else
            movementFlags &= ~1u;
        break;
    case 0x3d:
        lastCombatTime = Application::GetInstance()->subsystem->timer->getTime();
        break;
    case 0x38:
        if (value) {
            fallDown();
        } else {
            unknown1452 = 0;
            unknown1449 = false;
        }
        break;
    case 0x37:
        knockedOut = value;
        break;
    case 0x2e:
        if (value) {
            if (isSeatedInVehicle())
                movementFlags |= 0x800000;
        } else {
            movementFlags &= ~0x800000u;
        }
        break;
    case 0x4e:
        unknown1119 = value;
        break;
    case 0x4c:
        if (value)
            intentions |= 0x20;
        else
            intentions &= ~0x20;
        break;
    case 0x4b:
        if (value)
            intentions |= 0x10;
        else
            intentions &= ~0x10;
        break;
    case 0x46:
        if (vehicle)
            vehicle->setProperty(0x46, value);
        break;
    case 0x23:
        if (value)
            movementFlags |= 0x20000;
        else
            movementFlags &= ~0x20000u;
        break;
    case 0x1b:
        unknown1186 = value;
        break;
    case 0xd:
        unknown1424 = value;
        break;
    case 0xc:
        unknown1420 = value;
        break;
    case 8:
        if (value == 1) {
            if (!static_cast<const Character*>(this)->isDriving() && target && GameObjectManager::isCharacter(target)
                && static_cast<const Character*>(driver = static_cast<Character*>(target))->isDriving()) {
                doorIndex = driver->getVehicle()->getClosestEntryPoint(*this);
                break;
            }
        }
        if (value == 1 || static_cast<const Character*>(this)->isDriving())
            doorIndex = 1;
        else if (isPassenger() || value == 2)
            doorIndex = 2;
        else if (value == 3 || aiGetVehicle())
            doorIndex = static_cast<Vehicle*>(aiGetVehicle())->getClosestEntryPoint(*this);
        else
            doorIndex = 0;
        break;
    case 5:
        unknown1106 = value;
        break;
    case 3:
        unknown1118 = value;
        b1105 = value;
        break;
    case 1:
        health = value;
        break;
    case 0x2d:
        // The second test of the value leaves no code. It sets the branch estimate that retail's block order shows.
        if (value)
            stoppedDriving = true;
        else
            stoppedDriving = false;
        if (!value)
            resetCollisions();
        break;
    case 0x33:
        fallen = value;
        break;
    }
}

void Character::leaveCombat()
{
    lowerWeapon(true);
    combatTarget = 0;
}

inline float Character::getHeight() const
{
    return dispatch__f27()->GetPosition(this).Z;
}

inline bool Character::hasGun() const
{
    return weaponType > 2;
}

void Character::accelerate(float value)
{
    acceleration = value;
    if (vehicle)
        vehicle->accelerate(value);
}

glitch::core::vector3d<float> Character::getCoverDestination() const
{
    return coverDestination;
}

int Character::damageArmor(int damage)
{
    armor -= damage;
    if (armor < 0) {
        int remaining = -armor;
        armor = 0;
        return remaining;
    }
    return 0;
}

void Character::brake(float value)
{
    braking = value;
    if (vehicle)
        vehicle->brake(value);
}

void Character::motionPitch(float value)
{
    pitch = value;
    if (vehicle)
        vehicle->dispatch__f27()->motionPitch(vehicle, value);
}

bool Character::wantToMeleeHit() const
{
    if (meleeAnimation != -1)
        return true;
    return meleeTarget > 0;
}

void Character::startBurst()
{
    burstStartTime = currentTime();
}

bool Character::isThrowingDriver() const
{
    return isCurrentMainAnimation(160) || isCurrentMainAnimation(161);
}

bool Character::isGoingBehindCover() const
{
    return isCurrentMainAnimation(128) || isCurrentMainAnimation(129);
}

inline __attribute__((noinline)) bool Character::isDown() const
{
    return isCurrentMainAnimation(-1) || isCurrentMainAnimation(73);
}

void Character::fall()
{
    dispatch__f28()->setAnimation(this, 77, 1.0f, false, 6, 125, false);
}

void Character::land()
{
    dispatch__f28()->setAnimation(this, 94, 1.0f, false, 6, 125, false);
}

inline __attribute__((used)) bool Character::isDriving() const
{
    return hasFlag(0x400) && dispatch__f28()->getVehicle(this);
}

void Character::setFollowPath(const Path* path, bool loop, int waypoint)
{
    followPath = path;
    followLoop = loop;
    followWaypoint = waypoint;
    followDirection = -1;
}

glitch::core::vector3d<float> Character::getGuardZoneCenter() const
{
    if (guardObject)
        return dispatch__f28()->GetPosition(this);
    return guardZone.GetPosition();
}

bool Character::isCovered() const
{
    return coverState == 2;
}

void Character::stopForObject()
{
    dispatch__f29()->stopFor(this, 1.0f);
}

inline const void* Character::getBoundingBox()
{
    BoundingSource* source = dispatch__f29()->getBoundingSource(this);
    return source->dispatch__f29()->getBoundingBox(source);
}

void Character::setNextAnimation(int animation, int, bool, int)
{
    if (!(movementFlags & 0x800))
        nextAnimation = animation;
}

void Character::stopParticlesFX(glitch::scene::ISceneNode* node)
{
    if (node) {
        glitch::scene::ISceneNodeAnimator__f29* animator = reinterpret_cast<glitch::scene::ISceneNodeAnimator__f29*>(node->getAnimators().first->animator);
        particlesFXCallback(animator->dispatch__f29()->getTimelineController(animator), node);
    }
}

void Character::initDriving(Vehicle* value)
{
    if (value->unknown28)
        lastVehicle = value;
    dispatch__f29()->attachTo(this, value);
    dispatch__f29()->setState(this, 2);
}

void Character::turn(bool left, float amount)
{
    turnLeft = left;
    turnAmount = amount;
    if (vehicle)
        vehicle->dispatch__f29()->turn(vehicle, left, amount);
}

void Character::setTaggedVehicle(Vehicle* value)
{
    if (taggedVehicle)
        taggedVehicle->tagger = 0;
    taggedVehicle = value;
    if (value)
        value->tagger = this;
}

void Character::detachProp()
{
    if (prop) {
        glitch::scene::ISceneNode* node = sceneNode->getSceneNodeFromUID(prop->nodeUID);
        prop->holder->dispatch__f29()->detach(prop->holder, node);
        prop = 0;
    }
}

glitch::core::vector3d<float> Character::getCoverFacing() const
{
    glitch::core::vector3d<float> facing;
    facing.X = -coverNormal.X;
    facing.Y = -coverNormal.Y;
    facing.Z = coverNormal.Z;
    return facing;
}

bool Character::hasAttacked(unsigned int within)
{
    return currentTime() - lastAttackTime <= within;
}

void Character::stopShooting()
{
    if (dispatch__f29()->getWeapon(this))
        dispatch__f29()->getWeapon(this)->stopShootSound();
    shootingStopped = true;
}

float Character::getSpeed() const
{
    if (isInAVehicle()) {
        Vehicle* current = dispatch__f29()->getVehicle(this);
        return current->dispatch__f29()->getSpeed(current);
    }
    return filteredSpeed;
}

void Character::updateCoverFacing()
{
    turnToward(GetPosition() + getCoverFacing(), false);
    if (coverAnimation <= 1 && isCurrentPlayer() && isCovered()) {
        if (coverAnimation == 1)
            CameraManager::getInstance()->enterMode(0, this, 0.3f, coverMovingLeft ? 5 : 4);
        ++coverAnimation;
    }
}

bool Character::currentWaypoint(glitch::core::vector3d<float>& position)
{
    if (followPath)
        return followPath->getWaypoint(waypointIndex, position);
    return false;
}

void Character::fallDown()
{
    if (!fallTime) {
        fallTime = currentTime();
        fallen = true;
    }
}

void Character::sail()
{
    if (maneuver != 4)
        vehicle->accelerate((movementFlags & 4) ? 1.0f : 0.5f);
}

void Character::resetProgression()
{
    progression = 0;
}

void Character::onBumped()
{
    shout(11);
}

void Character::onVehicleBumped()
{
    shout(2);
}

inline void Character::aiSetIntention(int intention)
{
    intentions |= intention;
}

inline LevelObject* Character::aiGetDestination() const
{
    return aiDestination;
}

inline LevelObject* Character::aiGetVehicle() const
{
    return aiVehicle;
}

inline LevelObject* Character::getLockTarget() const
{
    return lockTarget;
}

inline int Character::getMaxHealth() const
{
    return maxHealth;
}

void Character::setCanFight(bool value)
{
    fightAllowed = value;
}

bool Character::canFight() const
{
    return fightAllowed;
}

void Character::setCanFightPlayer(bool value)
{
    fightPlayerAllowed = value;
}

bool Character::canFightPlayer() const
{
    return fightPlayerAllowed;
}

bool Character::isSeatedInVehicle() const
{
    return seatedInVehicle;
}

bool Character::heardGunshot() const
{
    return gunshotHeard;
}

void Character::setHeardGunshot(bool value)
{
    gunshotHeard = value;
}

int Character::getPreviousWeapon() const
{
    return previousWeapon;
}

void Character::setPreviousWeapon(int weapon)
{
    previousWeapon = weapon;
}

int Character::getNameStrID() const
{
    return nameStrID;
}

void Character::stopSprinting()
{
    setMoveAnimation(0.0f, false);
}

void Character::clearFollowPath()
{
    setFollowPath(0, false, 0);
}

void Character::updateSceneNode(int)
{
}

void Character::render()
{
}

void Character::setLockTarget(Character*)
{
}

void Character::loadAnimationSet(int)
{
}

void Character::ready(float)
{
}

void Character::onRocketLaunched()
{
}

void Character::onGrenadeLaunched()
{
}

void Character::onMolotovLaunched()
{
}

void Character::removeBloodPuddle()
{
    if (b_isBloodOn && m_bloodPuddle) {
        m_bloodPuddle->setVisible(false);
        if (sceneNode)
            sceneNode->removeChild(m_bloodPuddle);
        m_bloodPuddle = 0;
    }
}

void Character::moveUpdate()
{
}

void Character::stopDrive()
{
}

inline int Character::getTargetingOffset() const
{
    return 100;
}

inline bool Character::hasMeleeToken() const
{
    return true;
}

inline bool Character::hasFinishedEnteringVehicle() const
{
    return true;
}

inline WeaponInfos* Character::getWeaponInfos() const
{
    return 0;
}

bool Character::isInSnipingHUD()
{
    return false;
}

inline void Character::aiSetSource(LevelObject* source)
{
    aiSource = source;
}

inline LevelObject* Character::aiGetSource() const
{
    return aiSource;
}

inline void Character::aiSetTarget(LevelObject* target)
{
    aiTarget = target;
}

inline LevelObject* Character::aiGetTarget() const
{
    return aiTarget;
}

inline int Character::getSpawnType()
{
    return spawnType;
}

inline void Character::setSpawnType(int type)
{
    spawnType = type;
}

inline Vehicle* Character::getVehicle() const
{
    return vehicle;
}

inline const glitch::core::vector3d<float>& Character::getCameraOffset() const
{
    return cameraOffset;
}

inline b2Body* Character::getBody() const
{
    return body;
}

inline int Character::getHealth() const
{
    return health;
}

inline Weapon* Character::getWeapon() const
{
    return weapon;
}

inline void* Character::getSkinMesh()
{
    return skinMesh;
}

inline AIController* Character::getAIController() const
{
    return aiController;
}

inline bool Character::isTargetable()
{
    return (objectFlags >> 2) & 1;
}

void Character::setVehicle(Vehicle* value)
{
    vehicle = value;
}

bool Character::isKnockedOut() const
{
    return knockedOut;
}

bool Character::hasReachedDestination() const
{
    return destinationReached;
}

bool Character::getAnimationDataBaseID()
{
    return GameObjectManager::isCritter(reinterpret_cast<LevelObject*>(this));
}

void Character::setGuardZone(glitch::core::vector3d<float> position, glitch::core::quaternion rotation)
{
    guardZone.SetPosition(position);
    guardZone.SetRotation(rotation);
}

bool Character::lastWaypoint(glitch::core::vector3d<float>& position)
{
    if (followPath)
        return followPath->getWaypoint(followPath->waypointCount() - 1, position);
    return false;
}

void Character::aiSetVehicle(LevelObject* vehicle)
{
    if (vehicle && GameObjectManager::isCharacter(vehicle))
        aiVehicle = vehicle->dispatch__f33()->getVehicle(vehicle);
    else
        aiVehicle = vehicle;
}

float Character::getMinSweetSpotWeaponRange()
{
    if (getWeapon())
        return getWeapon()->getRange() * minSweetSpot;
    return 0.0f;
}

float Character::getMaxSweetSpotWeaponRange()
{
    if (getWeapon())
        return getWeapon()->getRange() * maxSweetSpot;
    return 0.0f;
}

void Character::lean(int animation, float first, float second)
{
    int id = AnimationManager::getInstance()->getAnimation(animationSetRef(), animation);
    treeSelector->setBlend2Weights(
        AnimationManager::getInstance()->getAnimationDescriptor(id)->blender, first, second);
}

bool Character::isInDeepWater() const
{
    bool deep = false;
    if (isInWater() && waterLevel < physics->groundHeight - 140.0f)
        deep = true;
    return deep;
}

bool Character::canClimb()
{
    MiamiTimer__f34* timer = Application::GetInstance()->device__f34->timer;
    unsigned int now = timer->dispatch__f34()->getTime(timer);
    if (now <= lastClimbTime + 300)
        return now >= lastClimbTime + 150;
    lastClimbTime = now;
    return false;
}

bool Character::isStopped() const
{
    if (followingDestination)
        return hasReachedDestination();
    if (getVehicle())
        return getVehicle()->isStopped();
    return isCurrentMainAnimation(83);
}

void Character::onAttacked()
{
    MiamiTimer__f34* timer = Application::GetInstance()->device__f34->timer;
    unsigned int now = timer->dispatch__f34()->getTime(timer);
    if (now >= lastAttackedTime + 10000 && shout(6))
        lastAttackedTime = now;
}

float Character::calculateScale(float height)
{
    if (height > 0.5f)
        return height * 0.24999994f + 0.75000006f;
    return height * 2.2f + 0.3f;
}

bool Character::isBehindCover() const
{
    return isCurrentMainAnimation(86) || isCurrentMainAnimation(166)
        || isCurrentMainAnimation(168) || isCurrentMainAnimation(84)
        || isCurrentMainAnimation(121);
}

void Character::lean(float first, float second)
{
    if (isCurrentMainAnimation(2) || bumpTarget__f34)
        return;
    int animation = AnimationManager::getInstance()->getAnimation(animationSetRef(), 156);
    treeSelector->setBlend2Weights(animation, first, second);
}

bool Character::isLocked() const
{
    if ((lockOnWeapon && dispatch__f34()->getWeapon(this)->getWeaponType() != 1) || lockOn)
        return !dispatch__f34()->isAiming(this);
    return false;
}

int Character::shout(int id)
{
    MiamiTimer__f35* timer = Application::GetInstance()->device__f35->timer;
    unsigned int now = timer->dispatch__f35()->getTime(timer);
    if (now < lastShoutTime + 2000)
        return 0;
    int result = dispatch__f35()->playShout(this, id);
    lastShoutTime = now;
    return result;
}

bool Character::onMeleeHitReturnAnimationEnd(Character* character, AnimationManager::Clip)
{
    character->hitReturned = true;
    return character->playAnimation(1, 1.0f, false, 1, 125, 0);
}

bool Character::onMeleeKickAnimationEnd(Character* character, AnimationManager::Clip)
{
    if (character->kickCount > 0) {
        character->kickCount--;
        character->kickState = 0;
    } else {
        character->kickState = -1;
    }
    return character->playAnimation(1, 1.0f, false, 1, 125, 0);
}

void Character::reparentNodeAndInheritOrientation(ISceneNode* parent, ISceneNode* child)
{
    if (child && parent) {
        parent->dispatch__f37()->addChild(parent, child);
        glitch::core::Matrix4 matrix;
        memset(matrix.M, 0, sizeof(matrix.M));
        matrix.M[10] = 1.0f;
        matrix.M[15] = 1.0f;
        matrix.definitelyIdentity = false;
        matrix.M[0] = -1.0f;
        matrix.M[5] = -1.0f;
        child->dispatch__f37()->setRotationMatrix(child, matrix);
        child->dispatch__f37()->updateAbsolutePosition(child, 0);
    }
}

void Character::attachProp(const Prop* prop)
{
    ISceneNode* parent = sceneNode__f37->getSceneNodeFromUID(prop->parentUID);
    ISceneNode* child = prop->root->getSceneNodeFromUID(prop->childUID);
    glitch::core::Matrix4 matrix;
    memset(matrix.M, 0, sizeof(matrix.M));
    matrix.M[0] = 1.0f;
    matrix.M[5] = 1.0f;
    matrix.M[10] = 1.0f;
    matrix.M[15] = 1.0f;
    matrix.definitelyIdentity = true;
    child->dispatch__f37()->setRotationMatrix(child, matrix);
    parent->dispatch__f37()->addChild(parent, child);
    attachedProp = prop;
}

void Character::Load(const Structs::GameObjectBasic& basic, glitch::collada::CColladaFactory* factory)
{
    LevelObject::Load(basic, factory);
    if (sceneNode) {
        std::vector<glitch::scene::ISceneNode*, glitch::core::SAllocator<glitch::scene::ISceneNode*> > nodes;
        sceneNode->getSceneNodesFromType(glitch::scene::ESNT_DAE_SKIN, nodes);
        for (int i = 0; i < nodes.size(); ++i)
            nodes[i]->dispatch__f38()->setAnimationFlags(nodes[i], 150);
    }
}

// Moves to the door of the vehicle, then opens the door or gets in.
void Character::enterVehicle(bool left, bool getIn, bool)
{
    meleeCombo = -1;
    meleeTarget = -1;
    m_flinchVariant = -1;
    if (!GameObjectManager::isBoat(vehicle)) {
        Vehicle* target = vehicle;
        reparentNodeAndInheritOrientation(target->getNearestDoorDummy(GetPosition()), sceneNode);
    }
    AnimationManager::getInstance()->getDrivingAnimList(*this, *vehicle);
    if (!vehicle->hasDoors()) {
        if (getIn)
            getInVehicle(*vehicle);
    } else if (vehicle->isDoorClosed(left)) {
        openVehicleDoor(left);
    } else if (getIn) {
        getInVehicle(*vehicle);
    }
}

void Character::aim(float first, float second)
{
    if (isInAVehicle() && (GameObjectManager::isBoat(vehicle__f39) || GameObjectManager::isMoto(vehicle__f39))) {
        int animation = AnimationManager::getInstance()->getAnimation(animationSetRef(), 2);
        if (animation == vehicleAimAnimation)
            treeSelector->setBlend2_5Weights(
                AnimationManager::getInstance()->getAnimationDescriptor(animation)->blender, first, second);
    } else {
        int animation = AnimationManager::getInstance()->getAnimation(animationSetRef(), 1);
        if (animation == aimAnimation)
            treeSelector->setBlend9Weights(
                AnimationManager::getInstance()->getAnimationDescriptor(animation)->blender, first, second);
    }
}

bool Character::aim(bool force)
{
    bool turning = false;
    if (isCurrentSubAnimation(121))
        return turning;

    Vector3 delta;
    glitch::core::position2d<int> center;
    if (target) {
        delta = target->GetPosition() - GetPosition();
        if (GameObjectManager::isCritter(target))
            delta.Z -= 500.0f;
    } else if (isCurrentPlayer()) {
        center = glitch::core::position2d<int>(0, 0);
        Application::GetInstance()->getScreenCenter(center);
        delta = Application::GetInstance()->sceneHolder->scene->collisionManager->getRayFromScreenCoordinates(
                    center, CameraManager::getInstance()->camera).end - GetPosition();
    }

    Vector3 direction(delta.X, delta.Y, 0.0f);
    direction.normalize();
    const glitch::core::CMatrix4<float>& transform = mountNode->getAbsoluteTransformation();
    const Vector3 forward(transform.M[4], transform.M[5], transform.M[6]);
    const float facing = (-forward).dotProduct(direction);
    const float facingAngle = acosf(glitch::core::clamp(facing, -1.0f, 1.0f)) * 57.295776f;
    float horizontal = (90.0f - facingAngle) / 90.0f;
    const float front = glitch::core::clamp(GetFront().dotProduct(direction), -1.0f, 1.0f);
    const float right = glitch::core::clamp(GetRight().dotProduct(direction), -1.0f, 1.0f);
    const float frontAngle = acosf(front);
    const float rightAngle = acosf(right);

    if (!unknown1664) {
        const float sideAngle = rightAngle * 57.295776f;
        const float side = (90.0f - sideAngle) / 90.0f;
        if (side < -1.0f || side > 1.0f || frontAngle * 57.295776f > 95.0f) {
            turning = true;
            if (force) {
                if (stateFlags & 1) {
                    m_rotateDirection = !m_rotateDirection;
                    rotate(180.0f, 1.0f);
                    horizontal = -horizontal;
                } else {
                    unknown1664 = Application::GetInstance()->subsystem->timer->getTime();
                    unknown1656 = horizontal < 0.0f;
                    unknown1660 = 0.0f;
                }
                turning = false;
            }
        }
    }
    if (unknown1664) {
        const unsigned int now = Application::GetInstance()->subsystem->timer->getTime();
        const unsigned int elapsed = now - unknown1664;
        unknown1664 = now;
        float step = elapsed * 0.36f;
        unknown1660 += step;
        if (unknown1660 >= 180.0f) {
            m_rotateDirection = !m_rotateDirection;
            unknown1664 = 0;
        } else {
            if (unknown1656)
                step = -step;
            rotate(step, 1.0f);
        }
        turning = false;
    }

    delta.normalize();
    const glitch::core::CMatrix4<float>& orientation = m_node->getAbsoluteTransformation();
    const float upAngle = acosf(delta.X * orientation.M[8] + delta.Y * orientation.M[9] + delta.Z * orientation.M[10])
        * 57.295776f;
    float vertical;
    if (target)
        vertical = (90.0f - upAngle) / 45.0f;
    else if (isCurrentPlayer())
        vertical = (98.0f - upAngle) / 22.0f;

    if (!isInAVehicle()) {
        aim(horizontal, vertical);
    } else {
        const Vector3 toTarget = (target->GetPosition() - GetPosition()).normalize();
        const float angle = acosf(toTarget.dotProduct(GetFront())) * 57.295776f;
        const Vector3 heading = GetFront();
        aim(angle, -toTarget.X * heading.Y + toTarget.Y * heading.X);
    }
    turnPending = turning && !unknown1664;
    return turning;
}

void Character::stopDriving()
{
    dispatch__f40()->setVehicle(this, vehicle__f40);
    if (vehicle__f40->dispatch__f40()->getSpeed(vehicle__f40) > 18.0f
        || (vehicle__f40->dispatch__f40()->getSpeedLimit(vehicle__f40) > 300.0f
            && vehicle__f40->dispatch__f40()->getPosition(vehicle__f40).Z > physics->groundHeight
            && !GameObjectManager::isBoat(vehicle__f40)))
        dispatch__f40()->setDrivingState(this, 8);
    else
        dispatch__f40()->setDrivingState(this, 4);
    teleportShapeToVehicle();
}

bool Character::canDetect(Character* other)
{
    if (other->isCurrentPlayer()
        || (other->getPosition() - getPosition()).getLengthSQ() < 9000000.0f)
        return FactionsManager::getInstance()->isHostile(faction, other->faction);
    return false;
}

void Character::checkDistance(vector3df target)
{
    vector3df position;
    if ((movementFlags & 0x400) && getVehicle())
        position = vehicle__f41->dispatch__f41()->getPosition(vehicle__f41);
    else
        position = getPosition();
    position.Z = 0.0f;
    target.Z = 0.0f;
    bool close = false;
    if ((float)arrivalRadius >= (position - target).getLengthSQ())
        close = true;
    closeToDestination = close;
}

float Character::getThreatFactor(Character* other)
{
    float factor = !other->isInAVehicle() ? 1.0f : 0.5f;
    if (other->dispatch__f42()->getHealth(other) <= 25)
        factor *= 0.0f;
    if (other->isCurrentPlayer())
        factor += factor;
    if (other == getTarget())
        factor *= 1.5f;
    if (this == other->getTarget())
        factor *= 1.5f;
    if (other->isDown())
        factor *= 0.25f;
    if (other->isKnockedOut())
        factor *= 0.0f;
    if (other->faction == 1)
        factor *= 0.0f;
    else
        factor *= 1.5f;
    return (float)-FactionsManager::getInstance()->getReputationLevel(faction, other->faction) + factor;
}

bool Character::isInMeleeRange() const
{
    Character* other = target__f42;
    if (!other)
        return false;
    float distance = (getPosition() - target__f42->getPosition()).getLengthSQ();
    if (GameObjectManager::isCharacter(reinterpret_cast<LevelObject*>(other)) && other->isInAVehicle()
        && GameObjectManager::isMoto(other->dispatch__f42()->getVehicle(other)))
        return distance <= 22500.0f;
    return distance <= 90000.0f;
}

void Character::followWall(const vector3df& wall)
{
    vector3df position = dispatch__f43()->getPosition(this);
    vector3df forward = dispatch__f43()->getForward(this);
    float distance = wall.dotProduct(forward) < 0.0f ? -500.0f : 500.0f;
    setDestination(vector3df(distance * wall.X + position.X, distance * wall.Y + position.Y,
        distance * wall.Z + position.Z), 100);
}

// Inferred helper. The two results for a vector that is not zero have to be separate returns.
inline bool isZero(const vector3df& vector)
{
    if (vector.X != 0.0f)
        return false;
    if (vector.Y == 0.0f) {
        if (vector.Z == 0.0f)
            return true;
    }
    return false;
}

void Character::roundCorner(const vector3df& corner)
{
    if (isZero(cornerOffset)) {
        cornerOffset = corner;
        return;
    }
    cornerOffset += corner;
    vector3df position = GetPosition();
    setDestination(vector3df(cornerOffset.X * 500.0f + position.X, cornerOffset.Y * 500.0f + position.Y,
        cornerOffset.Z * 500.0f + position.Z), 100);
}

void Character::cutoffManeuver()
{
    vector3df position = target->dispatch__f44()->getPosition(target);
    vector3df forward = target->dispatch__f44()->getForward(target);
    destination = forward * 300.0f + position;
    if ((destination - vehicle__f44->dispatch__f44()->getPosition(vehicle__f44)).getLengthSQ() < 10000.0f)
        maneuver = 0;
}

void Character::pitManeuver()
{
    LevelObject* targetVehicle = target__f45->dispatch__f45()->getVehicle(target__f45);
    vector3df position = targetVehicle->dispatch__f45()->getPosition(targetVehicle);
    vector3df forward = targetVehicle->dispatch__f45()->getForward(targetVehicle);
    float x = position.X;
    float offset;
    if (maneuver == 2)
        offset = forward.Y * 200.0f;
    else
        offset = forward.Y * -200.0f;
    position.X = x + offset;
    position.Y += forward.X * -200.0f;
    destination = position;
    if ((destination - vehicle__f45->dispatch__f45()->getPosition(vehicle__f45)).getLengthSQ() < 10000.0f)
        maneuver = 0;
}

void Character::elevate(float height)
{
    matrix4 transform(sceneNode__f46->dispatch->getRelativeTransformation(sceneNode__f46));
    transform[14] += height;
    sceneNode__f46->dispatch->setRelativeTransformation(sceneNode__f46, transform);
    sceneNode__f46->dispatch->updateAbsolutePosition(sceneNode__f46, false);
}

void Character::show(bool visible)
{
    if (visible) {
        hidden = false;
        flags |= 2;
        if (sceneNode__f47) {
            sceneNode__f47->dispatch->setVisible(sceneNode__f47, true);
            shadowNode->dispatch->setVisible(shadowNode, true);
        }
        if (!isPlayer()) {
            registry->dispatch->remove(registry, this);
            GameObjectManager::s_gom->Add(asLevelObject(), 0);
        }
    } else {
        hidden = true;
    }
}

void Character::hide()
{
    if (!isInAVehicle())
        flags &= ~2;
    if (sceneNode__f47)
        sceneNode__f47->dispatch->setVisible(sceneNode__f47, false);
    if (isPlayer())
        return;
    if (Lock::getInstance()->target == this)
        Lock::getInstance()->setTarget(0);
    if (!isInAVehicle()) {
        registry->dispatch->remove(registry, this);
        GameObjectManager::s_gom->Add(asLevelObject(), 2);
    }
}

void Character::cleanPhysic()
{
    removeCollisions();
    if (physics)
        physics->ResetPlaneGrounds();
    if (!isPlayer()) {
        if (body) {
            Box2DUserInfo* info = (Box2DUserInfo*)body->GetUserData();
            if (info) {
                info->~Box2DUserInfo();
                Box2DUserInfo::Free(info);
                body->SetUserData(0);
            }
            PhysicAttributes::s_world->DestroyBody(body);
            body = 0;
        }
        if (physics) {
            delete physics;
            physics = 0;
        }
    }
}

static inline int currentTime()
{
    return Application::GetInstance()->device__f50->timer->getTime();
}

void Character::meleeAttack()
{
    if (isMeleeBlocked() || (isCurrentPlayer() && Application::GetInstance()->controls->isLocked())) {
        meleeHits = 0;
        meleeCombo = -1;
        meleeChained = false;
        return;
    }

    const int now = currentTime();
    const int elapsed = now - lastMeleeTime;
    if (!isCurrentPlayer()) {
        const int roll = lrand48() % 100;
        const int chance = meleeChance();
        if ((roll > chance || elapsed > 250) && elapsed <= 999)
            return;
    }

    if (meleeCombo < 0) {
        if (!isCurrentMainAnimation(103) || isMainAnimationEnded()) {
            meleeChained = false;
            meleeCombo = 0;
            meleeHits = 0;
        } else if (meleeHits <= 0) {
            meleeHits++;
        }
    } else {
        meleeChained = elapsed <= 250;
        if (meleeHits <= 0)
            meleeHits++;
    }

    lastMeleeTime = now;
    lastCombatTime = currentTime();
    onCombat();
}

void Character::meleeKick()
{
    if (isMeleeBlocked() || (isCurrentPlayer() && Application::GetInstance()->controls->isLocked())) {
        meleeHits = 0;
        meleeCombo = -1;
        meleeChained = false;
        return;
    }
    if (isCurrentMainAnimation(103) && !isMainAnimationEnded())
        return;

    AnimationManager::getInstance()->switchAnimation(animationSet, 103, animationSet, lrand48() % 2 + 38);
    if (AnimationManager::getInstance()->getAnimation(animationSet, 103) <= 0)
        return;

    setAnimation2(103, 1.0f, false, 1, 125, onMeleeKickAnimationEnd);
    lastCombatTime = currentTime() + 2000;
    if (!isInMeleeRange()) {
        CharacterSFXManager::getInstance()->playMeleeWooshSFX(this, meleeCombo);
        return;
    }

    CharacterSFXManager::getInstance()->playMeleeWooshSFX(this, meleeCombo);
    CharacterSFXManager::getInstance()->playMeleeAttackSFX(this, meleeCombo);
    turnToward(target->GetPosition(), false);
    switch (LevelObject::s_type[target->typeIndex]) {
    case 8:
    case 11:
        static_cast<Character*>(target)->meleeKicked();
        if (isCurrentPlayer()) {
            const Vector3 position = GetPosition();
            const Vector3 targetPosition = target->GetPosition();
            Vector3 away = position - targetPosition;
            away.normalize();
            const Vector3 front = GetFront();
            const b2Vec2 velocity = 1000.0f * b2Vec2(front.X, front.Y);
            collisionBody->SetLinearVelocity(velocity);
        }
        break;
    }
    target->applyDamage(10, 1, this);
}

void Character::meleeHit()
{
    if (isMeleeBlocked() || (isCurrentPlayer() && Application::GetInstance()->controls->isLocked())) {
        meleeHits = 0;
        meleeCombo = -1;
        meleeChained = false;
        return;
    }
    if (!isCurrentMainAnimation(103) || isMainAnimationEnded()) {
        if (meleeHits > 0 && meleeCombo == -1) {
            meleeCombo = 0;
            meleeHits--;
        }
        if (getWeapon()->getWeaponType() != 1)
            AnimationManager::getInstance()->switchAnimation(animationSet, 103, animationSet, meleeCombo + 13);
        else
            AnimationManager::getInstance()->switchAnimation(animationSet, 103, animationSet, meleeCombo + 110);
        if (AnimationManager::getInstance()->getAnimation(animationSet, 103) <= 0)
            return;

        m_flinchVariant = -1;
        setAnimation2(103, 1.0f, false, 1, 125, onMeleeHitAnimationEnd);
        lastCombatTime = currentTime() + 2000;
        if (isInMeleeRange()) {
            CharacterSFXManager::getInstance()->playMeleeWooshSFX(this, meleeCombo);
            CharacterSFXManager::getInstance()->playMeleeAttackSFX(this, meleeCombo);
            turnToward(target->GetPosition(), false);
            if (isCurrentPlayer()) {
                const Vector3 position = GetPosition();
                const Vector3 targetPosition = target->GetPosition();
                Vector3 away = position - targetPosition;
                away.normalize();
                const Vector3 front = GetFront();
                const b2Vec2 velocity = 1000.0f * b2Vec2(front.X, front.Y);
                collisionBody->SetLinearVelocity(velocity);
            }
            if (meleeCombo == 2 && getWeapon()->getWeaponType() == 2) {
                AOEDamage(this, GetPosition(), GetFront(), getWeapon()->getRange(), getWeapon()->getAngle(),
                    getWeapon()->getDamage() * 2);
                return;
            }
            if (GameObjectManager::isCharacter(target)) {
                Character* victim = static_cast<Character*>(target);
                if (!victim->meleeOpponent
                    && (!victim->isCurrentPlayer() || (!(victim->stateFlags & 1) && !victim->hasAttacked(500)))) {
                    victim->b1105 = true;
                    victim->m_flinchVariant = meleeCombo;
                    if (!victim->isCurrentPlayer())
                        victim->turnToward(GetPosition(), false);
                }
            }
            const int damage = getWeapon()->getDamage() * (meleeCombo == 2 ? 2 : 1);
            target->applyDamage(damage, 1, this);
        } else {
            CharacterSFXManager::getInstance()->playMeleeWooshSFX(this, meleeCombo);
        }
    }
}

void Character::lowerWeapon(bool resetCombat)
{
    if (AnimationManager::isFullAnimation(currentAnimation)) {
        
        if (isInAVehicle() || (static_cast<int>(stateFlags << 15) < 0)) {
            if (GameObjectManager::isMoto(getVehicle__f51()) || GameObjectManager::isBoat(getVehicle__f51())) {
                if (getVehicle__f51()->isStopped())
                    setAnimation2(159, 1.0f, false, 6, 125, 0);
                else
                    setAnimation2(156, 1.0f, false, 6, 125, 0);
            }
        } else if (isInDeepWater()) {
            setAnimation2(134, 1.0f, false, 6, 125, 0);
        } else {
            setAnimation2(83, 1.0f, false, 6, 125, 0);
        }
    } else if (!isCurrentSubAnimation(121)) {
        removeSubAnimation(125);
    }

    updateSubAnimation();
    aimTime = 0;
    aiming = false;
    weaponRaised = false;
    if (resetCombat)
        lastCombatTime = 0;
}

void Character::moveCovered(float angle, float speed)
{
    if (Application::GetInstance()->subsystem->timer->getTime() < lastShotTime + 300)
        return;
    if (isCurrentMainAnimation(121))
        return;

    float scale = calculateScale(speed);
    int animation;
    if (isCurrentMainAnimation(1)) {
        animation = coverCrouched ? 84 : 86;
        scale = 1.0f;
        coverRequested = true;
    } else {
        if (speed >= 1.0f) {
            glitch::core::quaternion rotation;
            Vector3 direction;
            rotation.fromAngleAxis(-(angle - glitch::core::PI), Vector3(0.0f, 0.0f, 1.0f));
            direction = rotation * cameraDirection;
            direction.Z = 0.0f;
            direction.normalize();
            const Vector3 forward(movementNormal);
            const float facing = forward.dotProduct(direction);
            if (facing > 0.9396926f) {
                Vector3 look;
                look = rotation.fromAngleAxis(angle, Vector3(0.0f, 0.0f, 1.0f))
                    * (CameraManager::getInstance()->getLookAt() - CameraManager::getInstance()->getPosition()).normalize();
                if (isCurrentPlayer() && -forward.X * look.X + -forward.Y * look.Y + -forward.Z * look.Z > 0.707f && !hurdling && !m_climbing
                    && !isCurrentMainAnimation(121) && m_coverShape->m_type == 1) {
                    Box2DUserInfo* info = static_cast<Box2DUserInfo*>(m_coverShape->m_body->GetUserData());
                    if (info->height - GetPosition().Z <= 110.0f && info->height - GetPosition().Z >= 40.0f) {
                        const b2Vec2 size = m_coverShape->m_obb.extents;
                        const b2Mat22 orientation = m_coverShape->m_obb.R;
                        const b2Vec2 normal(movementNormal.X, movementNormal.Y);
                        const b2Vec2 extents = b2Mul(m_coverShape->m_body->m_xf.R, b2Mul(orientation, size));
                        const float thickness = __builtin_fabsf(b2Dot(normal, extents)) * 2.0f;
                        if (thickness > 0.15f) {
                            Vector3 hit;
                            if (!Player::s_player->TestRay(Player::s_player->GetPosition() + Vector3(0.0f, 0.0f, 120.0f),
                                    -movementNormal * 160.0f, false, true, false, &hit, 0, 0, 0)) {
                                if ((Player::s_player->GetPosition() + Vector3(0.0f, 0.0f, 120.0f) - hit).getLengthSQ()
                                    > 6400.0f) {
                                    leaveCover();
                                    climb(info, movementNormal);
                                }
                            } else {
                                leaveCover();
                                if (info->height - GetPosition().Z >= 90.0f && thickness <= 1.1f
                                    && !Player::s_player->TestRay(Player::s_player->GetPosition()
                                                + Vector3(0.0f, 0.0f, 60.0f) - movementNormal * 160.0f,
                                        Vector3(30.0f, 0.0f, -120.0f), false, true, false, 0, 0, 0, 0))
                                    hurdle(movementNormal);
                                else
                                    climb(info, movementNormal);
                            }
                            return;
                        }
                    }
                }
                speed = 0.0f;
            } else if (facing < -0.9396927f) {
                if (isCurrentPlayer())
                    static_cast<Player*>(this)->unobservedSlot31();
                speed = 0.0f;
            }
        }
        if (speed > 0.0f) {
            if (isCurrentPlayer())
                updateCoverMovementDirection(angle);
            animation = coverCrouched ? 166 : 168;
        } else {
            animation = coverCrouched ? 84 : 86;
            coverMoving = true;
            scale = 1.0f;
        }
    }
    setAnimation2(animation, scale, true, 1, 125, 0);
}

void Character::takeCover()
{
    if (coverLocked || isCoverBlocked())
        return;

    if (movementState != 2) {
        coverLeft = false;
        coverRight = false;
        coverPeekLeft = false;
        coverPeekRight = false;
        movementState = 2;
        coverEntered = true;
        coverDirection = -1;
        coverMoving = true;
        AnimationManager::getInstance()->getCombatAnimList(*this, *getWeapon());
        setMoveAnimation(0.0f, true);
        cover->slot->marker->active = true;
    }

    if (isBehindCover() || isGoingBehindCover())
        return;

    coverRequested = true;
    coverPending = true;
    if (coverCrouched) {
        if (isCurrentAnimation(127, true)) {
            if (isMainAnimationEnded()) {
                setAnimation2(128, 1.0f, false, 6, 125, 0);
                setNextAnimation2(84, 1.0f, true, 1, 125);
            }
        } else if (!coverTransition) {
            setAnimation2(128, 1.0f, false, 6, 125, 0);
            setNextAnimation2(84, 1.0f, true, 1, 125);
        }
    } else {
        if (isCurrentAnimation(127, true)) {
            if (isMainAnimationEnded())
                setAnimation2(86, 1.0f, false, 6, 125, 0);
        } else {
            setAnimation2(86, 1.0f, false, 6, 125, 0);
        }
    }
}

void Character::slowToStop()
{
    Vector3 delta(destination);
    delta -= vehicle->GetPosition();
    const float distanceSQ = delta.getLengthSQ();
    const float speed = vehicle->getSpeed();
    if (distanceSQ < 300000.0f && speed > 5.0f) {
        vehicle->brake(1.0f);
        onStopped();
    } else if (distanceSQ < 250000.0f) {
        vehicle->brake(1.0f);
    } else if (distanceSQ < 2000000.0f) {
        vehicle->brake((distanceSQ - 360000.0f) / -160000.0f + 1.0f);
    } else {
        vehicle->accelerate(0.5f);
    }
}

void Character::updateCoverMovementDirection(float angle)
{
    if (coverMoving) {
        movementNormal = coverNormal;
        cameraDirection = CameraManager::getInstance()->camera->getTarget()
            - CameraManager::getInstance()->camera->getAbsolutePosition();
        cameraDirection.normalize();
        coverMoving = false;
    }

    glitch::core::quaternion rotation;
    rotation.fromAngleAxis(-(angle - glitch::core::PI), Vector3(0.0f, 0.0f, 1.0f));
    Vector3 rotated;
    rotated = rotation * cameraDirection;
    const Vector3 side(-movementNormal.Y, movementNormal.X, 0.0f);
    coverForward = side.dotProduct(rotated) > 0.0f;
}

void Character::checkDestination()
{
    if (LevelObject* aiDestination = getAIDestination())
        setDestinationFromAIDestination(aiDestination);

    Vector3 hit;
    Vector3 lastFree;
    bool blocked;
    if ((stateFlags & 0x400) && getVehicle__f55()) {
        const Vector3& from = vehicle__f55->GetPosition();
        LevelObject* currentVehicle = vehicle__f55;
        const Vector3& to = destination - currentVehicle->GetPosition();
        blocked = currentVehicle->TestRay(from, to, false, false, true, &hit, 0, 0, &lastFree);
    } else {
        Vector3 from = mountNode->getAbsolutePosition();
        from.Z += (from.Z - GetPosition().Z) * -0.5f;
        const Vector3 to = destination - from;
        blocked = TestRay(from, to, false, false, true, &hit, 0, 0, &lastFree);
    }

    if (blocked)
        reachableDestination = destination;
    else
        reachableDestination = lastFree;
    checkDistance(destination);
}

bool Character::moveTo(glitch::core::vector3d<float> target)
{
    vector3df position = GetPosition();
    position.Z = 0.0f;
    target.Z = 0.0f;
    if ((float)arrivalRadius >= (position - target).getLengthSQ()) {
        Stop();
        return true;
    }
    if (hasFlag(0x400) && getVehicle())
        return false;
    turnToward(reachableDestination, false);
    return false;
}

void Character::initPhysic()
{
    if (!collisionBody) {
        if (!physics__f56)
            physics__f56 = new (CHARACTER_FILE, 3921, 1) PhysicAttributes(1, 0, true);
        if (vehicle)
            physics__f56->SetPhysicInfo(*vehicle->physics__f56, 0, 0);
        b2BodyDef body;
        body.linearDamping = 0.0f;
        body.angularDamping = 0.0f;
        body.isBullet = false;
        body.position = b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f);
        body.allowSleep = false;
        collisionBody = PhysicAttributes::s_world->CreateBody(&body);
        b2CircleDef shape;
        shape.radius = 0.3f;
        shape.restitution = 0.0f;
        shape.density = 1.0f;
        shape.friction = 0.3f;
        if (static_cast<Character*>(Player::s_player) == this) {
            shape.filter.categoryBits = 2;
            shape.filter.maskBits = 0xffff;
        } else {
            shape.filter.categoryBits = 4;
            shape.filter.maskBits = 0xffff;
        }
        shape.filter.groupIndex = physics__f56->getIndex() + 1;
        collisionFilter__f56 = shape.filter;
        collisionBody->CreateShape(&shape);
        collisionBody->SetMassFromShapes();
        collisionBody->SetUserData(new (CHARACTER_FILE, 3955, 0)
            Box2DUserInfo(this, 0.0f, 0.0f, 0.0f, 0.0f, false, reinterpret_cast<void*>(-1), 0.0f, 0.0f));
    }
    resetCollisions();
}

static const char kHeadNodeName[] = "Bip01_Head-node";

int gNumAnim;

void Character::bindAnimation(AnimationInfo& info, glitch::scene::ISceneNode* node, bool attachShadow)
{
    if (!node)
        node = sceneNode;
    AnimationInfo* data = static_cast<AnimationInfo*>(node->getUserPointer());
    if (data) {
        info.animationSet = data->animationSet;
        info.treeSelector = data->treeSelector;
        // The first child that carries animation data.
        glitch::scene::ISceneNode* child = 0;
        for (glitch::scene::SceneNodeIterator it = node->children.begin(); it != node->children.end(); ++it) {
            child = &*it;
            if (child->getUserPointer())
                break;
            child = 0;
        }
        if (child) {
            node->updateAbsolutePosition(false);
            info.mesh = GS3DStuff::FindAMesh(child);
        }
    } else {
        const int id = getAnimationDataBaseID();
        info.animationSet = new (CHARACTER_FILE, 3807, 1) SceneAnimationSet(id);
        info.treeSelector = new (CHARACTER_FILE, 3808, 1) AnimatorTreeSelector();
        info.treeSelector->createTrees(node, info.animationSet, true, true);
        ++gNumAnim;
        info.mesh = GS3DStuff::FindAMesh(node);
    }
    info.root = node->getSceneNodeFromUID(kBipNodeName);
    info.shadow = node->getSceneNodeFromUID(kShadowNodeName);
    info.head = node->getSceneNodeFromUID(kHeadNodeName);
    if (attachShadow)
        Application::GetInstance()->sceneHolder->scene->root->addChild(info.shadow);
}

void Character::debug(glitch::video::IVideoDriver*)
{
    using glitch::video::SColor;

    if (gDebugPathFinding) {
        {
            Vector3 position = GetPosition();
            position.Z += 100.0f;
            Vector3 target = destination;
            target.Z = slot37__f57();
            GS3DStuff::draw3DLineBuffered(position, target, SColor(255, 255, 255, 255));
        }
        {
            Vector3 position = GetPosition();
            position.Z += 75.0f;
            Vector3 target = reachableDestination;
            target.Z = slot37__f57();
            GS3DStuff::draw3DLineBuffered(position, target, SColor(255, 0, 0, 255));
        }
    }
    if (!gDebugCharacter)
        return;

    {
        const Vector3 right = GetRight();
        const Vector3 front = GetFront();
        const glitch::core::CMatrix4<float>& transform = sceneNode->getAbsoluteTransformation();
        const float upX = transform.M[8];
        const float upY = transform.M[9];
        const float upZ = transform.M[10];
        Vector3 origin = GetPosition();
        origin.Z += 100.0f;

        const float rightEndY = right.Y * 300.0f + origin.Y;
        const float rightEndX = right.X * 300.0f + origin.X;
        Vector3 endpoint(rightEndX, rightEndY, origin.Z);
        GS3DStuff::draw3DLineBuffered(origin, endpoint, SColor(255, 0, 0, 255));

        const float frontEndY = front.Y * 300.0f + origin.Y;
        const float frontEndX = front.X * 300.0f + origin.X;
        endpoint = Vector3(frontEndX, frontEndY, origin.Z);
        GS3DStuff::draw3DLineBuffered(origin, endpoint, SColor(255, 0, 255, 0));

        const float upEndY = upY * 300.0f + origin.Y;
        const float upEndZ = upZ * 300.0f + origin.Z;
        const float upEndX = upX * 300.0f + origin.X;
        endpoint = Vector3(upEndX, upEndY, upEndZ);
        GS3DStuff::draw3DLineBuffered(origin, endpoint, SColor(255, 255, 0, 0));
    }
}

void Character::updateCameraOffset(float amount)
{
    if (cameraTracksTarget && !slot68__f58() && cameraTarget) {
        Vector3 position = GetPosition();
        Vector3 targetPosition = cameraTarget->GetPosition();
        const float y = position.Y - targetPosition.Y;
        const float z = position.Z - targetPosition.Z;
        const float x = position.X - targetPosition.X;
        Vector3 away(x, y, z);
        cameraOffset = away.normalize();
        return;
    }
    Vector3 front = GetFront();
    if (!cameraFacesFront) {
        front = -front;
    }
    const float frontX = front.X;
    const float frontY = front.Y;
    const float frontZ = front.Z;
    const float step = GS3DStuff::s_dt * 0.001f;
    const float backX = -frontX;
    const float deltaX = amount * backX;
    cameraOffset.X = step * deltaX + cameraOffset.X;
    const float backY = -frontY;
    const float deltaY = amount * backY;
    cameraOffset.Y = step * deltaY + cameraOffset.Y;
    const float backZ = -frontZ;
    const float deltaZ = amount * backZ;
    cameraOffset.Z = step * deltaZ + cameraOffset.Z;
    cameraOffset.normalize();
}

bool Character::onMeleeHitAnimationEnd(Character* character, AnimationManager::Clip)
{
    bool result;
    if (character->meleeHitsPending == 0) {
        result = true;
        if (Application::GetInstance()->subsystem->timer->getTime() - character->lastMeleeHitTime < 250)
            return result;
    }
    if (character->meleeHitsPending > 0 && character->meleeHitChaining) {
        result = false;
        if (++character->meleeHitIndex > 2) {
            character->meleeHitIndex = -1;
            result = character->setAnimation2(1, 1.0f, false, 1, 125, 0);
        }
        if (__builtin_expect(--character->meleeHitsPending <= 0, 0))
            character->meleeHitChaining = false;
        character->lastMeleeHitTime = Application::GetInstance()->subsystem->timer->getTime();
        return result;
    }
    if (character->meleeHitIndex < 0)
        return character->setAnimation2(1, 1.0f, false, 1, 125, 0);
    AnimationManager::getInstance()->switchAnimation(character->animationSet, 103, character->animationSet,
                                                     character->meleeHitIndex + 113);
    result = false;
    if (AnimationManager::getInstance()->getAnimation(character->animationSet, 103) > 0)
        result = character->setAnimation2(103, 1.0f, false, 1, 125, onMeleeHitReturnAnimationEnd);
    character->meleeHitIndex = -1;
    character->setNextAnimation2(1, 1.0f, false, 1, 125);
    return result;
}

float Character::setMoveAnimation(float speed, bool alternate)
{
    float scale = calculateScale(speed);
    int animation;
    if (field665) {
        running = false;
        if (speed > 0.0f) {
            animation = 133;
        } else {
            scale = 1.0f;
            animation = 134;
        }
    } else {
        if (running && speed > 0.5f) {
            Weapon* weapon = getCurrentWeapon();
            if (weapon && getCurrentWeapon()->isTwoHanded())
                AnimationManager::getInstance()->switchAnimation(animationSet, 131, animationSet, 132);
            else
                AnimationManager::getInstance()->switchAnimation(animationSet, 131, animationSet, 131);
            field4a8 = false;
            animation = 131;
        } else {
            running = false;
            if (speed > 0.5f) {
                animation = alternate ? 123 : 3;
            } else if (speed > 0.0f) {
                animation = alternate ? 164 : 5;
            } else {
                scale = 1.0f;
                animation = 83;
            }
        }
    }
    setAnimation2(animation, scale, true, 1, 125, 0);
    return scale;
}

void Character::changeWeapon(int id)
{
    if (GameObjectManager::isCritter(this))
        return;
    if (!isPlayer()) {
        if (weapon)
            GameObjectManager::s_gom->releaseWeapon(getCurrentWeapon());
        weapon = WeaponManager::createWeapon(id);
        glitch::scene::ISceneNode* hand = sceneNode->getSceneNodeFromUID(kRightHandWeaponNode);
        hand->removeAll();
        hand->addChild(weapon->node);
        hand->setVisible(true);
        if (__builtin_expect(weapon->isDouble(), 1)) {
            glitch::scene::ISceneNode* otherHand = sceneNode->getSceneNodeFromUID(kLeftHandWeaponNode);
            otherHand->removeAll();
            otherHand->addChild(weapon->secondNode);
            otherHand->setVisible(true);
        }
        weapon->show();
    }
    AnimationManager::getInstance()->getCombatAnimList(*this, *getCurrentWeapon());
    if (slot68__f61()) {
        if (weaponRaised__f61) {
            if (AnimationManager::getInstance()->getAnimation(animationSet, 1) > 0)
                setAnimation2(1, 1.0f, false, 6, 125, 0);
        } else {
            moveCovered(0.0f, 0.0f);
        }
    } else {
        updateSubAnimation();
        if (weaponRaised__f61)
            lowerWeapon(true);
    }
}

void Character::updateSceneNode()
{
    if (!isInAVehicle() && body)
        LevelObject::SetPosition(Vector3(body->m_xf.position.x * 100.0f, body->m_xf.position.y * 100.0f, GetPosition().Z));
    sceneNode->setRotation(GetRotation());

    Vector3 shadowPosition;
    if (state == 8)
        shadowPosition = mountNode->getAbsolutePosition();
    else
        shadowPosition = sceneNode->getAbsolutePosition();
    shadowPosition.Z = waterLevel + 3.0f;
    m_shadow->setPosition(shadowPosition);

    const PhysicAttributes* attributes = physics;
    const PlaneGround* ground = attributes->planes;
    if (ground->onGround) {
        glitch::core::quaternion rotation;
        if (ground->normal.dotProduct(Vector3(0.0f, 0.0f, 1.0f)) <= -1.0f)
            rotation.fromAngleAxis(glitch::core::PI, Vector3(0.0f, 0.0f, 1.0f));
        else
            rotation.rotationFromTo(attributes->planes->normal, Vector3(0.0f, 0.0f, 1.0f));
        m_shadow->setRotation(rotation);
    }
}

void Character::die(bool idleDeath, bool)
{
    slot71__f62();
    b1149 = false;
    if (!subAnimation)
        removeSubAnimation(0);

    if (idleDeath && !isCurrentMainAnimation(74) && !isCurrentMainAnimation(73)
        && !isCurrentMainAnimation(72) && !isCurrentMainAnimation(26)
        && !isCurrentMainAnimation(27) && !isCurrentMainAnimation(28)
        && !isCurrentMainAnimation(29) && !isCurrentMainAnimation(30)
        && !isCurrentMainAnimation(94) && !isInAVehicle() && (owner->flags & 1)
        && !subAnimation) {
        slot98__f62(89, 1.0f, false, 6, 125, 0);
        stateFlags |= 0x2000;
    } else {
        slot98__f62(72, 1.0f, false, 6, 125, 0);
        stateFlags |= 0x4000;
    }

    if (isInAVehicle() && slot67__f62()->exposed) {
        slot51__f62(29);
    } else {
        if (state__f62 == 4)
            slot51__f62(24);
        if (state__f62 != 5)
            slot51__f62(14);
    }

    removeCollisions();
    glitch::core::vector3d<float> position = sceneNode__f62->getAbsolutePosition();
    showBloodPuddle(position, idleDeath);

    if (isCurrentPlayer()) {
        if (Player::s_player->attachment() && Player::s_player->attachment()->toggle)
            Player::s_player->attachment()->toggle->setVisible(false);
        removeBloodPuddle();
    }

    if (GetMetatype() != 4) {
        AchievementManager* achievements;
        if (burning) {
            achievements = AchievementManager::s_achievementManager;
            achievements->recordNumPplBurntStat();
        } else {
            achievements = AchievementManager::s_achievementManager;
        }
        achievements->recordDeath(*this);
    }

    if (vehicle && vehicle->getDriver() == this)
        vehicle->setDriver(0);
    b1105 = false;
    b1637 = false;
    stateFlags &= ~1u;
}

inline __attribute__((used, noinline)) int AllInOneDefinition::GetMeshIdx(const char* name) const
{
    for (unsigned int i = 0; i < meshNames.size(); ++i) {
        if (strstr(name, meshNames[i]))
            return i;
    }
    return -1;
}

inline AllInOneInfo::~AllInOneInfo()
{
    delete animation.treeSelector;
    animation.treeSelector = 0;
    delete animation.animationSet;
    animation.animationSet = 0;
    node->drop();
}

bool Character::getNextWaypoint(glitch::core::vector3d<float>& out)
{
    if (!m_path)
        return false;
    if (m_loopPath) {
        if (m_waypointIndex + 1 < m_path->getWaypointCount())
            return m_path->getWaypoint(m_waypointIndex + 1, out);
        return m_path->getWaypoint(0, out);
    }
    if (m_waypointIndex + 1 < m_path->getWaypointCount())
        return m_path->getWaypoint(m_waypointIndex + 1, out);
    return false;
}

// Moves on to the next waypoint. At the end a looping path starts again and any other path stops.
bool Character::nextWaypoint(glitch::core::vector3d<float>& out)
{
    if (!m_path)
        return false;
    ++m_waypointIndex;
    if (!m_loopPath) {
        if (m_waypointIndex >= m_path->getWaypointCount())
            Stop();
    } else if (m_waypointIndex >= m_path->getWaypointCount()) {
        m_waypointIndex = 0;
    }
    return m_path->getWaypoint(m_waypointIndex, out);
}

void Character::setNextAnimation(int anim, float speed, bool loop, int blendIn, int blendOut,
    AnimationEndCallback callback)
{
    if (AnimationManager::isSubAnimation(anim))
        m_nextSubAnimation.set(anim, speed, loop, blendIn, blendOut, callback);
    else
        m_nextAnimation.set(anim, speed, loop, blendIn, blendOut, callback);
}

void Character::setNextAnimation2(int anim, float speed, bool loop, int blendIn, int blendOut)
{
    const int clipId = AnimationManager::getInstance()->getAnimation(animationSetRef(), anim);
    if (AnimationManager::isSubAnimation(clipId)) {
        m_nextSubAnimation__f66.clipId = clipId;
        m_nextSubAnimation__f66.requestedAnim = anim;
    } else {
        m_nextAnimation__f66.clipId = clipId;
        m_nextAnimation__f66.requestedAnim = anim;
    }
    setNextAnimation(AnimationManager::getInstance()->getAnimationDescriptor(clipId)->anim, speed,
        loop, blendIn, blendOut, 0);
}

void Character::setGuardZone(glitch::core::vector3d<float> position, glitch::core::vector3d<float> direction)
{
    glitch::core::quaternion orientation;
    orientation.rotationFromTo(-direction, glitch::core::vector3d<float>(0.0f, 1.0f, 0.0f));
    orientation.normalize();
    setGuardZone(position, orientation);
}

// Reloads at once, and plays the reload animation when the character is on screen.
void Character::reloadWeaponImmediately()
{
    if (!getWeapon()->hasAmmo(getWeaponInfos()))
        return;

    if (isVisible()) {
        if (isCurrentMainAnimation(121))
            return;
    } else {
        getWeapon()->reload(getWeaponInfos());
        getWeapon()->playReloadSound(this);
        return;
    }

    if (getWeapon() && getWeapon()->isGrenade()) {
        getWeapon()->reload(getWeaponInfos());
        if (getWeapon()->getWeaponType() == 12)
            getWeapon()->reloadGrenade(getWeaponInfos());
        else
            getWeapon()->reloadMolotov(getWeaponInfos());
        lastCombatTime = Application::GetInstance()->device__f50->timer->getTime();
    }

    if (AnimationManager::getInstance()->getAnimation(animationSet, 121) > 0) {
        coverRequested = true;
        setAnimation2(121, 1.0f, false, 6, 125, 0);
        getWeapon()->playReloadSound(this);
        if (isCovered())
            coverPending = true;
    }
}

bool Character::isReadyToShoot() const
{
    if (!hasWeaponDrawn())
        return true;
    if (isCurrentAnimation(127, true))
        return true;
    if (isCurrentAnimation(1, true)) {
        if (!m_aimReady)
            return true;
        if (isMainAnimationEnded())
            return true;
    }
    if (__builtin_expect(isCurrentAnimation(85, true), 0)
        || isCurrentAnimation(87, true))
        return isMainAnimationEnded();
    return false;
}

bool Character::onMeleeKickedAnimationEnd(Character* character, AnimationManager::Clip)
{
    character->setMeleeState(13);
    AnimationManager::getInstance()->switchAnimation(character->m_animationSet, 103,
        character->m_animationSet, 73);
    if (AnimationManager::getInstance()->getAnimation(character->m_animationSet, 103) <= 0)
        return false;
    return character->setAnimation2(103, 1.0f, false, 6, 125, 0);
}

bool Character::onMeleeFlinchReturnAnimationEnd(Character* character, AnimationManager::Clip)
{
    character->m_meleeFlinching = false;
    character->m_meleeRecoverTime = Application::GetInstance()->m_timers->clock->getTime();
    if (!character->getCurrentWeapon()->isMelee())
        character->setAnimation2(83, 1.0f, false, 6, 125, 0);
    return character->setAnimation2(1, 1.0f, false, 6, 125, 0);
}

void Character::updateSubAnimation()
{
    if (AnimationManager::isFullAnimation(m_mainClipId))
        return;
    AnimationManager::getInstance();
    if (m_subAnimationClip >= 0 && !m_subAnimationLoop) {
        if (!isSubAnimationEnded()
            && (!(m_flags & 1) || !ScriptManager::getInstance()->isInCinematic()))
            return;
        if (m_subAnimation == 1 || m_subAnimation == 127 || m_subAnimation == 121)
            return;
    }
    int subAnimation;
    if (m_mainAnimation == 3 || m_mainAnimation == 123)
        subAnimation = 125;
    else if (m_mainAnimation == 164)
        subAnimation = 169;
    else if (m_mainAnimation == 5)
        subAnimation = 6;
    else
        subAnimation = 91;
    setAnimation2(subAnimation, 1.0f, false, 6, 125, 0);
}

void Character::setRandomDestination()
{
    if ((m_flags & 0x400) && getVehicle__f71()) {
        setDestination(m_vehicle__f71->m_physics->GetNextRandomPos(0, 1, m_vehicle__f71->getPosition__f71()), 500);
        return;
    }
    setDestination(m_physics->GetNextRandomPos(0, 0, getPosition__f71()), 100);
}

void Character::fireUpdate()
{
    if (m_firing) {
        if (m_fireEffect) {
            m_fireEffect->setPosition(getPosition__f72());
            m_fireEffect->setActive(true);
        }
        setWeaponState(0, 4, 0);
        if (Application::GetInstance()->m_timers__f72->clock->getTime() - m_fireStartTime > 5000)
            m_firing = false;
    } else if (m_fireEffect) {
        m_fireEffect->setActive(false);
    }
}

void Character::move(float direction, float speed)
{
    if (isCovered()) {
        moveCovered(direction, speed);
        return;
    }
    if (hurdling || m_climbing || state__f62) {
        if (speed == 0.0f) {
            movementFlags &= ~1u;
            m_rotateDirection = true;
        }
        return;
    }
    if (AnimationManager::isFullAnimation(currentAnimation) && isCurrentMainAnimation(1) && meleeCombo != -1) {
        if (weaponRaised) {
        } else {
            return;
        }
    }
    if (isCurrentMainAnimation(103) && !isMainAnimationEnded())
        return;
    m_meleeActive = false;
    meleeCombo = -1;
    meleeTarget = 0;
    m_flinchVariant = -1;
    m_lastFlinchVariant = -1;
    if (weaponRaised__f61 && hasMeleeWeapon())
        weaponRaised__f61 = 1;
    if (speed == 0.0f) {
        movementFlags &= ~1u;
        m_rotateDirection = true;
    } else {
        movementFlags |= 1u;
        if (!isLocked() || getWeapon()->isMelee() || getWeapon()->getWeaponType() != 15
            || canRotate(direction, speed, 0.01f)) {
            const glitch::core::quaternion rotation = calculateRotation(direction, speed);
            sceneNode->setRotation(rotation);
        }
    }
    const float offset = setMoveAnimation(speed, m_rotateDirection);
    if (cameraOffsetEnabled)
        updateCameraOffset(offset);
}

void Character::leaveCover()
{
    if (__builtin_expect(m_cover != 0, 0)) {
        onLeaveCover();
        if (m_facingWall)
            rotate(180.0f, 1.0f);
        setMoveAnimation(0.0f, true);
        m_cover = 0;
        m_aimReady = false;
        AnimationManager::getInstance()->getCombatAnimList(*this, *getCurrentWeapon());
        setMoveAnimation(0.0f, true);
        if (m_crouched && m_coverNode)
            m_coverNode->link->spot->occupied = false;
        m_crouched = false;
    }
}

void Character::onCombat()
{
    if (!m_target)
        return;
    if (getCurrentWeapon()->getWeaponType() == 15)
        return;
    const unsigned int now = Application::GetInstance()->m_timers__f74->clock->getTime();
    if (now < m_lastShoutTime + 10000)
        return;
    if (GameObjectManager::isCop(m_target))
        shout(18);
    else if (GameObjectManager::isCritter(m_target))
        shout(19);
    else
        shout(7);
    m_lastShoutTime = now;
}

void Character::moveToVehicle(Vehicle* vehicle)
{
    if (getMotionState()) {
        MotionState* state = getMotionState();
        state->velocityY = 0;
        state->velocityX = 0;
    }
    if (vehicle->m_driver && vehicle->m_driver != this) {
        if (isCurrentPlayer()) {
            vehicle->addPassenger(vehicle->m_driver);
            vehicle->m_driver->initAsPassenger();
            initInVehicle(vehicle);
        } else {
            setVehicle(vehicle);
            initAsPassenger();
            vehicle->addPassenger(this);
        }
    } else {
        initInVehicle(vehicle);
    }
}

void Character::initAsPassenger()
{
    AnimationManager::getInstance()->getDrivingAnimList(*this, *m_vehicle);
    setAnimation2(157, 1.0f, false, 6, 0, 0);
    m_flags &= ~0x400000u;
    m_flags |= 0x800000u;
    m_state = 2;
    setControlled(0);
    m_physicsFlags &= ~2u;
    m_flags |= 0x2000000u;
    removeCollisions();
    if (m_vehicle->m_immobile)
        m_vehicle->mobilize();
    removeCollisions();
    if (m_vehicle->m_seat)
        reparentNodeAndInheritOrientation(m_vehicle->m_seatNode, m_node);
    m_isPassenger = true;
}

void Character::climb(Box2DUserInfo* info, glitch::core::vector3d<float> target)
{
    turnToward(getPosition__f77() - target, false);
    m_climbing = true;
    if (isInWater()) {
        m_waterClimb = true;
        return;
    }
    if (info->height - getPosition__f77().Z >= 60.0f)
        m_highClimb = true;
    else
        m_lowClimb = true;
}

bool Character::canRotate(float angle, float target, float tolerance)
{
    const bool small = __builtin_fabsf(angle) < 1.5707964f;
    const bool negative = angle < 0.0f;
    float previous = m_lastTarget;
    if (previous < 0.0f) {
        m_lastTarget = target;
        previous = target;
        m_savedDirection = m_rotateDirection;
        m_lastSmall = small;
        m_lastNegative = negative;
    }
    const float delta = __builtin_fabsf(previous - target);
    bool result;
    if (target >= previous && tolerance >= delta) {
        m_savedDirection = m_rotateDirection;
        m_lastSmall = small;
        m_lastNegative = negative;
        result = true;
    } else {
        if (delta > 0.0f && (m_lastSmall != small || m_lastNegative != negative)) {
            if (m_savedDirection == m_rotateDirection)
                m_rotateDirection = !m_rotateDirection;
        }
        result = false;
    }
    m_lastTarget = target;
    return result;
}

void DeinitAllInOnes()
{
    for (int i = 0; i < 4; ++i) {
        std::vector<AllInOneInfo*, std::allocator<AllInOneInfo*> >& infos = gAllInOnes[i];
        for (int j = 0; j < infos.size(); ++j) {
            AllInOneInfo*& info = infos[j];
            delete info;
            info = 0;
        }
        infos.resize(0);
    }
    for (int i = 0; i < 4; ++i) {
        gAllInOneDefinitions[i].database = glitch::collada::CColladaDatabase();
        gAllInOneDefinitions[i].meshNames.resize(0);
    }
    gTempFirstTime = true;
}

// Creates the scene of one all-in-one character with its animation set and animator trees.
void AllInOneInfo::Construct(AllInOneDefinition& definition)
{
    MemStat before;
    GetMemStat(before);
    inUse = false;
    node = definition.database.constructScene(GetVideoDriver(), true);
    node->setUserPointer(&animation);
    animation.animationSet = new (CHARACTER_FILE, 167, 1) SceneAnimationSet(0);
    animation.treeSelector = new (CHARACTER_FILE, 168, 1) AnimatorTreeSelector();
    animation.treeSelector->createTrees(node, animation.animationSet, true, true);
    for (glitch::scene::SceneNodeIterator it = node->children.begin(); it != node->children.end(); ++it) {
        glitch::scene::ISceneNode* child = &*it;
        if (strstr(child->getName(), kCharacterMeshPrefix)) {
            child->setVisible(false);
            meshes.push_back(child);
        }
    }
    rootNode = node->getSceneNodeFromUID(kRootNodeName);
    if (!rootNode)
        rootNode = node->getSceneNodeFromUID(kBipNodeName);
    shadowNode = node->getSceneNodeFromUID(kShadowNodeName);
    MemStat after;
    GetMemStat(after);
}

// Returns the index of an unused scene of a definition, or -1. Inferred helper: retail has no symbol for it.
static inline int findFreeAllInOne(int index)
{
    const unsigned int count = gAllInOnes[index].size();
    for (int i = 0; (unsigned int)i < count; ++i) {
        if (!gAllInOnes[index][i]->inUse)
            return i;
    }
    return -1;
}

// Takes an unused all-in-one scene that has the mesh `name`, or creates one, and shows the mesh.
glitch::scene::ISceneNode* grabAllInOne(const char* name)
{
    if (!gUseAllInOneAnims || !strstr(name, kCharacterMeshPrefix))
        return 0;
    int i = 0;
    do {
        const int mesh = gAllInOneDefinitions[i].GetMeshIdx(name);
        if (mesh < 0)
            continue;
        int slot = findFreeAllInOne(i);
        if (slot < 0) {
            slot = gAllInOnes[i].size();
            gAllInOnes[i].resize(slot + 1);
            AllInOneInfo* created = new (CHARACTER_FILE, 329, 1) AllInOneInfo();
            gAllInOnes[i][slot] = created;
            created->Construct(gAllInOneDefinitions[i]);
        }
        AllInOneInfo* info = gAllInOnes[i][slot];
        glitch::scene::ISceneNode* node = info->meshes[mesh];
        node->setUserPointer(info);
        node->setVisible(true);
        node->setRenderingLayer(150);
        info->inUse = true;
        info->animation.treeSelector->reset();
        info->node->grab();
        return info->node;
    } while (++i < 4);
    return 0;
}

void Character::startDriving()
{
    if (m_vehicle->m_seatNode__f79)
        reparentNodeAndInheritOrientation(m_vehicle->m_seatNode__f79, m_node);
    if (__builtin_expect(m_flags & 4, 0) || __builtin_expect(isCurrentPlayer(), 0)) {
        Vehicle* vehicle = m_vehicle;
        const int state = vehicle->m_state;
        const unsigned int flags = vehicle->m_flags;
        if (!(flags & 0x20000000))
            vehicle->m_savedState = state;
        vehicle->m_flags = flags | 0x1000;
    } else {
        m_vehicle->clearChase();
    }
    AnimationManager::getInstance()->getDrivingAnimList(*this, *m_vehicle);
    setAnimation2(159, 1.0f, false, 0, 0, 0);
    m_flags |= 0x400;
    if (__builtin_expect(m_vehicle->isHighlighted(), 0)) {
        m_node->setVisible(false);
        if (m_controller && (m_controller->flags & 1))
            m_vehicle->showHighlight(m_highlightColour);
    }
    if (m_chaseTarget)
        m_chaseTarget->chaser = 0;
}

bool Character::onMeleeFlinchAnimationEnd(Character* character, AnimationManager::Clip clip)
{
    if (character->m_flinchVariant >= 0 && !character->m_hitCount)
        character->setMeleeState(13);
    if (character->m_knocked) {
        character->fallDown();
        return false;
    }
    bool result;
    if (character->m_flinchVariant >= 0) {
        AnimationManager::getInstance()->switchAnimation(character->m_animationSet, 103,
            character->m_animationSet, character->m_flinchVariant + 107);
        result = false;
        if (AnimationManager::getInstance()->getAnimation(character->m_animationSet, 103) > 0)
            result = character->playAnimation__f80(103, 1.0f, false, 1, 125,
                onMeleeFlinchReturnAnimationEnd);
        character->m_flinchVariant = -1;
        if (!character->m_hitCount)
            character->m_flinching = false;
    } else {
        result = false;
        if (!character->m_hitCount)
            result = character->setAnimation2(1, 1.0f, false, 6, 125, 0);
    }
    return result;
}

void Character::finishThrownOutOfVehicle()
{
    m_isPassenger = false;
    m_flags &= ~0x800400u;
    if (isCurrentPlayer() && getVehicle() && getVehicle()->GetMetatype() == 62)
        WeaponManager::s_weaponManager->lockWeapon(4, *Player::s_player->getWeaponInfos());
    m_thrown = true;
    if (!m_followTarget)
        clearFollowPath();
    fallDown();
    if (getAttacker()) {
        m_lastAttacker = getAttacker();
        setAttacker(0);
    }
    if (isCurrentPlayer()) {
        m_lastVehicle = 0;
        m_flinching = false;
    }
}

void Character::drive()
{
    m_flinchVariant = -1;
    if (__builtin_expect(!m_vehicle->canBeDriven(), 0)) {
        m_vehicle = 0;
    } else {
        m_flags &= ~0x400000u;
        m_state = 1;
        setControlled(0);
        m_physicsFlags &= ~2u;
        m_flags |= 0x400;
        m_vehicle->setDriver(this);
        removeCollisions();
        onEnterVehicle();
        if (m_vehicle->m_immobile)
            m_vehicle->mobilize();
        Vehicle* vehicle = m_vehicle;
        const int state = vehicle->m_state;
        if (!(vehicle->m_flags & 0x20000000))
            vehicle->m_savedState = state;
        removeCollisions();
        if (__builtin_expect(m_vehicle->GetMetatype() == 62, 0)) {
            WeaponManager::s_weaponManager->unlockWeapon(4, *Player::s_player->getWeaponInfos(), true);
            Weapon::s_loadGatlingFlash = true;
        }
    }
}

bool Character::isProgressingTowardDestination()
{
    if (++m_progressFrames < gProgressionFrames)
        return true;
    m_progressFrames = 0;
    const glitch::core::vector3d<float> delta = getPosition__f83() - m_progressPosition;
    m_progressPosition = getPosition__f83();
    return gProgressionDistance <= delta.getLengthSQ();
}

void Character::showFireSplash()
{
    if (!b_isFireOn)
        return;
    glitch::scene::ISceneNode* node = SceneNodeManager::getInstance()->grab(m_fireEffectId, 0, 0, 0);
    m_fireEffect__f84 = node;
    if (!node) {
        loadFireObjects(kFireObjectsFile);
        m_fireEffect__f84 = SceneNodeManager::getInstance()->grab(m_fireEffectId, 0, 0, 0);
    }
    Application::GetInstance()->m_scene->holder->root->addChild(m_fireEffect__f84);
    if (!m_fireEffect__f84)
        return;
    m_fireEffect__f84->setVisible(true);
    m_fireEffect__f84->setPosition(getPosition__f84());
    m_fireEffect__f84->updateAbsolutePosition(true);
    TimelineController* controller =
        reinterpret_cast<SceneNodeAnimator*>(m_fireEffect__f84->getAnimators().first->animator)->getTimelineController();
    if (controller) {
        controller->setLooping(true);
        controller->setTime(controller->m_startTime);
        controller->setSpeed(1.0f);
    }
}

void Character::knockOut()
{
    m_meleeTarget = 0;
    m_meleeCombo = -1;
    m_meleeActive = false;
    m_knocked = true;
    if (Player::s_player->Character::target == this)
        Player::s_player->delockTarget();
    m_damageTaken += 20;
    if (m_hitCount)
        return;
    AnimationManager::getInstance()->switchAnimation(m_animationSet, 103, m_animationSet, 106);
    if (AnimationManager::getInstance()->getAnimation(m_animationSet, 103) > 0) {
        playAnimation__f85(103, 1.0f, false, 1, 125, onMeleeFlinchAnimationEnd);
        fallDown();
    }
}

void Character::meleeFlinch()
{
    if (m_knocked)
        return;
    if (!isCurrentMainAnimation(103) || isMainAnimationEnded()
        || m_flinchVariant != m_lastFlinchVariant) {
        m_lastFlinchVariant = m_flinchVariant;
        AnimationManager::getInstance()->switchAnimation(m_animationSet, 103, m_animationSet,
            m_flinchVariant + 104);
        if (AnimationManager::getInstance()->getAnimation(m_animationSet, 103) > 0) {
            playAnimation__f86(103, 1.0f, false, 1, 125, onMeleeFlinchAnimationEnd);
            if (m_flinchVariant == 2)
                fallDown();
        }
    }
}

void Character::showBloodSplash(const glitch::core::vector3d<float>& position, const glitch::core::vector3d<float>& direction)
{
    if (!b_isBloodOn)
        return;
    if (!m_bloodSplash) {
        m_bloodSplash = SceneNodeManager::getInstance()->grab(s_bloodsplash, 0, 0, 0);
        Application::GetInstance()->m_scene__f87->root->node->addChild(m_bloodSplash);
    }
    m_bloodSplash->setVisible(true);
    m_bloodSplash->setPosition(position);
    m_bloodSplash->setActive(true);
    startParticlesFX(m_bloodSplash, false, true);
}

void Character::OnDespawn()
{
    LevelObject::OnDespawn();
    m_physics->ResetPhysicInfo();
    if (getVehicle__f88() && getVehicle__f88()->getDriver() == this)
        getVehicle__f88()->setDriver(0);
    setVehicle(0);
    LevelObject::m_flags &= ~2;
    m_node->setVisible(false);
    m_shadow->setVisible(false);
    resetState();
    if (s_nodePoolID[m_type] != 255)
        release();
}

void Character::SetPosition(const glitch::core::vector3d<float>& position)
{
    LevelObject::SetPosition(position);
    if (m_body) {
        m_positionChanged = true;
        m_positionCounter = 1;
        glitch::core::vector3d<float> current = getPosition__f89();
        m_body->SetXForm(b2Vec2(current.X / 100.0f, current.Y / 100.0f), m_body->GetAngle());
        for (b2Shape* shape = m_body->m_shapeList; shape; shape = shape->m_next)
            PhysicAttributes::s_world->Refilter(shape);
    }
    m_stateFlags &= ~16;
}

void Character::setWeapon(int id)
{
    m_weaponId = id;
    if (m_weapon && m_weapon->getWeaponType() != 1) {
        GameObjectManager::s_gom->destroy(m_weapon);
        m_weapon = 0;
    }
    if (!m_weapon) {
        m_weapon = WeaponManager::createWeapon(id);
        if (!GameObjectManager::isCritter(this) && m_weapon->getWeaponType() == 1)
            AnimationManager::getInstance()->getCombatAnimList(*this, *m_weapon);
    }
    m_weapon->reload(getWeaponInfos__f90());
}

bool Character::orientTowards(glitch::core::vector3d<float>& direction)
{
    glitch::core::vector3d<float> forward = getForward();
    float dot = forward.dotProduct(direction.normalize());
    glitch::scene::ISceneNode* node = sceneNode;
    float angle = dot * 700.0f * 0.1;
    node->setRotation(node->getRotation() * rotationAroundZ(-angle * glitch::core::DEGTORAD));
    return dot < 0.01f && dot > -0.01f;
}

// Turn toward the walking direction relative to the camera, limited to 0.1 while a target is locked.
glitch::core::quaternion Character::calculateRotation(float angle, float)
{
    vector3df direction = GetPosition() - CameraManager::getInstance()->getPosition();
    direction = direction.normalize();
    vector3df side = getForwardFromRight(direction);
    side = side.normalize();
    const vector3df front = rotationAroundZ(angle) * GetFront();
    float turn = -side.dotProduct(front) * (m_rotateDirection ? -1.0f : 1.0f);
    if (isLocked())
        turn = turn > 0.1f ? 0.1f : turn < -0.1f ? -0.1f : turn;
    return sceneNode->getRotation() * rotationAroundZ(turn);
}

// Turns both scene nodes around the Z axis.
void Character::rotate(float angle, float)
{
    {
        glitch::core::CMatrix4<float> transform(sceneNode->getAbsoluteTransformation());
        glitch::core::quaternion rotation(transform);
        rotation *= rotationAroundZ(angle * glitch::core::DEGTORAD);
        sceneNode->setRotation(rotation);
    }
    {
        glitch::core::CMatrix4<float> transform(attachNode->getRelativeTransformation());
        glitch::core::quaternion rotation(transform);
        rotation *= rotationAroundZ(angle * glitch::core::DEGTORAD);
        attachNode->setRotation(rotation);
    }
}

inline b2Vec2 b2Mul(const b2XForm& T, const b2Vec2& v)
{
    return T.position + b2Mul(T.R, v);
}

// Tests the segment against a cover shape. keepEnd keeps the end of the segment, which is otherwise moved to
// the centre of the shape. extend moves the start to the far side. Circles give -2 for a hit and -1 for a miss.
int Character::getCoverPoint(b2Shape* shape, float& fraction, b2Vec2& normal, b2Segment& segment, bool keepEnd,
    bool extend)
{
    int result = -1;
    if (shape) {
        switch (shape->m_type) {
        case 0:
            if (!keepEnd)
                segment.p2 = b2Mul(shape->m_body->m_xf, static_cast<b2CircleShape*>(shape)->m_localPosition);
            if (extend) {
                b2Vec2 direction = segment.p2 - segment.p1;
                direction.x *= 2.0f;
                direction.y *= 2.0f;
                segment.p1 = direction + segment.p1;
            }
            if (shape->TestSegment(shape->m_body->m_xf, &fraction, &normal, segment, 1.0f))
                result = -2;
            break;
        case 1:
            if (!keepEnd)
                segment.p2 = shape->m_body->m_xf.position;
            if (extend) {
                b2Vec2 direction = segment.p2 - segment.p1;
                direction.x *= 2.0f;
                direction.y *= 2.0f;
                segment.p1 = direction + segment.p1;
            }
            result = GS3DStuff::TestSegment(*static_cast<b2PolygonShape*>(shape), shape->m_body->m_xf, &fraction,
                &normal, segment, 1.0f);
            break;
        }
    }
    return result;
}

// The cover normal of Character read as the two-dimensional vector that Box2D uses. Retail loads its Y
// twice in canMoveInCover, so the two reads went through different types there.
struct CharacterCoverView {
    unsigned char _g0[0x3f4];
    b2Vec2 normal;  // +0x3f4
};

// Looks for cover one step further to the given side of the body.
bool Character::canMoveInCover(bool left) const
{
    const b2Vec2& position = body->GetPosition();
    b2Segment segment;
    segment.p1 = position;
    const CharacterCoverView* const cover = reinterpret_cast<const CharacterCoverView*>(this);
    const b2Vec2 normal(cover->normal.x, cover->normal.y);
    const b2Vec2 behind = position - normal;
    const b2Vec2 side(-coverNormal.Y, coverNormal.X);
    const b2Vec2 offset = 1.001f * side;
    if (left) {
        segment.p1 = segment.p1 - side;
        segment.p2 = behind - offset;
    } else {
        segment.p1 = segment.p1 + side;
        segment.p2 = behind + offset;
    }
    float fraction;
    b2Vec2 point;
    const int result = getCoverPoint(m_coverShape, fraction, point, segment, m_crouched, false);
    if (gDebugNPCCover) {
        glitch::video::SColor color(255, 255, 255, 255);
        GS3DStuff::drawShape(m_coverShape, color);
        if (result != -1) {
            color.g = 0;
            color.r = 0;
        }
        GS3DStuff::drawSegment(segment, 400.0f, color);
    }
    return result != -1;
}

// Inlined into pollForCover. The tests are retail's; the helper's name is inferred.
inline bool Character::canUseAsCover(const Box2DUserInfo* info, LevelObject* owner) const
{
    Application::GetInstance();
    boost::intrusive_ptr<BatchMesh> mesh(GS3DStuff::s_batchMesh);
    const SSegmentExt* segment = mesh->getSegment(info->segmentIndex);
    if (segment && (segment->getType() == 5 || segment->getType() == 4))
        return true;
    if (!owner)
        return false;
    if (isCurrentPlayer()) {
        if (GameObjectManager::isVehicle(owner) && (owner->isDead() || owner->getSpeed() > 1.0f))
            return false;
        return (owner->flags & 0x2000) != 0;
    }
    if (GameObjectManager::isVehicle(owner))
        return false;
    return (owner->flags & 0x2000) != 0;
}

// Inferred: a separate function gives retail's evaluation order in the debug line of pollForCover.
static inline glitch::core::vector3d<float> toVector3d(const b2Vec2& v)
{
    return glitch::core::vector3d<float>(v.x, v.y, 0.0f);
}

// Inferred only from the branch estimates that retail's block order needs; retail holds no
// trace of these names. GCC inlines the empty function after it has estimated the branches,
// so a call leaves no code but changes the estimate of the branches around it. pollForCover
// uses it four times.
template <typename T>
struct CharacterTrace {
    static void event() {}
};
extern template struct CharacterTrace<int>;

static inline void trace(void (*event)())
{
    event();
}

// Inlined into pollForCover. The statements are retail's; the helper's name is inferred.
inline void Character::resetCover()
{
    if (coverEntered && cover)
        cover->slot->marker->active = false;
    coverEntered = false;
    coverMoving = true;
    coverMovingLeft = false;
    coverMovingRight = false;
    coverAnimation = 4;
    coverDirection = -1;
    coverAngle = 0.0f;
    cover = 0;
}

// The statements are retail's. The split into these two functions, their names and the struct Edge are
// inferred from the block frequencies and registers. GCC inlines a member of an extern template after the
// branch estimates, so the tests that lead to the end of the function count as early returns.
template <typename T>
struct CharacterCover {
    struct Edge {
        int index;
    };

    static void setEdge(Character* self, b2Shape* shape, const b2Vec2& first, const b2Vec2& second)
    {
        b2Vec2 side;
        side = second - first;
        const b2Vec2 half(0.5f * side.x, 0.5f * side.y);
        const b2Vec2 outward(-half.y, half.x);
        const b2Vec2 middle(half.x + first.x, half.y + first.y);
        self->coverEdge = outward + middle;
        const b2XForm& transform = shape->m_body->m_xf;
        const b2Vec2 edge = self->coverEdge;
        self->coverEdge = b2Vec2(edge.x * transform.R.col1.x + edge.y * transform.R.col2.x,
                        edge.x * transform.R.col1.y + edge.y * transform.R.col2.y)
            + transform.position;
    }

    static void applyCover(Character* self, b2Shape* bestShape, float pointX, float pointY, float pointZ,
        float normalX, float normalY, Edge edge)
    {
        self->coverDestination = glitch::core::vector3d<float>(pointX, pointY, pointZ)
            + glitch::core::vector3d<float>(normalX, normalY, 0.0f) * 30.0f;
        if (bestShape->m_type == 0) {
            if (self->coverEntered && self->coverDirection != -2) {
                self->unknown1036.X = normalX;
                self->unknown1036.Y = normalY;
                self->coverAngle = 0.7f;
                self->coverMovingLeft = true;
                self->coverMovingRight = false;
            }
            if (self->coverEntered && self->coverAnimation > 1
                && self->coverAngle >= self->unknown1036.X * self->coverNormal.X + self->unknown1036.Y * self->coverNormal.Y
                        + self->unknown1036.Z * self->coverNormal.Z) {
                self->coverAnimation = 0;
                self->unknown1036.X = normalX;
                self->unknown1036.Y = normalY;
                self->coverAngle = 0.0f;
                self->coverMovingRight = !self->coverMovingRight;
            }
        } else if (bestShape->m_type == 1) {
            if (self->coverDirection != edge.index) {
                const b2PolygonShape* polygon = static_cast<const b2PolygonShape*>(bestShape);
                const b2Vec2 first = polygon->m_vertices[edge.index];
                const b2Vec2 second = polygon->m_vertices[(edge.index + 1) % polygon->m_vertexCount];
                setEdge(self, bestShape, first, second);
                if (self->coverEntered && (self->coverDirection != -2 || self->coverMovingRight)) {
                    self->coverMovingLeft = false;
                    self->coverMovingRight = false;
                    self->coverAnimation = 0;
                }
                trace(CharacterTrace<int>::event); // Inferred.
            }
        }
        self->coverRequested = true;
        self->coverDirection = edge.index;
    }
};
extern template struct CharacterCover<int>;

void Character::pollForCover()
{
    using glitch::video::SColor;

    if (!isCurrentPlayer() && isCovered()) {
        if (unknown1152 && !canMoveInCover(unknown1152 == 1))
            unknown1152 = 0;
        if (gDebugNPCCover) {
            SColor color(255, 255, 255, 255);
            GS3DStuff::drawShape(coverShape, color);
            const b2Vec2 position = body->m_xf.position;
            const b2Vec2 normal(coverNormal.X, coverNormal.Y);
            const b2Vec2 behind = position - normal;
            const b2Vec2 side(-normal.y, normal.x);
            b2Segment segment;
            segment.p1 = position - side;
            segment.p2 = behind - side;
            GS3DStuff::drawSegment(segment, 400.0f, color);
            segment.p1 = segment.p1 + side;
            segment.p2 = segment.p2 + side;
            GS3DStuff::drawSegment(segment, 400.0f, color);
        }
    } else if (body) {
        const b2Vec2 position = body->m_xf.position;
        b2AABB aabb;
        aabb.lowerBound.Set(position.x - 3.5f, position.y - 3.5f);
        aabb.upperBound.Set(position.x + 3.5f, position.y + 3.5f);
        if ((gDebugPlayerCover && isCurrentPlayer()) || (gDebugNPCCover && !isCurrentPlayer()))
            GS3DStuff::drawAABB(aabb, SColor(255, 147, 20, 255));

        b2Shape* shapes[100];
        const int count = body->m_world->Query(aabb, shapes, 100);
        b2Vec2 bestEdge;
        b2Vec2 bestNormal;
        float bestDistance = -1.0f;
        b2Shape* bestShape = 0;
        glitch::core::vector3d<float> bestPoint(0.0f, 0.0f, 0.0f);
        int state = 0;
        int bestIndex;
        if (count > 1) {
            for (int i = 0; i < count; ++i) {
                b2Shape* shape = shapes[i];
                if (body != shape->m_body) {
                    if (shape->m_isSensor) {
                        trace(CharacterTrace<int>::event); // Inferred.
                        continue;
                    }
                    Box2DUserInfo* info = static_cast<Box2DUserInfo*>(shape->m_body->GetUserData());
                    if (!info)
                        continue;
                    if (isCovered() || !info->active) {
                        LevelObject* owner = info->m_owner;
                        const float height = owner ? owner->GetPosition().Z : info->bottom;
                        {
                            bool usable = false;
                            bool near;
                            if (GetPosition().Z > height + 50.0f)
                                near = false;
                            else if (GetPosition().Z < height - 50.0f)
                                near = false;
                            else
                                near = true;
                            if (near)
                                usable = canUseAsCover(info, owner);
                            if (usable) {
                                b2Segment segment;
                                const bool targeted = !isCurrentPlayer() && target && !isCovered();
                                if (targeted)
                                    segment.p1 = target->getBody()->m_xf.position;
                                else
                                    segment.p1 = body->m_xf.position;
                                bool entered = false;
                                if (coverEntered) {
                                    segment.p2 = coverEdge;
                                    entered = coverEntered;
                                }
                                float fraction;
                                b2Vec2 normal;
                                const int index = getCoverPoint(shape, fraction, normal, segment, entered, targeted);
                                if (index != -1) {
                                    const b2Vec2 hit = b2Vec2((1.0f - fraction) * segment.p1.x, (1.0f - fraction) * segment.p1.y)
                                        + b2Vec2(fraction * segment.p2.x, fraction * segment.p2.y);
                                    const glitch::core::vector3d<float> point = glitch::core::vector3d<float>(hit.x, hit.y, 0.0f) * 100.0f;
                                    if (!isCovered()) {
                                        b2Shape* blocker;
                                        if (!TestRay(point + glitch::core::vector3d<float>(normal.x, normal.y, 0.0f) * 30.0f
                                                    + glitch::core::vector3d<float>(0.0f, 0.0f, GetPosition().Z + 50.0f),
                                                glitch::core::vector3d<float>(0.0f, 0.0f, 0.0f), false, false, false, 0, 0, &blocker, 0)) {
                                            if (!blocker)
                                                continue;
                                            Box2DUserInfo* blockerInfo = static_cast<Box2DUserInfo*>(blocker->m_body->GetUserData());
                                            if (blockerInfo && blockerInfo->m_owner) {
                                                if (!GameObjectManager::isCharacter(blockerInfo->m_owner))
                                                    continue;
                                            }
                                        }
                                    }

                                    const float distance = (point - GetPosition()).getLengthSQ();
                                    if (bestDistance < 0.0f || bestDistance > distance) {
                                        bestShape = shape;
                                        bestDistance = distance;
                                        bestEdge = segment.p2;
                                        bestNormal = normal;
                                        bestPoint = point;
                                        bestIndex = index;
                                    }
                                    if ((gDebugPlayerCover && isCurrentPlayer()) || (gDebugNPCCover && !isCurrentPlayer())) {
                                        GS3DStuff::drawShape(shape, SColor(255, 255, 255, 255));
                                        GS3DStuff::drawSegment(segment, 400.0f, SColor(255, 255, 255, 255));
                                        GS3DStuff::drawPoint(point, 400.0f, 5.0f, SColor(255, 255, 255, 255));
                                        const glitch::core::vector3d<float> end = point + toVector3d(normal) * 100.0f;
                                        GS3DStuff::drawLine(point, end, 400.0f, SColor(255, 255, 255, 255));
                                    }
                                }
                            }
                        }
                    } else {
                        trace(CharacterTrace<int>::event); // Inferred.
                    }
                }
            }
            if (bestShape) {
                coverShape = bestShape;
                coverEdge = bestEdge;
                const float normalX = bestNormal.x;
                const float normalY = bestNormal.y;
                coverNormal.set(normalX, normalY, 0.0f);
                const float pointX = bestPoint.X;
                CharacterCover<int>::Edge edge;
                edge.index = bestIndex;
                CharacterCover<int>::applyCover(this, bestShape, pointX, bestPoint.Y, bestPoint.Z, normalX, normalY, edge);
                state = 2;
            } else {
                trace(CharacterTrace<int>::event); // Inferred.
            }
        }
        if (state == 0)
            resetCover();
        if (isCurrentPlayer()) {
            switch (state) {
            case 0:
                leaveCover();
                break;
            case 2:
                takeCover();
                break;
            }
        }
    }
}

void Character::aiSetDestination(LevelObject* object)
{
    aiDestination = object;
    if (object
        && ((!GameObjectManager::isVehicle(object) && !GameObjectManager::isCharacter(object)) || object->sceneNode)) {
        destinationPending = true;
        if (GameObjectManager::isCharacter(aiDestination)) {
            const Character* character = static_cast<Character*>(aiDestination);
            if (character->isDriving()) {
                if (!unknown1648) {
                    Vehicle* vehicle = static_cast<Character*>(aiDestination)->getVehicle();
                    if (GameObjectManager::isMoto(vehicle) || GameObjectManager::isBoat(vehicle))
                        unknown1648 = vehicle->getClosestEntryPoint(*this);
                    else
                        unknown1648 = 1;
                }
                aiDestination = static_cast<Character*>(aiDestination)->getVehicle();
                destinationLimitSquared = 900;
            } else {
                destinationLimitSquared = 7225;
            }
        } else if (GameObjectManager::isVehicle(aiDestination)) {
            destinationLimitSquared = 900;
        } else if (!static_cast<const Character*>(this)->isDriving()) {
            destinationLimitSquared = 225;
        } else {
            destinationLimitSquared = 62500;
        }
    } else {
        destinationPending = false;
    }
    destinationReached = false;
}

void Character::drawWeapon()
{
    if ((isCurrentAnimation(121, isCovered()) && !isAnimationEnded(isCovered()))
        || (isCurrentMainAnimation(103) && !isMainAnimationEnded()))
        return;
    if (isCovered()) {
        if (isBehindCover()) {
            int animation = 85;
            if (!coverCrouched)
                animation = 87;
            if (!coverTransition || !getWeapon()->isGrenade()) {
                setAnimation2(animation, 1.0f, false, 6, 125, 0);
                setNextAnimation2(1, 1.0f, true, 1, 125);
            }
        }
    } else if (!isInAVehicle()) {
        if (!hasFlag(0x10000))
            setAnimation2(1, 1.0f, false, 6, 125, 0);
    } else if (WeaponManager::s_weaponManager->isWeaponUsableFromVehicle(*this, getWeapon())) {
        if (GameObjectManager::isBoat(vehicle) || GameObjectManager::isMoto(vehicle))
            setAnimation2(2, 1.0f, false, 6, 125, 0);
    }
}

void Character::parkVehicle(const glitch::core::vector3d<float>& position, bool any)
{
    Vehicle* car = Player::s_player->lastUsedVehicle;
    if (car->isRented() || car->isActive()) {
        SpawnPoint* spawn = SpawnZone::GetClosestSpawnPoint(position, 17, car, any,
            GameObjectManager::isBoat(car), GameObjectManager::isHelicopter(car));
        if (spawn) {
            glitch::core::vector3d<float> destination = spawn->position;
            destination.Z = car->physics->GetHeight(destination, boundingHeight(), 0, false);
            car->SetRotation(spawn->rotation);
            car->SetPosition(destination);
        }
    }
}

LevelObject* Character::detectIntruder()
{
    LevelObject* intruder = 0;
    const float distanceSQ = (Player::s_player->GetPosition() - GetPosition()).getLengthSQ();
    if (m_nearDetectionRadius * m_nearDetectionRadius >= distanceSQ) {
        if (static_cast<const Player*>(Player::s_player)->isDriving())
            intruder = Player::s_player->playerVehicle();
        else
            intruder = Player::s_player;
    } else if (m_farDetectionRadius * m_farDetectionRadius >= distanceSQ) {
        const vector3df direction = (Player::s_player->GetPosition() - GetPosition()).normalize();
        const vector3df front = GetFront();
        if (cosf(m_detectionAngle * 0.017453292f) <= direction.dotProduct(front)) {
            if (static_cast<const Player*>(Player::s_player)->isDriving())
                intruder = Player::s_player->playerVehicle();
            else
                intruder = Player::s_player;
        }
    }
    if (!intruder)
        return 0;
    vector3df from = m_eyeNode->getAbsolutePosition();
    vector3df to = intruder->GetPosition();
    to.Z += 50.0f;
    b2Shape* shape = 0;
    TestRay(from, to - from, false, false, false, 0, 0, &shape, 0);
    if (shape && shape->m_body->m_userData
        && static_cast<Box2DUserInfo*>(shape->m_body->m_userData)->m_owner == intruder)
        return Player::s_player;
    return 0;
}

Character* Character::getAttackableTarget()
{
    std::vector<Character*, GameAllocator<Character*> > candidates;
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        if (object != this && GameObjectManager::isCharacter(object)) {
            Character* character = static_cast<Character*>(object);
            if (static_cast<Character*>(object)->isTargetable()
                && !FactionsManager::getInstance()->isFriendly(faction, character->faction) && canDetect(character))
                candidates.push_back(character);
        }
    }
    if (!isPlayer() && canDetect(Player::s_player))
        candidates.push_back(Player::s_player);

    int i;
    float bestScore = 0.0f;
    Character* best = 0;
    for (i = 0; i < candidates.size(); ++i) {
        float proximity = getWeapon()->getRangeSQ();
        const vector3df offset = GetPosition() - candidates[i]->GetPosition();
        const float facing
            = GetFront().dotProduct((candidates[i]->GetPosition() - GetPosition()).normalize()) + 1.0f;
        const float threat = getThreatFactor(candidates[i]);
        proximity /= offset.getLengthSQ();
        const float score = threat * ((proximity * 100.0f * 0.01f) * (facing * 100.0f * 0.01f));
        if (!best || score > bestScore) {
            best = candidates[i];
            bestScore = score;
        }
    }
    return best;
}

void Character::updatePhysic(int elapsed)
{
    const vector3df position = GetPosition();
    if (!hasFlag(0x10000) && !isInAVehicle()) {
        waterLevel = physics->GetHeight(position, boundingHeight(), 0, false);
        glitch::core::CMatrix4<float> transform(sceneNode->getAbsoluteTransformation());
        if (unknown1172 && !(isCurrentMainAnimation(147) && hasFlag(0x20)) && !hurdling
            && !m_climbing && !unknown1114 && !m_positionChanged) {
            if (field665) {
                transform[14] = physics->groundHeight - 140.0f;
                unknown1117 = false;
            } else {
                const float seconds = elapsed / 1000.0f;
                unknown1168 += seconds * -1961.33f;
                const float step = seconds * unknown1168;
                const float floor = isInDeepWater() ? physics->groundHeight - 140.0f : waterLevel;
                const float next = transform[14] + step;
                if (floor < next - 50.0f || (floor < next && (state__f62 == FALL_JUMP || state__f62 == FALL_FREE))) {
                    if (state__f62 == FALL_NONE) {
                        if (isCurrentPlayer()
                            && (isCurrentMainAnimation(93) || isCurrentMainAnimation(92)
                                || isCurrentMainAnimation(123) || isCurrentMainAnimation(164)
                                || isCurrentMainAnimation(131))) {
                            state__f62 = FALL_JUMP;
                        } else {
                            state__f62 = FALL_FREE;
                            unknown1117 = true;
                        }
                    }
                    if (isCurrentMainAnimation(3) || isCurrentMainAnimation(5))
                        state__f62 = FALL_FREE;
                    if (state__f62 == FALL_FREE) {
                        transform[14] += step;
                        unknown1160 -= step;
                    }
                } else {
                    transform[14] = floor;
                    unknown1168 = 0.0f;
                    if (unknown1160 > 0.0f || state__f62 == FALL_FREE || state__f62 == FALL_JUMP) {
                        state__f62 = unknown1160 >= 3000.0f ? FALL_LAND_DEADLY : unknown1160 >= 300.0f ? FALL_LAND_HARD : FALL_LAND_SOFT;
                        if (state__f62 == FALL_LAND_HARD && waterLevel > physics->groundHeight - 140.0f)
                            applyDamage((int)((unknown1160 - 300.0f) * 300.0f / 2700.0f), 2, 0);
                    }
                    if (isInDeepWater())
                        triggerBigWaterSplash();
                    unknown1160 = 0.0f;
                    unknown1778 = false;
                    unknown1117 = false;
                }
            }
            field665 = isInDeepWater() && state__f62 == FALL_NONE;
        } else {
            field665 = false;
        }
        if (m_positionChanged)
            m_positionChanged = false;
        sceneNode->setAbsoluteTransformation(transform);
        sceneNode->updateAbsolutePosition(false);
    } else {
        field665 = false;
    }

    if (m_positionCounter == 1) {
        m_positionCounter = 2;
    } else if (m_positionCounter == 2) {
        if (body) {
            for (b2Shape* shape = body->m_shapeList; shape; shape = shape->m_next)
                PhysicAttributes::s_world->Refilter(shape);
        }
        m_positionCounter = 0;
    }
    if (unknown1114) {
        m_climbing = false;
        unknown1114 = false;
    }
}

void Character::collisionWithVehicle(Vehicle* other, vector3df velocity)
{
    if (!hasFlag(0x20) && !m_lastVehicle) {
        if (hasFlag(0x10000))
            return;
        if (other->getSpeed() > 18.0f) {
            const float speed = velocity.getLength() / 1000.0f * 3600.0f;
            if (speed > 18.0f) {
                int damage = 0;
                int variant = 0;
                if (speed < 50.0f) {
                    damage = (int)((isPlayer() ? getMaxHealth() / 3.0f : getMaxHealth()) * 0.29999998f);
                    variant = 0;
                } else if (speed >= 50.0f) {
                    if (isPlayer())
                        damage = (int)(getMaxHealth() / 3.0f);
                    else
                        damage = (int)(float)getMaxHealth();
                    variant = 1;
                }

                float best = 0.0f;
                float dot = GetFront().dotProduct(-velocity);
                if (best < dot) {
                    unknown1380 = variant + 3;
                    best = dot;
                }
                dot = GetRight().dotProduct(-velocity);
                if (best < dot) {
                    unknown1380 = variant + 7;
                    best = dot;
                }
                dot = GetFront().dotProduct(velocity);
                if (best < dot) {
                    unknown1380 = variant + 1;
                    best = dot;
                }
                dot = GetRight().dotProduct(velocity);
                if (best < dot)
                    unknown1380 = variant + 5;

                if (other->m_driver)
                    other->m_driver->shout(4);
                applyDamage(damage, 8, other->m_driver);
                m_lastVehicle = other;
                lastCombatTime = 0;
                aiming = false;
                if (!isCurrentPlayer()) {
                    AchievementManager::s_achievementManager->recordRanOverPed();
                    LevelObject* driver = other->m_driver;
                    if (Player::s_player == driver && getHealth() <= 0)
                        Player::s_player->onObjectKilled(this);
                } else {
                    if (!isInDeepWater()) {
                        Player::s_player->stopShooting();
                        Application::GetInstance()->controls->lock();
                    }
                    playSFX(13);
                }
                if (isInDeepWater())
                    unknown1380 = 0;
            }
        }
    }
}

// Inferred helper: a vehicle with a body is only accepted when it is the last one used.
inline bool Character::isAvailable(Vehicle* car) const
{
    if (car->isDead())
        return false;
    if (!car->unknown592)
        return false;
    if (car->isDead())
        return false;
    if (car->m_body) {
        if (!isLastVehicle(car))
            return false;
    }
    return true;
}

// Inferred helper: a vehicle that is driven or claimed by a police officer.
inline bool Character::isOccupied(const Vehicle* car) const
{
    if (car->m_driver)
        return true;
    if (car->tagger) {
        if (GameObjectManager::isCop(static_cast<const Character*>(car->tagger)))
            return true;
    }
    return false;
}

// Inferred helper: only police officers need a police vehicle.
inline bool Character::mayTakePoliceVehicle(Vehicle* car) const
{
    if (GameObjectManager::isCop(this)) {
        if (GameObjectManager::isCop(static_cast<LevelObject*>(car))) {
            // A police officer may take a police car.
        } else {
            return false;
        }
    }
    return true;
}

// Inferred helper: the downcast behind an isVehicle() test. The conversion keeps the assignment of the
// closest vehicle in a block of its own until GCC leaves SSA form, as retail's registers and block
// order require.
static inline Vehicle* toVehicle(LevelObject* object) { return static_cast<Vehicle*>(object); }

// Returns the closest vehicle that this character could take, if nothing blocks the way to it.
Vehicle* Character::getClosestVehicleFrom(bool ignoreOwn) const
{
    Vehicle* closest = 0;
    float closestDistance;
    const vector3df position = GetPosition();
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        if (GameObjectManager::isVehicle(object)) {
            Vehicle* car = static_cast<Vehicle*>(object);
            if (!isAvailable(car))
                continue;
            if (car->getType() == 6 || car->getType() == 5)
                continue;
            if (isOccupied(car)) {
                if (GameObjectManager::isCop(this))
                    continue;
                if (ignoreOwn)
                    continue;
                const Character* driver = car->m_driver;
                if (Player::s_player == driver)
                    continue;
            }
            if (!mayTakePoliceVehicle(car))
                continue;
            const float distance = (car->GetPosition() - position).getLengthSQ();
            if (!closest || closestDistance > distance) {
                closest = toVehicle(car);
                closestDistance = distance;
            }
        }
    }
    if (closest) {
        vector3df from = GetPosition();
        vector3df to = closest->GetPosition();
        from.Z += 50.0f;
        to.Z += 50.0f;
        b2Shape* shape = 0;
        const_cast<Character*>(this)->TestRay(from, to - from, false, false, false, 0, 0, &shape, 0);
        if (!shape)
            return 0;
        if (static_cast<Box2DUserInfo*>(shape->m_body->m_userData)->m_owner == closest)
            return closest;
        return 0;
    }
    return closest;
}

void Character::reparentToWorld()
{
    glitch::scene::ISceneNode* parent = sceneNode->getParent();
    if (parent)
        parent->updateAbsolutePosition(true);
    sceneNode->setRelativeTransformation(sceneNode->getAbsoluteTransformation());
    Application::GetInstance()->sceneHolder->scene->root->addChild(sceneNode);

    glitch::core::vector3d<float> euler;
    sceneNode->getRotation().toEulerDegree(euler);
    euler *= glitch::core::DEGTORAD;
    sceneNode->setRotation(rotationAroundZ(euler.Z));
    sceneNode->updateAbsolutePosition(true);

    glitch::core::vector3d<float> position = getPosition__f92();
    getBody()->SetXForm(b2Vec2(position.X / 100.0f, position.Y / 100.0f), 0.0f);
}

// ---- fragments matched on this class view after the merge

bool Character::removeMainAnimation(int blend)
{
    return setAnimation(-1, 1.0f, false, 6, blend, 0);
}

bool Character::removeSubAnimation(int blend)
{
    return setAnimation(-2, 1.0f, false, 6, blend, 0);
}

bool Character::setAnimation(int anim, float speed, bool loop, int blendIn, int blendOut,
    AnimationEndCallback callback)
{
    m_currentClip.set(anim, speed, loop, blendIn, blendOut, callback);
    if (anim < 0)
        m_currentClip.clipId = anim;
    if (AnimationManager::isSubAnimation(m_currentClip.clipId))
        m_nextSubAnimation.anim = -1;
    else
        m_nextAnimation.anim = -1;
    return setAnimationClip(m_currentClip, blendOut);
}

// Inferred helper: retail has it inline in setAnimation2(), without a symbol. The name is a guess.
inline bool Character::canInterruptCurrentClip() const
{
    if (AnimationManager::isSubAnimation(m_currentClip.clipId)) {
        if (!isSubAnimationEnded()) {
            if (AnimationManager::isFullAnimation(m_mainClip.clipId))
                return false;
            if (!AnimationManager::canBeInterrupted(m_subClip.requestedAnim))
                return false;
        }
    }
    return AnimationManager::isSubAnimation(m_currentClip.clipId) || isMainAnimationEnded()
        || AnimationManager::canBeInterrupted(m_mainClip.requestedAnim);
}

bool Character::setAnimation2(int anim, float speed, bool loop, int blendIn, int blendOut,
    AnimationEndCallback callback)
{
    if (m_resetBlendOut) {
        m_mainClip.blendOut = 125;
        m_resetBlendOut = false;
    }
    m_currentClip.requestedAnim = anim;
    if (anim < 0)
        return setAnimation(anim, speed, loop, blendIn, blendOut, callback);

    m_currentClip.clipId = AnimationManager::getInstance()->getAnimation(animationSet, anim);
    const AnimationDescriptor__f33* descriptor = AnimationManager::getAnimationDescriptor(m_currentClip.clipId);
    bool canPlay;
    if (!ScriptManager::getInstance()->isInCinematic())
        canPlay = canInterruptCurrentClip();
    else
        canPlay = true;
    if (!canPlay)
        return false;
    return setAnimation(descriptor->anim, speed, descriptor->loop, descriptor->blendIn, blendOut, callback);
}

void Character::teleportTo(const LevelObject* object)
{
    if (isInAVehicle()) {
        if (getVehicle())
            getVehicle()->Stop();
        setAnimation2(83, 1.0f, false, 6, 125, 0);
        CControlManager* controls = Application::GetInstance()->controls;
        controls->exitVehicle(!ScriptManager::getInstance()->isInCinematic());
        getWeapon()->show();
        setVehicle(0);
    }
    sceneNode->setRotation(object->GetRotation());
    SetPosition(object->GetPosition());
    PhysicAttributes* attributes = physics;
    unsigned short room = object->GetMatID();
    unsigned short triangle = object->GetTriID();
    attributes->Init(room, triangle, GetPosition());
}

void Character::clean()
{
    EventManager* events = EventManager::s_eventManager;
    events->detach(22, this);
    events->detach(21, this);

    if (vehicle && isPassenger()) {
        vehicle->removePassenger(this);
        movementFlags &= ~0x2000000u;
    }

    const bool keep4 = LevelObject::m_flags & 4;
    const bool keep256 = LevelObject::m_flags & 0x100;
    LevelObject::m_flags = 0;
    if (keep4)
        LevelObject::m_flags |= 4;
    else
        LevelObject::m_flags &= ~4u;
    if (keep256)
        LevelObject::m_flags |= 0x100;
    else
        LevelObject::m_flags &= ~0x100u;

    turnDirection.X = 0.0f;
    turnDirection.Y = 0.0f;
    turnDirection.Z = 0.0f;
    turning = false;
    cleanPhysic();
    vehicle = 0;
    target = 0;
    removeBloodPuddle();

    stopParticlesFX(bigWaterSplash);
    stopParticlesFX(smallWaterSplash);
    acceleration = 0.0f;
    braking = 0.0f;
    turnAmount = 0.0f;
    pitch = 0.0f;
    aiSetDestination(0);
    aiSetTarget(0);
    clearFollowPath();

    if (taggedVehicle) {
        taggedVehicle->tagger = 0;
        taggedVehicle = 0;
    }
    if (prop)
        detachProp();
    lastVehicle = 0;
    if (fireNode) {
        fireNode->setVisible(false);
        freeFireObjects();
    }

    aiming = false;
    weaponRaised = false;
    intentions = 0;
    m_mainClip.reset();
    m_subClip.reset();

    if (!GameObjectManager::isCritter(this))
        AnimationManager::getInstance()->resetCombatAnimList(*this);
    setAnimation2(83, 1.0f, false, 6, 125, 0);
    setAnimation2(91, 1.0f, false, 6, 125, 0);

    b1149 = false;
    doorIndex = 0;
    unknown1752 = 0;
    seatedInVehicle = false;
    m_thrown = false;
    if (coverEntered && cover)
        cover->slot->marker->active = false;
    coverEntered = false;
    coverMoving = true;
    coverMovingLeft = false;
    coverMovingRight = false;
    coverAnimation = 4;
    coverDirection = -1;
    coverAngle = 0.0f;
    cover = 0;
    coverState = 0;
    unknown1108 = true;
    if (previousWeapon >= 0) {
        setWeapon(previousWeapon);
        previousWeapon = -1;
    }
    coverLocked = false;
}

void Character::enable()
{
    const int wasEnabled = isEnabled();
    LevelObject::enable();
    m_thrown = false;
    unknown1119 = true;
    intentions = 0;
    if (!wasEnabled) {
        init();
        setAnimation2(83, 1.0f, false, 1, 0, 0);
        setAnimation2(91, 1.0f, false, 1, 0, 0);
    }
    physics->ResetPlaneGrounds();
}

bool Character::isUnderVehicle() const
{
    if (!m_lastVehicle)
        return false;

    vector3df corners[4];
    static_cast<Vehicle*>(m_lastVehicle)->getCollisionRect(corners, 50.0f);
    const vector3df position = GetPosition();
    const vector3df from0 = position - corners[0];
    const vector3df from1 = position - corners[1];
    const vector3df from2 = position - corners[2];
    const vector3df from3 = position - corners[3];
    const vector3df edge0 = corners[1] - corners[0];
    const vector3df edge1 = corners[2] - corners[1];
    const vector3df edge2 = corners[3] - corners[2];
    const vector3df edge3 = corners[0] - corners[3];

    if (from0.Y * edge0.X - from0.X * edge0.Y < 0.0f)
        return false;
    if (from1.Y * edge1.X - from1.X * edge1.Y < 0.0f)
        return false;
    if (from2.Y * edge2.X - from2.X * edge2.Y < 0.0f)
        return false;
    return !(from3.Y * edge3.X - from3.X * edge3.Y < 0.0f);
}

void Character::copStop()
{
    Vehicle* car = getVehicle();
    car->brake(1.0f);
    vector3df direction = target->GetPosition() - vehicle->GetPosition();
    if (car->getSpeed() <= 0.0f || direction.dotProduct(vehicle->GetFront()) <= 0.0f) {
        unknown1195 = true;
        maneuver = 0;
    } else {
        car->steer(1, 1.0f);
    }
}

bool Character::canBurst() const
{
    unsigned int now = currentTime();
    if (burstStartTime == 0 || burstStartTime + burstDelay > now)
        return true;
    int multiplier = 1;
    if (isInAVehicle())
        multiplier = 5;
    return now > burstStartTime + burstDelay + multiplier * burstDuration;
}

bool Character::isTargetInRange(float range, float degrees)
{
    bool within = false;
    if (target) {
        vector3df direction = target->GetPosition() - GetPosition();
        if (direction.getLength() <= range) {
            direction.normalize();
            vector3df front = GetFront();
            front.Z = direction.Z;
            const float dot = direction.dotProduct(front);
            const float angle = acosf(glitch::core::clamp(dot, -1.0f, 1.0f)) * (180.0f / 3.14159265358979323846f);
            if (angle < degrees)
                within = -degrees < angle;
        }
    }
    if (within)
        return true;
    return false;
}

class IEvent {
public:
    virtual ~IEvent();
    virtual int getType() const;
};
class ObjectEvent : public IEvent {
public:
    int unknown4;
    LevelObject* object;
};

inline bool Character::isIncapacitated()
{
    return hasFlag(0x4000) && !hasFlag(0x2000) && !isInSnipingHUD();
}

// Inferred from the block order: retail's compiler did not know the lower bound 0 when it
// estimated the branches, so the bounds are passed by reference.
template<class T> inline T limitValue(const T& value, const T& low, const T& high)
{
    if (value < low)
        return low;
    if (value >= high)
        return high;
    return value;
}

inline void Character::aimAlong(float angle, const Vector3& direction, const Vector3& front)
{
    aim(angle * (180.0f / glitch::core::PI), -direction.X * front.Y + direction.Y * front.X);
}

// 0x3199d4, 3656 bytes
void Character::Update(int elapsed)
{
    if (hidden)
        show(true);
    if (health <= 0 && aiController->getBehavior() != BehaviorManager::DIE && !unknown1380)
        aiController->setBehavior(BehaviorManager::DIE);

    fireUpdate();
    if (isIncapacitated()) {
        if (fireNode) {
            fireNode->setVisible(false);
            freeFireObjects();
        }
    }
    if (isIncapacitated() && !unknown28 && !isCurrentPlayer()) {
        unknown1188 += elapsed;
        const int alpha = limitValue((int)((float)unknown1188 / 3000.0f * -255.0f + 255.0f), 0, 255);
        if (alpha == 0) {
            flags |= 0x1000;
            return;
        }
    }

    if (getWeapon() && getWeapon()->getWeaponType() == 10) {
        if (getWeapon()->getClip() == 1)
            shoot(false);
        if (shootingStopped || getWeapon()->getClip() == 0)
            getWeapon()->animator->setCurrentFrame(getWeapon()->animator->endFrame);
        if (shootingStopped && !unknown1093)
            getWeapon()->flashNode->setVisible(false);
        if (ScriptManager::getInstance()->isInCinematic()) {
            getWeapon()->animator->setCurrentFrame(getWeapon()->animator->endFrame);
            getWeapon()->flashNode->setVisible(false);
            shootingStopped = true;
            unknown1093 = false;
        }
    }

    if (getWeapon() && getWeapon()->isGrenade()) {
        if (isCurrentMainAnimation(127)) {
            const Vector3 offset = getWeapon()->asLevelObject()->GetPosition() - GetPosition();
            if (unknown1472.Z > offset.Z && unknown1708) {
                coverLocked = true;
                unknown1708 = false;
            }
        }
        if (isCurrentSubAnimation(127)) {
            coverLocked = true;
            unknown1708 = false;
        }
        unknown1472 = getWeapon()->asLevelObject()->GetPosition() - GetPosition();
    }

    if (isInAVehicle() && (GameObjectManager::isBoat(vehicle) || GameObjectManager::isMoto(vehicle))) {
        const int animation = AnimationManager::getInstance()->getAnimation(animationSetRef(), 2);
        if (getWeapon() && WeaponManager::s_weaponManager->isWeaponUsableFromVehicle(*this, getWeapon())
            && animation == vehicleAimAnimation) {
            if (target) {
                const float angle = acosf((target->GetPosition() - GetPosition()).normalize().dotProduct(GetFront()));
                aimAlong(angle, (target->GetPosition() - GetPosition()).normalize(), GetFront());
            } else {
                treeSelector->setBlend2_5Weights(
                    AnimationManager::getInstance()->getAnimationDescriptor(animation)->blender, 0.0f, 0.0f);
            }
        }
        if (GameObjectManager::isBoat(vehicle)) {
            const float left = vehicle->getWheel(0)->waterDepth;
            const float right = vehicle->getWheel(1)->waterDepth;
            if (left > -250.0f || right > -250.0f)
                movementFlags |= 0x80;
            else
                movementFlags &= ~0x80;
        }
    }

    filterSpeed(elapsed);
    if ((GameObjectManager::isCop(this) || m_farDetectionRadius > 0.0f) && !isDead()) {
        Vector3 hit;
        unknown1185 = canSeeLevelObject(Player::s_player, hit);
        if (GameObjectManager::isCop(this)) {
            if (unknown1185)
                WantedLevelManager::getInstance()->playerSeen = true;
            if (WantedLevelManager::getInstance()->level <= 0) {
                b1105 = false;
                intentions &= ~0x40;
            }
        }
    }

    // The second test of coverLocked is inferred. It leaves no code, but lowers the block weights as in retail.
    if (coverLocked) {
        if (coverLocked && isReadyToShoot()) {
            if (isCurrentPlayer() && (getWeapon()->getWeaponType() == 14 || getWeapon()->getWeaponType() == 15))
                Application::GetInstance()->controls->enterSniping(true);
            else
                shoot(false);
            coverLocked = false;
        }
    }

    Application::GetInstance();
    LevelObject::Update(elapsed);
    if (unknown1096 != 2.0f)
        pitch = unknown1096;

    if (gEnableAi) {
        if (isCurrentPlayer() || isVisible() || isInAVehicle()) {
            if (!isCurrentPlayer() && cover) {
                const Vector3 offset = GetPosition() - Player::s_player->GetPosition();
                const float limit = (float)gPhonePerf.streamingRadius + (float)gPhonePerf.streamingRadius * 0.5f;
                if (limit * limit < offset.getLengthSQ()) {
                    leaveCover();
                    intentions &= ~0x80;
                    coverEntered = false;
                    coverMoving = true;
                    coverMovingLeft = false;
                    coverMovingRight = false;
                    coverAnimation = 4;
                    coverDirection = -1;
                    coverAngle = 0.0f;
                    cover = 0;
                    b1149 = false;
                }
            }
            aiController->update(elapsed);
        }
    }

    movementFlags &= ~0x40;
    if (isMainAnimationEnded() && m_nextAnimation.anim >= 0) {
        setAnimation2(m_nextAnimation.unknown18, m_nextAnimation.speed, m_nextAnimation.loop,
            m_nextAnimation.blendIn, m_nextAnimation.blendOut, 0);
        m_nextAnimation.unknown18 = -1;
    }
    if (isSubAnimationEnded() && m_nextSubAnimation.anim >= 0) {
        setAnimation2(m_nextSubAnimation.unknown18, m_nextSubAnimation.speed, m_nextSubAnimation.loop,
            m_nextSubAnimation.blendIn, m_nextSubAnimation.blendOut, 0);
        if (m_nextSubAnimation.unknown18 == 91)
            updateSubAnimation();
        m_nextSubAnimation.unknown18 = -1;
    }

    if (!hasFlag(0x800) && isInAVehicle() && !vehicle->unknown79__f98() && !vehicle->unknown80__f98())
        lean(turnLeft ? turnAmount : -turnAmount, pitch);
    if (reinterpret_cast<PhysicMaterialInfo*>(physics->planes)->materialType
        == PhysicAttributes::MATERIAL_TYPE_DEATH_WATER)
        health = 0;

    if (turning && !isDead() && !isIncapacitated()) {
        if (isInAVehicle()) {
            resetTurning(false);
        } else if (turnToward(turnDirection, turnSpeed)) {
            setAnimation2(83, 1.0f, false, 6, 125, 0);
            resetTurning(false);
        }
    }

    if (exitingVehicle && !isCurrentMainAnimation(147) && !isCurrentMainAnimation(151)
        && !isCurrentMainAnimation(152) && !isCurrentMainAnimation(160) && !isCurrentMainAnimation(161)) {
        resetCollisions();
        exitingVehicle = false;
    }
    if (state__f62 && !isCurrentMainAnimation(77) && !isCurrentMainAnimation(94)
        && !isCurrentMainAnimation(95) && !isCurrentMainAnimation(147)) {
        state__f62 = FALL_NONE;
        unknown1160 = 0.0f;
        if (isCurrentPlayer())
            Application::GetInstance()->controls->unlock();
    }

    if (b1149 && !isInAVehicle())
        pollForCover();
    if (isCovered() && coverEntered && coverRequested) {
        if (isBehindCover() || isGoingBehindCover()) {
            updateCoverFacing();
            coverRequested = false;
            lastCombatTime = 0;
            aiming = false;
        }
        if (!isCurrentPlayer() && target) {
            Vector3 position = GetPosition();
            Vector3 targetPosition = target->GetPosition();
            position.Z += 50.0f;
            targetPosition.Z += 50.0f;
            b2Shape* shape = 0;
            TestRay(position, targetPosition - position, false, false, false, 0, 0, &shape, 0);
            unknown1150 = m_coverShape == shape;
        }
    }

    if (b1637 && hasFlag(1))
        triggerSmallWaterSplash(0.0f);
    else if (!isIncapacitated() && isInWater() && hasFlag(1))
        triggerSmallWaterSplash(-50.0f - mountNode->getAbsolutePosition().Z);
    else
        stopParticlesFX(smallWaterSplash);

    if (isNodeVisible(m_shadow) && (isInWater() || isInAVehicle() || isDead()))
        m_shadow->setVisible(false);
    else if (!isNodeVisible(m_shadow) && !(isInWater() || isInAVehicle() || isDead()))
        m_shadow->setVisible(true);
    if (m_shadow && isNodeVisible(m_shadow))
        m_shadow->setVisible(gPhonePerf.shadows ? gTweakEnableShadow : false);

    if (b1105 && target && !isDead() && !isKnockedOut())
        onAttacked();
}

inline int Character::isWatchedCharacterAttackingEnemy() const
{
    if (!unknown1264 || !GameObjectManager::isCharacter(unknown1264))
        return 0;
    Character* watched = static_cast<Character*>(unknown1264);
    if (!watched->hasAttacked(500) || !watched->target)
        return 0;
    if (!GameObjectManager::isCharacter(watched->target)) {
        if (!GameObjectManager::isVehicle(watched->target))
            return 0;
        const Character* driver = static_cast<Vehicle*>(watched->target)->m_driver;
        if (!driver)
            return 0;
        return !FactionsManager::getInstance()->isFriendly(watched->faction, driver->faction);
    }
    const Character* other = static_cast<Character*>(watched->target);
    return !FactionsManager::getInstance()->isFriendly(watched->faction, other->faction);
}

// 0x31a81c, 6392 bytes
int Character::getProperty(int property) const
{
    int value;
    switch (property) {
    case 0:
        value = health > 0;
        break;
    case 1:
        value = health;
        break;
    case 3:
        value = b1105;
        break;
    case 4:
        value = unknown1208 != 0;
        break;
    case 5:
        value = unknown1106;
        break;
    case 6:
        value = !isInAVehicle();
        break;
    case 7:
        value = getVehicle() && GameObjectManager::isBoat(getVehicle());
        break;
    case 8:
        value = doorIndex;
        break;
    case 9:
        isMainAnimationEnded();
        value = isMainAnimationEnded();
        break;
    case 11:
        isThrowingDriver();
        value = isThrowingDriver();
        break;
    case 12:
        value = unknown1420;
        break;
    case 13:
        value = unknown1424;
        break;
    case 14:
        value = lrand48() % 1000 + 1;
        break;
    case 15:
        value = unknown1428;
        break;
    case 16:
        value = getWeapon() && getWeapon()->isMelee();
        break;
    case 17:
        value = hasGun();
        break;
    case 18:
        value = getWeapon() && getWeapon()->isGun() && getWeapon()->isVisible();
        break;
    case 19:
        value = getWeapon()
            && (getWeapon()->getWeaponType() == 1 || (getWeapon()->isMelee() && getWeapon()->isVisible()));
        break;
    case 20:
        value = getWeapon() && (getWeapon()->isGun() || getWeapon()->isProjectile()) && getWeapon()->getClip() == 0;
        break;
    case 21:
        value = getWeapon()->hasAmmo((WeaponInfos*)getWeaponInfos());
        break;
    case 22:
        {
            bool ready = false;
            if (getWeapon()) {
                bool bursts;
                if (!getWeapon()->isAutomatic()) {
                    if (!isInAVehicle())
                        bursts = false;
                    else
                        bursts = true;
                } else {
                    bursts = true;
                }
                if (bursts)
                    ready = canBurst();
                else if (getWeapon()->isProjectile())
                    ready = getWeapon()->isReady(unknown1732 * 0.25f);
                else if (getWeapon()->isGun())
                    ready = getWeapon()->isReady(unknown1732);
            }
            value = ready;
        }
        break;
    case 23:
        value = !turnPending;
        break;
    case 82:
        if (aiDestination) {
            (aiDestination->GetPosition() - GetPosition()).getLengthSQ();
            value = (int)(aiDestination->GetPosition() - GetPosition()).getLengthSQ();
        } else {
            value = 0;
        }
        break;
    case 102:
        value = aiSource ? (int)(aiSource->GetPosition() - GetPosition()).getLengthSQ() : 0;
        break;
    case 38:
        value = static_cast<Vehicle*>(aiGetVehicle())->m_driver
            && FactionsManager::getInstance()->isFriendly(faction,
                static_cast<Vehicle*>(aiGetVehicle())->m_driver->faction);
        break;
    case 24:
        if (target) {
            const float distanceSquared = (GetPosition() - target->GetPosition()).getLengthSQ();
            if (unknown1752 > 0)
                value = unknown1752 * unknown1752 > distanceSquared;
            else
                value = (getWeapon()->getRange() * minSweetSpot) * (getWeapon()->getRange() * minSweetSpot)
                    > distanceSquared;
        } else {
            value = 0;
        }
        break;
    case 25:
        value = target
            && (GetPosition() - target->GetPosition()).getLengthSQ()
                > (getWeapon()->getRange() * maxSweetSpot) * (getWeapon()->getRange() * maxSweetSpot);
        break;
    case 26:
        value = unknown1185;
        break;
    case 27:
        value = unknown1186;
        break;
    case 28:
        value = unknown1752 > 0;
        break;
    case 29:
        value = unknown1264 != 0;
        break;
    case 30:
        value = unknown1264 && GameObjectManager::isCharacter(unknown1264)
            && static_cast<const Character*>(static_cast<Character*>(unknown1264))->isDriving()
            && !GameObjectManager::isMoto(static_cast<Character*>(unknown1264)->getVehicle());
        break;
    case 31:
        value = isWatchedCharacterAttackingEnemy();
        break;
    case 39:
        value = target
            && (GetPosition() - target->GetPosition()).getLengthSQ()
                > getWeapon()->getRange() * getWeapon()->getRange();
        break;
    case 41:
        value = (GetPosition() - target->GetPosition()).getLengthSQ() <= 2250000.0f;
        break;
    case 42:
        if (getWeapon()->isMelee())
            value = target && (GetPosition() - target->GetPosition()).getLengthSQ() > 4000000.0f;
        else
            value = target
                && (GetPosition() - target->GetPosition()).getLengthSQ()
                    > getWeapon()->getRange() * getWeapon()->getRange();
        break;
    case 40:
        value = target
            ? (GetPosition() - target->GetPosition()).dotProduct(target->getLinearVelocity()) < 0.0f
                && target->getSpeed() - getSpeed() > 5.0f
            : 0;
        break;
    case 35:
        value = (movementFlags & 0x20000) != 0;
        break;
    case 36:
        value = !(getProperty(130) || getProperty(56) || getProperty(151) || getProperty(63) || getProperty(64))
            && (!aiGetVehicle() || !hasMovementFlag(0x10000));
        break;
    case 37:
        value = isCurrentPlayer();
        break;
    case 43:
        value = target->getSpeed() <= 1.0f;
        target->getSpeed();
        break;
    case 44:
        value = target && GameObjectManager::isCharacter(target) && static_cast<Character*>(target)->isInDeepWater();
        break;
    case 45:
        value = stoppedDriving;
        break;
    case 46:
        value = isDriving();
        break;
    case 47:
        value = (movementFlags & 0x2000000) && getVehicle();
        break;
    case 48:
        value = isInAVehicle();
        break;
    case 49:
        value = (movementFlags & 0x40000000) != 0;
        break;
    case 50:
        value = vehicle && vehicle->getProperty(149);
        break;
    case 51:
        value = fallen;
        break;
    case 52:
        value = m_meleeRecoverTime != 0;
        break;
    case 53:
        value = m_flinchVariant != -1;
        break;
    case 54:
        value = unknown1447;
        break;
    case 55:
        value = knockedOut;
        break;
    case 56:
        value = unknown1452 || unknown1449;
        break;
    case 57:
        value = target
            && ((GameObjectManager::isCharacter(target) && static_cast<Character*>(target)->unknown1452)
                || GameObjectManager::isCritter(target))
            && (!static_cast<Character*>(target)->isCurrentPlayer()
                || (CHudManager::s_hudManager->isInWalkHud()
                    && !Application::GetInstance()->controls->isInTransition()));
        break;
    case 58:
        value = onFire;
        break;
    case 59:
        value = isInWater();
        break;
    case 60:
        value = isInDeepWater();
        break;
    case 62:
        value = (movementFlags & 1) != 0;
        break;
    case 63:
        value = hurdling;
        break;
    case 64:
        value = coverRight || coverPeekLeft || coverPeekRight;
        break;
    case 65:
        value = WantedLevelManager::getInstance()->level > 0;
        break;
    case 66:
        value = lockOnWeapon || cameraTracksTarget;
        break;
    case 67:
        value = aiming;
        break;
    case 68:
        value = lastCombatTime != 0;
        break;
    case 69:
        value = (unsigned int)Application::GetInstance()->subsystem->timer->getTime() >= (unsigned int)(lastCombatTime + 1500);
        break;
    case 70:
        value = vehicle ? vehicle->getProperty(70) : 0;
        break;
    case 71:
        value = isInMeleeRange();
        break;
    case 72:
        value = target && (GetPosition() - target->GetPosition()).getLengthSQ() <= 108900.0f;
        break;
    case 73:
        value = target && (GetPosition() - target->GetPosition()).getLengthSQ() <= 129600.0f;
        break;
    case 74:
        value = hasMeleeToken();
        break;
    case 75:
        value = (intentions & 0x10) != 0;
        break;
    case 76:
        value = (intentions & 0x20) != 0;
        break;
    case 77:
        value = (movementFlags & 0x1000000) != 0;
        break;
    case 78:
        value = unknown1119 && (unsigned int)Application::GetInstance()->subsystem->timer->getTime() >= lastAttackedTime + 10000;
        break;
    case 80:
        value = destinationPending;
        break;
    case 81:
        value = hasReachedDestination();
        break;
    case 83:
        value = (unknown40 & 0x40) != 0;
        break;
    case 84:
        value = const_cast<Character*>(this)->isProgressingTowardDestination();
        break;
    case 85:
        value = vehicle->physics->planes->unknown88;
        break;
    case 86:
        value = (vehicle->flags & 0x80000) != 0;
        break;
    case 88:
        value = vehicle->unknown676 != 0;
        break;
    case 89:
        value = m_path != 0;
        break;
    case 90:
        value = m_path && followWaypoint == 1;
        break;
    case 91:
        value = (movementFlags & 4) != 0;
        break;
    case 92:
        value = isShutDown;
        break;
    case 93:
        value = maneuver != 0;
        break;
    case 94:
        value = maneuver == 2 || maneuver == 3;
        break;
    case 95:
        value = maneuver == 5;
        break;
    case 96:
        value = maneuver == 1;
        break;
    case 97:
        value = maneuver == 4;
        break;
    case 98:
        value = maneuver == 6;
        break;
    case 99:
        value = unknown1195;
        break;
    case 100:
        value = (movementFlags & 0x80) != 0;
        break;
    case 103:
        value = target && !target->isDead();
        break;
    case 104:
        value = target && GameObjectManager::isCharacter(target) && static_cast<Character*>(target)->isInAVehicle();
        break;
    case 106:
        value = (intentions & 2) != 0;
        break;
    case 107:
        value = (intentions & 4) != 0;
        break;
    case 108:
        value = (intentions & 8) != 0;
        break;
    case 109:
        value = wantToMeleeHit();
        break;
    case 110:
        value = !GameObjectManager::isCop(this) || unknown1216
            || (WantedLevelManager::getInstance()->level > 1 && !isInAVehicle())
            || GameObjectManager::isBoat(vehicle);
        break;
    case 111:
        value = (intentions & 0x40) != 0;
        break;
    case 112:
        value = (intentions & 0x80) != 0;
        break;
    case 113:
        value = unknown1152 == 1;
        break;
    case 114:
        value = unknown1152 == 2;
        break;
    case 115:
        value = (intentions & 0x100) != 0;
        break;
    case 116:
        value = (movementFlags & 0x400000) != 0;
        break;
    case 117:
        value = (movementFlags & 0x200000) != 0;
        break;
    case 118:
        value = (movementFlags & 0x800000) && (!vehicle || !GameObjectManager::isBoat(vehicle));
        break;
    case 119:
        value = vehicle && GameObjectManager::isBoat(vehicle);
        break;
    case 120:
        value = isInDeepWater();
        break;
    case 121:
        value = aiGetVehicle() != 0;
        break;
    case 122:
        value = target ? getClosestVehicleFrom(false) != 0 : taggedVehicle != 0;
        break;
    case 123:
        value = target && GameObjectManager::isCharacter(target)
            && static_cast<const Character*>(static_cast<Character*>(target))->isDriving()
            && static_cast<Character*>(target)->hasFinishedEnteringVehicle();
        break;
    case 124:
        value = b1149;
        break;
    case 125:
        value = m_coverShape && !static_cast<Box2DUserInfo*>(m_coverShape->m_body->GetUserData())->active;
        break;
    case 126:
        value = isCovered() && coverEntered;
        break;
    case 127:
        value = unknown1150;
        break;
    case 128:
        value = canMoveInCover(true);
        break;
    case 129:
        value = canMoveInCover(false);
        break;
    case 130:
        value = unknown1380 != 0;
        break;
    case 131:
        value = unknown1380 == 1;
        break;
    case 132:
        value = unknown1380 == 2;
        break;
    case 133:
        value = unknown1380 == 7;
        break;
    case 134:
        value = unknown1380 == 8;
        break;
    case 135:
        value = unknown1380 == 5;
        break;
    case 136:
        value = unknown1380 == 6;
        break;
    case 137:
        value = unknown1380 == 3;
        break;
    case 138:
        value = unknown1380 == 4;
        break;
    case 139:
        value = unknown1452 && isUnderVehicle();
        break;
    case 141:
        isSeatedInVehicle();
        value = isSeatedInVehicle();
        break;
    case 151:
        value = state__f62 != 0;
        break;
    case 152:
        state__f62 == 1 && isCurrentMainAnimation(164);
        value = state__f62 == 1 && isCurrentMainAnimation(164);
        break;
    case 153:
        state__f62 == 1 && isCurrentMainAnimation(123);
        value = state__f62 == 1 && isCurrentMainAnimation(123);
        break;
    case 154:
        value = state__f62 == 2;
        break;
    case 155:
        value = state__f62 == 3;
        break;
    case 156:
        value = state__f62 == 4;
        break;
    case 157:
        value = state__f62 == 5;
        break;
    case 159:
        value = unknown1444;
        break;
    case 160:
        value = unknown1445;
        break;
    case 161:
        value = unknown1416 == 0;
        break;
    case 162:
        value = unknown1416 == 1;
        break;
    case 163:
        heardGunshot();
        value = heardGunshot();
        break;
    case 164:
        value = m_farDetectionRadius > 0.0f;
        break;
    case 165:
        value = m_farDetectionRadius > 0.0f
            && (GetPosition() - getGuardZoneCenter()).getLengthSQ() > m_farDetectionRadius * m_farDetectionRadius;
        break;
    case 166:
        value = m_farDetectionRadius > 0.0f && (GetPosition() - getGuardZoneCenter()).getLengthSQ() > 900.0f;
        break;
    case 32:
        value = unknown1264
            ? (GameObjectManager::isVehicle(unknown1264)
                    ? (GetPosition() - unknown1264->GetPosition()).getLengthSQ() > 1080000.0f
                    : (GetPosition() - unknown1264->GetPosition()).getLengthSQ() > 360000.0f)
            : 0;
        break;
    case 33:
        value = unknown1264
            ? (GameObjectManager::isVehicle(unknown1264)
                    ? (GetPosition() - unknown1264->GetPosition()).getLengthSQ() <= 1080000.0f
                    : (GetPosition() - unknown1264->GetPosition()).getLengthSQ() <= 360000.0f)
            : 0;
        break;
    case 34:
        value = unknown1264
            ? (GameObjectManager::isVehicle(unknown1264)
                    ? (GetPosition() - unknown1264->GetPosition()).getLengthSQ() <= 120000.0f
                    : (GetPosition() - unknown1264->GetPosition()).getLengthSQ() <= 40000.0f)
            : 0;
        break;
    case 168:
        value = fightAllowed && (!ScriptManager::getInstance()->isInCinematic() || unknown1118);
        break;
    case 169:
        value = getProperty(48) || getProperty(170);
        break;
    case 170:
        value = getProperty(107) || getProperty(108) || getProperty(49);
        break;
    case 171:
        value = !getProperty(110) || !getProperty(17) || getProperty(71) || getProperty(76);
        break;
    case 167:
        value = target != 0;
        break;
    }
    return value;
}

void Character::onEvent(const IEvent* event, const EventManager*)
{
    LevelObject* object;
    const int type = event->getType();
    if (type == 21)
        object = static_cast<const ObjectEvent*>(event)->object;
    else if (type == 22)
        object = static_cast<const ObjectEvent*>(event)->object;
    if (object == lastAttacker())
        target = 0;
    if (object == lastVictim())
        m_lastVehicle = 0;
    if (!isDriving() && object == getVehicle())
        setVehicle(0);
    if (object == aiGetDestination())
        aiSetDestination(0);
}

void Character::resetTurning(bool reorient)
{
    if (reorient) {
        const float x = turnDirection.X;
        const float y = -turnDirection.Y;
        const float z = -turnDirection.Z;
        glitch::core::quaternion rotation;
        if (vector3df(0.0f, -1.0f, 0.0f).dotProduct(vector3df(x, y, z)) <= -1.0f)
            rotation.fromAngleAxis(3.14159265f, vector3df(0.0f, 0.0f, 1.0f));
        else
            rotation.rotationFromTo(vector3df(0.0f, -1.0f, 0.0f), vector3df(x, y, z));
        rotation.normalize();
        sceneNode->setRotation(rotation);
        sceneNode->updateAbsolutePosition(false);
    }
    turning = false;
    turnDirection.X = 0.0f;
    turnDirection.Y = 0.0f;
    turnDirection.Z = 0.0f;
}

void Character::turnToward(const vector3df& point, bool onlyWhileTurning)
{
    if (onlyWhileTurning && !turnPending)
        return;
    const vector3df offset = point - GetPosition();
    vector3df direction(offset.X, offset.Y, 0.0f);
    direction.normalize();
    glitch::core::quaternion rotation;
    if (vector3df(-direction.X, direction.Y, direction.Z).dotProduct(vector3df(0.0f, -1.0f, 0.0f)) <= -1.0f)
        rotation.fromAngleAxis(3.14159265f, vector3df(0.0f, 0.0f, 1.0f));
    else
        rotation.rotationFromTo(vector3df(0.0f, -1.0f, 0.0f), vector3df(-offset.X, offset.Y, 0.0f));
    rotation.normalize();
    sceneNode->setRotation(rotation);
    sceneNode->updateAbsolutePosition(false);
    turnPending = false;
}

void Character::finishedStopDriving()
{
    stoppedDriving = true;
    if (isCurrentPlayer() && getVehicle() && getVehicle()->GetMetatype() == 62)
        WeaponManager::s_weaponManager->lockWeapon(4, *Player::s_player->getWeaponInfos());
    if (hasFlag(0x2000000)) {
        vehicle->removePassenger(this);
        movementFlags &= ~0x2000000u;
    }
    movementFlags &= ~0x800400u;
    if (hasFlag(0x40000000))
        movementFlags &= ~0x40000000u;
    resetCollisions();
    if (vehicle && vehicle->getBody() && vehicle->m_immobile)
        vehicle->mobilize();
    const bool animationLocked = vehicle->animationLocked;
    setVehicle(0);
    aiSetVehicle(0);
    intentions &= ~12;
    reparentToWorld();
    movementFlags &= ~0x10000u;
    if (animationLocked)
        setAnimation2(134, 1.0f, false, 6, 125, 0);
}

void Character::steerTowardDeepWater()
{
    Vehicle* car = vehicle;
    if (maneuver != 4)
        car->accelerate(hasFlag(4) ? 1.0f : 0.5f);
    float left = physics->GetHeight(car->getWheel(0)->position, boundingHeight(), 0, false);
    float right = physics->GetHeight(car->getWheel(1)->position, boundingHeight(), 0, false);
    if (left < right)
        car->steer(0, right / 250.0f + 1.0f);
    else
        car->steer(1, right / 250.0f + 1.0f);
}

void Character::getInVehicle(Vehicle& target)
{
    int targetDoor = doorIndex;
    vehicle = &target;
    bool left = target.isLeftDoor(targetDoor);
    if (vehicle && !hasFlag(0x10000)) {
        movementFlags |= 0x10000;
        removeCollisions();
        vehicle->immobilize();
        if (left) {
            if (!vehicle->m_driver
                || FactionsManager::getInstance()->isFriendly(faction, vehicle->m_driver->faction)) {
                if (vehicle->getFreeLeftSeat() != -1) {
                    AnimationManager::getInstance()->switchAnimation(animationSet, 148, animationSet, 149);
                    setAnimation2(148, vehicle->m_enterAnimationSpeed, false, 0, 125, 0);
                } else {
                    inVehicleTransition = true;
                }
            }
        } else if (vehicle->getFreeRightSeat() != -1) {
            AnimationManager::getInstance()->switchAnimation(animationSet, 148, animationSet, 150);
            setAnimation2(148, vehicle->m_enterAnimationSpeed, false, 0, 125, 0);
        } else {
            inVehicleTransition = true;
        }
    }
}

void Character::correctCrash()
{
    vehicle->reverse(hasFlag(4) ? 1.0f : 0.5f);

    vector3df position = vehicle->GetPosition();
    vector3df away = destination - position;
    away.rotateXYBy(90.0, vector3df());
    float side = away.dotProduct(vehicle->GetFront());

    vector3df toTarget = reachableDestination - vehicle->GetPosition();
    float dot = toTarget.dotProduct(-vehicle->GetFront());
    double distanceSQ = toTarget.getLengthSQ();
    double distance = sqrt(distanceSQ);
    float cosine = dot / (-vehicle->GetFront().getLength() * (float)distance);
    float angle = acosf(glitch::core::clamp(cosine, -1.0f, 1.0f));
    if (distanceSQ < 0.1)
        angle = 0;

    bool reset;
    if (side > 0) {
        if (crashSide == 2) {
            crashSide = 1;
            reset = false;
        } else {
            reset = crashSide == 0;
        }
        vehicle->steer(0, 1.0f);
    } else {
        if (crashSide == 2) {
            crashSide = 0;
            reset = false;
        } else {
            reset = crashSide == 1;
        }
        vehicle->steer(1, 1.0f);
    }

    if (vehicle->m_front.dotProduct(GetFront()) < 0 || angle < 0.2f || reset)
        vehicle->flags &= ~0x80000u;
}

void Character::drive(const vector3df& point)
{
    if (hasFlag(0x100) && Player::s_player->playerVehicle())
        vehicle->flags |= 0x10000000u;

    vector3df toTarget = destination - vehicle->GetPosition();
    vector3df away = toTarget;
    away.rotateXYBy(90.0, vector3df());
    float side = away.dotProduct(vehicle->GetFront());

    float angle = 0.0f;
    double distanceSQ = toTarget.getLengthSQ();
    if (!(distanceSQ < 0.1)) {
        float dot = toTarget.dotProduct(-vehicle->GetFront());
        double distance = sqrt(distanceSQ);
        float cosine = dot / (-vehicle->GetFront().getLength() * (float)distance);
        angle = acosf(glitch::core::clamp(cosine, -1.0f, 1.0f));
    }
    float amount = angle > 1.57079633f ? 1.0f : angle / 1.57079633f;
    if (side < 0)
        vehicle->steer(0, amount);
    else
        vehicle->steer(1, amount);
    if (maneuver != 4)
        vehicle->accelerate(hasFlag(4) ? 1.0f : 0.5f);
}

void Character::getOutOfVehicle(bool left, bool animate)
{
    if (!vehicle)
        return;

    if (isHighlighted())
        vehicle->showHighlight(-1);
    movementFlags |= 0x10000;
    vehicle->immobilize();
    exitingVehicle = true;
    if (hasFlag(0x2000000)) {
        vehicle->removePassenger(this);
        movementFlags &= ~0x2000000u;
    }
    movementFlags &= ~0x400u;
    if (isCurrentPlayer() && getVehicle() && getVehicle()->GetMetatype() == 62)
        WeaponManager::s_weaponManager->lockWeapon(4, *Player::s_player->getWeaponInfos());
    if (vehicle->physics)
        physics->SetPhysicInfo(*vehicle->physics, 0, 0);
    show(false);
    removeSubAnimation(0);

    int animation;
    if (left) {
        animation = vehicle->getLeftExitAnimation();
        reparentNodeAndInheritOrientation(vehicle->driverDoor, sceneNode);
    } else {
        animation = vehicle->getRightExitAnimation();
        reparentNodeAndInheritOrientation(vehicle->passengerDoor, sceneNode);
    }
    if (animate && animation != -1) {
        setAnimation2(animation, vehicle->m_exitAnimationSpeed, false, 0, 0, 0);
    } else {
        reparentToWorld();
        inVehicleTransition = false;
        setAnimation2(83, 1.0f, false, 6, 125, 0);
        setAnimation2(91, 1.0f, false, 6, 125, 0);
    }

    if (this == vehicle->getDriver()) {
        vehicle->stopDriving();
        vehicle->setDriver(0);
    }
}

void Character::thrownOutOfVehicle(bool left)
{
    if (!vehicle)
        return;

    movementFlags |= 0x10000;
    removeSubAnimation(0);

    int animation;
    if (left) {
        if (AnimationManager::getInstance()->getAnimation(animationSet, 145) >= 0)
            animation = 145;
        else if (vehicle->hasDoors()
            && AnimationManager::getInstance()->getAnimation(animationSet, vehicle->getLeftEjectAnimation()) >= 0)
            animation = vehicle->getLeftEjectAnimation();
        else
            animation = -1;
    } else {
        animation = AnimationManager::getInstance()->getAnimation(animationSet, 146) >= 0 ? 146 : -1;
    }
    if (animation >= 0) {
        setAnimation2(animation, 1.0f, false, 6, 125, 0);
    } else {
        if (left)
            reparentNodeAndInheritOrientation(vehicle->driverDoor, sceneNode);
        else
            reparentNodeAndInheritOrientation(vehicle->passengerDoor, sceneNode);
        if (isInDeepWater())
            setAnimation2(134, 1.0f, false, 6, 125, 0);
        else
            setAnimation2(73, 1.0f, false, 6, 125, 0);
        finishThrownOutOfVehicle();
    }
    reparentToWorld();
    glitch::core::CMatrix4<float> transform(sceneNode->getRelativeTransformation__f7());
    transform[14] = vehicle->GetPosition().Z;
    if (GameObjectManager::isBoat(vehicle))
        transform[14] += 50.0f;
    sceneNode->setRelativeTransformation__f7(transform);
    physics->SetPhysicInfo(*vehicle->physics, 0, 0);

    if (this == vehicle->getDriver()) {
        if (isHighlighted())
            vehicle->showHighlight(-1);
        vehicle->stopDriving();
        vehicle->setDriver(0);
    }
}

bool Character::applyDamage(int damage, int type, LevelObject* source)
{
    if (isPlayer() || (flags & 4)) {
        m_flinching = !isInAVehicle();
        if (m_flinching && Player::s_player == source && canFightPlayer())
            fightAllowed = true;
        if (this == Lock::getInstance()->target)
            Lock::getInstance()->animate();

        switch (type) {
        case 0:
            damage = damageArmor(damage);
            health -= damage;
            unknown1447 = true;
            b1105 = true;
            if (!isInAVehicle())
                playSFX(13);
            break;
        case 1:
            health -= damage;
            b1105 = true;
            break;
        case 2:
            health -= damage;
            break;
        case 3:
            health -= damage;
            damageArmor(damage);
            unknown1447 = true;
            b1105 = GameObjectManager::isCharacter(source);
            break;
        case 4: {
            const unsigned int now = Application::GetInstance()->subsystem->timer->getTime();
            if (now >= m_lastDamageTime + 200) {
                health -= 10;
                damageArmor(10);
                m_lastDamageTime = now;
            }
            m_flinching = false;
            break;
        }
        case 5: {
            const unsigned int now = Application::GetInstance()->subsystem->timer->getTime();
            if (now >= m_lastDamageTime + 200) {
                health -= 1;
                m_lastDamageTime = now;
                shout(28);
            }
            break;
        }
        case 6:
            health = 0;
            if (isPlayer() && !ScriptManager::getInstance()->isInCinematic())
                AchievementManager::s_achievementManager->recordFallToDeath();
            break;
        case 7: {
            const unsigned int now = Application::GetInstance()->subsystem->timer->getTime();
            if (now >= m_lastDamageTime + 1000) {
                health -= 10;
                m_lastDamageTime = now;
            }
            break;
        }
        case 8:
            health -= damage;
            b1105 = !(source && source->m_body && GameObjectManager::isCharacter(source)
                && static_cast<Character*>(source)->guardObject && source != Player::s_player);
            if (isInAVehicle())
                m_flinching = false;
            break;
        case 9:
            if (!hasFlag(0x100000))
                health = 0;
            break;
        }
    }
    return true;
}

void Character::AOEDamage(LevelObject* source, vector3df position, vector3df direction, float radius, float angle,
    int damage)
{
    b2World* world = PhysicAttributes::s_world;
    b2Shape* shapes[100] = { 0 };
    b2AABB aabb;
    aabb.lowerBound.x = (position.X - radius) / 100.0f;
    aabb.lowerBound.y = (position.Y - radius) / 100.0f;
    aabb.upperBound.x = (position.X + radius) / 100.0f;
    aabb.upperBound.y = (position.Y + radius) / 100.0f;
    world->Query(aabb, shapes, 100);

    for (int i = 0; i < 100; ++i) {
        if (!shapes[i])
            break;
        Box2DUserInfo* info = static_cast<Box2DUserInfo*>(shapes[i]->m_body->GetUserData());
        if (!info || !info->m_owner || info->m_owner == source)
            continue;
        if (source && GameObjectManager::isCharacter(source) && GameObjectManager::isCharacter(info->m_owner)
            && FactionsManager::getInstance()->isFriendly(static_cast<Character*>(info->m_owner)->faction,
                static_cast<Character*>(source)->faction))
            continue;

        LevelObject* object = info->m_owner;
        if ((object->GetPosition() - source->GetPosition()).normalize().dotProduct(direction)
            > cos(angle * 3.14159265 / 180.0)) {
            const float distance = (object->GetPosition() - source->GetPosition()).getLength();
            const float ratio = glitch::core::clamp((radius - distance) / radius, 0.0f, 1.0f);
            if (GameObjectManager::isCharacter(object) && !static_cast<Character*>(object)->meleeOpponent) {
                Character* character = static_cast<Character*>(object);
                character->b1105 = true;
                character->m_flinchVariant = meleeCombo;
                character->turnToward(GetPosition(), false);
            }
            object->applyDamage((int)(damage * ratio), 1, source);
        }
    }
}

Character::Character()
    : m_meleeActive(false)
    , kickCount(0)
    , kickState(-1)
    , m_flinchVariant(-1)
    , m_lastFlinchVariant(-1)
    , shootingStopped(true)
    , unknown1093(false)
    , unknown1096(2.0f)
    , filteredSpeed(0.0f)
    , destinationPending(false)
    , b1105(false)
    , unknown1106(false)
    , inVehicleTransition(false)
    , unknown1108(true)
    , hurdling(false)
    , coverLeft(false)
    , coverRight(false)
    , coverPeekLeft(false)
    , coverPeekRight(false)
    , unknown1114(false)
    , unknown1115(false)
    , m_positionChanged(false)
    , unknown1117(false)
    , unknown1119(true)
    , intentions(0)
    , unknown1124(-1)
    , acceleration(0.0f)
    , braking(0.0f)
    , turnAmount(0.0f)
    , pitch(0.0f)
    , gunshotHeard(false)
    , b1149(false)
    , unknown1150(false)
    , unknown1152(0)
    , coverState(0)
    , unknown1160(0.0f)
    , state__f62(FALL_NONE)
    , unknown1168(0.0f)
    , unknown1172(true)
    , crashSide(2)
    , maneuver(0)
    , isShutDown(false)
    , unknown1185(false)
    , unknown1186(false)
    , unknown1188(-5000)
    , aiming(false)
    , hitReturned(false)
    , unknown1194(false)
    , unknown1195(false)
    , hidden(false)
    , m_positionCounter(0)
    , previousWeapon(-1)
    , unknown1208(0)
    , unknown1212(0)
    , unknown1216(false)
    , m_fireEffect(0)
    , bigWaterSplash(0)
    , smallWaterSplash(0)
    , aiSource(0)
    , aiDestination(0)
    , aiTarget(0)
    , aiVehicle(0)
    , lastVehicle(0)
    , m_chaseTarget(0)
    , aiController(0)
    , unknown1264(0)
    , m_progressFrames(0)
    , arrivalRadius(10000)
    , waterLevel(0.0f)
    , body(0)
    , m_vehicle__f71(0)
    , unknown1372(0)
    , m_lastVehicle(0)
    , unknown1380(0)
    , maxHealth(100)
    , health(100)
    , armor(0)
    , m_lastDamageTime(0)
    , m_flags(0)
    , unknown1436(0)
    , unknown1440(-1)
    , unknown1444(false)
    , unknown1445(false)
    , fallen(false)
    , unknown1447(false)
    , knockedOut(false)
    , unknown1449(false)
    , unknown1450(false)
    , m_hitCount(0)
    , m_meleeRecoverTime(0)
    , targetDistance(0)
    , unknown1464(0)
    , nameStrID(-1)
    , prop(0)
    , fightAllowed(true)
    , fightPlayerAllowed(true)
    , m_path(0)
    , followLoop(false)
    , followWaypoint(0)
    , followDirection(-1)
    , m_farDetectionRadius(0.0f)
    , m_nearDetectionRadius(0.0f)
    , m_detectionAngle(0.0f)
    , closeToDestination((guardZone.unknown36 = -102, false))
    , exitingVehicle(false)
    , target__f42(0)
    , turnSpeed(1.0f)
    , turning(false)
    , b1637(false)
    , running(false)
    , unknown1639(false)
    , m_bloodPuddle(0)
    , doorIndex(0)
    , cameraFacesFront(true)
    , lockOnWeapon(false)
    , cameraTracksTarget(false)
    , turnPending(false)
    , unknown1656(false)
    , stoppedDriving(false)
    , unknown1660(0.0f)
    , unknown1664(0)
    , lastCombatTime(0)
    , combatTarget(0)
    , lastShotTime(0)
    , aimTime(0)
    , unknown1684(0)
    , lastClimbTime(0)
    , lastShoutTime(0)
    , lastAttackedTime(0)
    , m_lastTarget(-1.0f)
    , m_lastSmall(false)
    , m_lastNegative(false)
    , m_savedDirection(true)
    , coverLocked(false)
    , unknown1708(false)
    , coverPending(false)
    , m_weapon(0)
    , unknown1732(1.0f)
    , minSweetSpot(0.0f)
    , maxSweetSpot(1.0f)
    , unknown1752(0)
    , nextAnimation(-1)
    , m_firing(false)
    , burning(false)
    , fireStartTime(0)
    , fireTime(0)
    , coverTransition(false)
    , unknown1777(false)
{
    aiController = new (CHARACTER_FILE, 0x326, 1) AIController(this);
    coverEntered = false;
    coverMoving = true;
    coverMovingLeft = false;
    coverMovingRight = false;
    coverAnimation = 4;
    coverDirection = -1;
    coverAngle = 0.0f;
    cover = 0;
    m_animatedCharacter = this;
    unknown1500 = static_cast<int*>(CustomAlloc(39 * sizeof(int), CHARACTER_FILE, 0x32b, 2));
}

Character::~Character()
{
    if (s_nodePoolID[m_type] == 255 && m_shadow)
        Application::GetInstance()->sceneHolder->scene->root->removeChild(m_shadow);
    if (m_bloodPuddle) {
        s_bloodpuddle = -1;
        m_bloodPuddle = 0;
    }
    delete aiController;
    aiController = 0;
    delete[] unknown1500;
    unknown1500 = 0;
}

// Loads the all-in-one scenes: collects the names of the character meshes and creates the scenes.
void InitAllInOnes()
{
    if (!gTempFirstTime)
        return;
    gTempFirstTime = false;
    if (!gUseAllInOneAnims)
        return;

    for (int i = 0; i < 4; ++i) {
        AllInOneDefinition& definition = gAllInOneDefinitions[i];
        MemStat before;
        MemStat loaded;
        GetMemStat(before);
        glitch::collada::CColladaDatabase database(gAllInOneDefinitions[i].file, CLightFactory::getInstance());
        if (!database.resource)
            continue;
        GetMemStat(loaded);
        gAllInOneDefinitions[i].database = database;
        for (int j = 0; j < database.resource->collada->libraries->geometryCount; ++j) {
            if (strstr(database.getGeometry(j)->name, kCharacterMeshPrefix))
                gAllInOneDefinitions[i].meshNames.push_back(static_cast<const char*>(database.getGeometry(j)->name));
        }
        gAllInOnes[i].resize(gAllInOneDefinitions[i].count);
        for (int j = 0; j < gAllInOneDefinitions[i].count; ++j) {
            AllInOneInfo* info = new (CHARACTER_FILE, 275, 1) AllInOneInfo();
            gAllInOnes[i][j] = info;
            info->Construct(definition);
        }
        MemStat after;
        GetMemStat(after);
    }
}
