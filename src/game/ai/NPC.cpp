// NPC.cpp: one source for the retail translation unit NPC.cpp (STT_FILE #12664), verified
// in per-TU mode (miami_tu_v1). It merges the bodies of the former per-function units
// (EvNPCAttackedDestructors.cpp, DataAnimationSetAssign.cpp, NPCSceneAndState.cpp,
// NPCUpdate.cpp, NPCLoad.cpp, NPCDestructors.cpp, NPCNotifyAttacked.cpp,
// NPCEquipWeapon.cpp, NPCApplyDamage.cpp, NPCDisable.cpp and NPCSetupSceneNode.cpp) on
// one class view. Functions appear in retail address order.
//
// Reconstructed from Miami retail assembly. NPC::grabSceneNode, dropSceneNode,
// attachWeaponToHand, isTargetable, tagForKill, enable, UpdateCarPosIfUnderWheel, Load,
// equipWeapon, setupSceneNode and OnDespawn adapt gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984 (src/game/ai/NPC.cpp); the WCH MIT notice is
// retained at src/game/world/WCH-LICENSE.txt. The other bodies have no WCH counterpart
// and follow the Miami listing alone.
//
// Class view: LevelObject (44 bytes, the 52-entry vtable prefix), CharacterBase (the
// unnamed 976-byte primary base of Character), IEventReceiver at +976, Character and NPC.
// Virtual slots follow retail _ZTV3NPC; slots without a known use are placeholders.
// Offsets are those of the retail loads and stores; gaps are unobserved padding. Only
// consumed members are declared; no complete object size is claimed. NPC's first declared
// virtual, grabSceneNode, is defined here, so this file emits _ZTV3NPC as retail does.

// ---------------------------------------------------------------------------
// glitch (Miami's Irrlicht derivative): partial value types and node interfaces.

extern void GlitchFree(void* pointer);

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
namespace core {
template <class T, memory::E_MEMORY_HINT H> class SAllocator {};
}
}

namespace std {
// The STLport vector on the Glitch allocator, with the members this file uses.
template <class T, class A> class vector {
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

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
    void rotateXYBy(double degrees, const vector3d& center);
    T X, Y, Z;
};
template <class T> struct aabbox3d { vector3d<T> MinEdge, MaxEdge; };
class quaternion {
public:
    vector3d<float> operator*(const vector3d<float>& vector) const;

    float X, Y, Z, W;
};
}
namespace collada {
class CColladaFactory;
}
namespace video {
class IVideoDriver;

class SColor {
public:
    SColor(unsigned int a, unsigned int r, unsigned int g, unsigned int b)
    {
        this->b = b; this->g = g; this->r = r; this->a = a;
    }
    unsigned char b, g, r, a;
};
}
namespace scene {
enum E_SCENE_NODE_TYPE { ESNT_DAE_SKIN = 0x73656164 };     // 'daes'

class ISceneNode {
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
    virtual const core::aabbox3d<float>& getTransformedBoundingBox() const;      // +0x34
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void setVisible(bool visible);                                       // +0x48
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child);                                    // +0x5c
    virtual void slot24();
    virtual void removeAll();                                                    // +0x64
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
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void* getUnknown50();                                                // +0xc8

    virtual void slot51();
    virtual void slot52();
    virtual void setCullingDistance(int distance);                               // +0xd4

    ISceneNode* getSceneNodeFromUID(const char* uid);
    ISceneNode* getParent() const;
    void getSceneNodesFromType(E_SCENE_NODE_TYPE type,
        std::vector<ISceneNode*, core::SAllocator<ISceneNode*, memory::EMH_DEFAULT> >& nodes);

    unsigned char unobserved4[0x11c - 4];
    unsigned int flags;                                 // +0x11c, bit 0 = animated
};
}
}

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

using glitch::scene::ISceneNode;
typedef glitch::core::vector3d<float> Vector3;

// ---------------------------------------------------------------------------
// Data records.

namespace Data {

class AnimationSet {
public:
    virtual ~AnimationSet();
    // Header-inline memberwise copy: retail keeps the WEAK copy out of line.
    __attribute__((noinline)) AnimationSet& operator=(const AnimationSet& other)
    {
        m_field4 = other.m_field4;
        m_field8 = other.m_field8;
        m_field12 = other.m_field12;
        m_field16 = other.m_field16;
        m_field20 = other.m_field20;
        m_field24 = other.m_field24;
        m_field28 = other.m_field28;
        m_field32 = other.m_field32;
        m_field36 = other.m_field36;
        m_field40 = other.m_field40;
        m_field44 = other.m_field44;
        m_field48 = other.m_field48;
        m_field52 = other.m_field52;
        m_field56 = other.m_field56;
        m_field60 = other.m_field60;
        m_field64 = other.m_field64;
        m_field68 = other.m_field68;
        m_field72 = other.m_field72;
        m_field76 = other.m_field76;
        m_field80 = other.m_field80;
        m_field84 = other.m_field84;
        m_field88 = other.m_field88;
        m_field92 = other.m_field92;
        m_field96 = other.m_field96;
        m_field100 = other.m_field100;
        m_field104 = other.m_field104;
        m_field108 = other.m_field108;
        m_field112 = other.m_field112;
        m_field116 = other.m_field116;
        m_field120 = other.m_field120;
        m_field124 = other.m_field124;
        m_field128 = other.m_field128;
        m_field132 = other.m_field132;
        m_field136 = other.m_field136;
        m_field140 = other.m_field140;
        m_field144 = other.m_field144;
        m_field148 = other.m_field148;
        m_field152 = other.m_field152;
        m_field156 = other.m_field156;
        m_field160 = other.m_field160;
        m_field164 = other.m_field164;
        m_field168 = other.m_field168;
        m_field172 = other.m_field172;
        m_field176 = other.m_field176;
        m_field180 = other.m_field180;
        m_field184 = other.m_field184;
        m_field188 = other.m_field188;
        m_field192 = other.m_field192;
        m_field196 = other.m_field196;
        m_field200 = other.m_field200;
        m_field204 = other.m_field204;
        m_field208 = other.m_field208;
        m_field212 = other.m_field212;
        m_field216 = other.m_field216;
        m_field220 = other.m_field220;
        m_field224 = other.m_field224;
        m_field228 = other.m_field228;
        m_field232 = other.m_field232;
        m_field236 = other.m_field236;
        m_field240 = other.m_field240;
        m_field244 = other.m_field244;
        m_field248 = other.m_field248;
        m_field252 = other.m_field252;
        m_field256 = other.m_field256;
        m_field260 = other.m_field260;
        m_field264 = other.m_field264;
        m_field268 = other.m_field268;
        m_field272 = other.m_field272;
        m_field276 = other.m_field276;
        m_field280 = other.m_field280;
        m_field284 = other.m_field284;
        m_field288 = other.m_field288;
        m_field292 = other.m_field292;
        m_field296 = other.m_field296;
        m_field300 = other.m_field300;
        m_field304 = other.m_field304;
        m_field308 = other.m_field308;
        m_field312 = other.m_field312;
        m_field316 = other.m_field316;
        m_field320 = other.m_field320;
        m_field324 = other.m_field324;
        m_field328 = other.m_field328;
        m_field332 = other.m_field332;
        m_field336 = other.m_field336;
        m_field340 = other.m_field340;
        m_field344 = other.m_field344;
        m_field348 = other.m_field348;
        m_field352 = other.m_field352;
        m_field356 = other.m_field356;
        m_field360 = other.m_field360;
        m_field364 = other.m_field364;
        m_field368 = other.m_field368;
        m_field372 = other.m_field372;
        m_field376 = other.m_field376;
        m_field380 = other.m_field380;
        m_field384 = other.m_field384;
        m_field388 = other.m_field388;
        m_field392 = other.m_field392;
        m_field396 = other.m_field396;
        m_field400 = other.m_field400;
        m_field404 = other.m_field404;
        m_field408 = other.m_field408;
        m_field412 = other.m_field412;
        m_field416 = other.m_field416;
        m_field420 = other.m_field420;
        m_field424 = other.m_field424;
        m_field428 = other.m_field428;
        m_field432 = other.m_field432;
        m_field436 = other.m_field436;
        m_field440 = other.m_field440;
        m_field444 = other.m_field444;
        m_field448 = other.m_field448;
        m_field452 = other.m_field452;
        m_field456 = other.m_field456;
        m_field460 = other.m_field460;
        m_field464 = other.m_field464;
        m_field468 = other.m_field468;
        m_field472 = other.m_field472;
        m_field476 = other.m_field476;
        m_field480 = other.m_field480;
        m_field484 = other.m_field484;
        m_field488 = other.m_field488;
        m_field492 = other.m_field492;
        m_field496 = other.m_field496;
        m_field500 = other.m_field500;
        m_field504 = other.m_field504;
        m_field508 = other.m_field508;
        m_field512 = other.m_field512;
        m_field516 = other.m_field516;
        m_field520 = other.m_field520;
        m_field524 = other.m_field524;
        m_field528 = other.m_field528;
        m_field532 = other.m_field532;
        m_field536 = other.m_field536;
        m_field540 = other.m_field540;
        m_field544 = other.m_field544;
        m_field548 = other.m_field548;
        m_field552 = other.m_field552;
        m_field556 = other.m_field556;
        m_field560 = other.m_field560;
        m_field564 = other.m_field564;
        m_field568 = other.m_field568;
        m_field572 = other.m_field572;
        m_field576 = other.m_field576;
        m_field580 = other.m_field580;
        m_field584 = other.m_field584;
        m_field588 = other.m_field588;
        m_field592 = other.m_field592;
        m_field596 = other.m_field596;
        m_field600 = other.m_field600;
        m_field604 = other.m_field604;
        m_field608 = other.m_field608;
        m_field612 = other.m_field612;
        m_field616 = other.m_field616;
        m_field620 = other.m_field620;
        m_field624 = other.m_field624;
        m_field628 = other.m_field628;
        m_field632 = other.m_field632;
        m_field636 = other.m_field636;
        m_field640 = other.m_field640;
        m_field644 = other.m_field644;
        m_field648 = other.m_field648;
        m_field652 = other.m_field652;
        m_field656 = other.m_field656;
        m_field660 = other.m_field660;
        m_field664 = other.m_field664;
        m_field668 = other.m_field668;
        m_field672 = other.m_field672;
        m_field676 = other.m_field676;
        m_field680 = other.m_field680;
        m_field684 = other.m_field684;
        m_field688 = other.m_field688;
        return *this;
    }

private:
    int m_field4;   // +4
    int m_field8;   // +8
    int m_field12;   // +12
    int m_field16;   // +16
    int m_field20;   // +20
    int m_field24;   // +24
    int m_field28;   // +28
    int m_field32;   // +32
    int m_field36;   // +36
    int m_field40;   // +40
    int m_field44;   // +44
    int m_field48;   // +48
    int m_field52;   // +52
    int m_field56;   // +56
    int m_field60;   // +60
    int m_field64;   // +64
    int m_field68;   // +68
    int m_field72;   // +72
    int m_field76;   // +76
    int m_field80;   // +80
    int m_field84;   // +84
    int m_field88;   // +88
    int m_field92;   // +92
    int m_field96;   // +96
    int m_field100;   // +100
    int m_field104;   // +104
    int m_field108;   // +108
    int m_field112;   // +112
    int m_field116;   // +116
    int m_field120;   // +120
    int m_field124;   // +124
    int m_field128;   // +128
    int m_field132;   // +132
    int m_field136;   // +136
    int m_field140;   // +140
    int m_field144;   // +144
    int m_field148;   // +148
    int m_field152;   // +152
    int m_field156;   // +156
    int m_field160;   // +160
    int m_field164;   // +164
    int m_field168;   // +168
    int m_field172;   // +172
    int m_field176;   // +176
    int m_field180;   // +180
    int m_field184;   // +184
    int m_field188;   // +188
    int m_field192;   // +192
    int m_field196;   // +196
    int m_field200;   // +200
    int m_field204;   // +204
    int m_field208;   // +208
    int m_field212;   // +212
    int m_field216;   // +216
    int m_field220;   // +220
    int m_field224;   // +224
    int m_field228;   // +228
    int m_field232;   // +232
    int m_field236;   // +236
    int m_field240;   // +240
    int m_field244;   // +244
    int m_field248;   // +248
    int m_field252;   // +252
    int m_field256;   // +256
    int m_field260;   // +260
    int m_field264;   // +264
    int m_field268;   // +268
    int m_field272;   // +272
    int m_field276;   // +276
    int m_field280;   // +280
    int m_field284;   // +284
    int m_field288;   // +288
    int m_field292;   // +292
    int m_field296;   // +296
    int m_field300;   // +300
    int m_field304;   // +304
    int m_field308;   // +308
    int m_field312;   // +312
    int m_field316;   // +316
    int m_field320;   // +320
    int m_field324;   // +324
    int m_field328;   // +328
    int m_field332;   // +332
    int m_field336;   // +336
    int m_field340;   // +340
    int m_field344;   // +344
    int m_field348;   // +348
    int m_field352;   // +352
    int m_field356;   // +356
    int m_field360;   // +360
    int m_field364;   // +364
    int m_field368;   // +368
    int m_field372;   // +372
    int m_field376;   // +376
    int m_field380;   // +380
    int m_field384;   // +384
    int m_field388;   // +388
    int m_field392;   // +392
    int m_field396;   // +396
    int m_field400;   // +400
    int m_field404;   // +404
    int m_field408;   // +408
    int m_field412;   // +412
    int m_field416;   // +416
    int m_field420;   // +420
    int m_field424;   // +424
    int m_field428;   // +428
    int m_field432;   // +432
    int m_field436;   // +436
    int m_field440;   // +440
    int m_field444;   // +444
    int m_field448;   // +448
    int m_field452;   // +452
    int m_field456;   // +456
    int m_field460;   // +460
    int m_field464;   // +464
    int m_field468;   // +468
    int m_field472;   // +472
    int m_field476;   // +476
    int m_field480;   // +480
    int m_field484;   // +484
    int m_field488;   // +488
    int m_field492;   // +492
    int m_field496;   // +496
    int m_field500;   // +500
    int m_field504;   // +504
    int m_field508;   // +508
    int m_field512;   // +512
    int m_field516;   // +516
    int m_field520;   // +520
    int m_field524;   // +524
    int m_field528;   // +528
    int m_field532;   // +532
    int m_field536;   // +536
    int m_field540;   // +540
    int m_field544;   // +544
    int m_field548;   // +548
    int m_field552;   // +552
    int m_field556;   // +556
    int m_field560;   // +560
    int m_field564;   // +564
    int m_field568;   // +568
    int m_field572;   // +572
    int m_field576;   // +576
    int m_field580;   // +580
    int m_field584;   // +584
    int m_field588;   // +588
    int m_field592;   // +592
    int m_field596;   // +596
    int m_field600;   // +600
    int m_field604;   // +604
    int m_field608;   // +608
    int m_field612;   // +612
    int m_field616;   // +616
    int m_field620;   // +620
    int m_field624;   // +624
    int m_field628;   // +628
    int m_field632;   // +632
    int m_field636;   // +636
    int m_field640;   // +640
    int m_field644;   // +644
    int m_field648;   // +648
    int m_field652;   // +652
    int m_field656;   // +656
    int m_field660;   // +660
    int m_field664;   // +664
    int m_field668;   // +668
    int m_field672;   // +672
    int m_field676;   // +676
    int m_field680;   // +680
    int m_field684;   // +684
    int m_field688;   // +688
};

}

namespace Structs {
struct GameObjectBasic {
    unsigned char pad[0x40];
};
struct NPC : GameObjectBasic {
    int unknown40;
    int animationSet;   // +0x44
    int behavior;       // +0x48
    int unknown4c;
    int unknown50;
    int unknown54;
    int unknown58;
    int unknown5c;
    int unknown60;
    int unknown64;
    int unknown68;
    int unknown6c;
    float guardAngle;   // +0x70
    float guardRange;   // +0x74
    float guardRadius;  // +0x78
    int unknown7c;
    int health;         // +0x80
    int unknown84;
    float attackRange;  // +0x88
    int unknown8c;
    int unknown90;
    int unknown94;
    int unknown98;
    int unknown9c;
    int unknowna0;
    int unknowna4;
};
}

// ---------------------------------------------------------------------------
// Game services (partial interfaces).

class LevelObject;
class Character;
class NPC;
class Behavior;

typedef void (*SceneNodeCleanup)(int, ISceneNode*, int, void**);

class AnimationObject {
public:
    virtual ~AnimationObject();
};

void NpcUnsetupSceneNode(int id, ISceneNode* node, int count, void** parameters);

class IClock {
public:
    virtual void unknownClockSlot0();
    virtual void unknownClockSlot1();
    virtual void unknownClockSlot2();
    virtual void unknownClockSlot3();
    virtual unsigned int getTime();                     // +0x10
};

class Application {
public:
    static Application* GetInstance();
};

extern bool gDebugNPCAttackRange;
extern bool gDebugGuard;
extern bool gDebugNPCToken;

// Application scene root chain: +0x179bc -> +0x1c -> +0x04.
struct SceneRootHolder { int unknown0; ISceneNode* root; };
struct SceneRootOwner { unsigned char unknown0[0x1c]; SceneRootHolder* holder; IClock* clock; };
struct ApplicationScene {
    unsigned char unknown0[0x179bc];
    SceneRootOwner* sceneOwner;     // +0x179bc
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool shown, bool flag);
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    static bool isCharacter(const LevelObject* object);
    static bool isCop(const Character* character);
    static bool isCritter(LevelObject* object);
    static bool isVehicle(const LevelObject* object);

    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void RemoveAndDestroy(LevelObject* object);    // +0x0c

    LevelObject* GetFirst(int list);
};

class SoundManager {
public:
    static SoundManager* getInstance();
    bool isSoundPlaying(int sound, int handle);
    void stop(int sound, int handle, float fadeTime);
    void setSourcePos(int sound, int handle, const Vector3& position);
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    static bool s_factionStatus[11];
    bool isActive(int faction) const { return s_factionStatus[faction]; }
    bool isFriendly(int first, int second);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void incrementMayhemPoints(int points);
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void taggedKilled();
};

class StoryManager {
public:
    static StoryManager* getInstance();
    bool isProtected(LevelObject* object);
};

class Item {
public:
    static void drop(int type, Vector3 position, int amount, bool animate);
};

class BehaviorManager {
public:
    static BehaviorManager* getInstance();
    const Behavior* getBehavior(int id) const;
};

class AIController {
public:
    void setBehavior(const Behavior* behavior);
};

class GS3DStuff {
public:
    enum eColorType { Color0, Color1, Color2, Color3 };
    static void SetColor(ISceneNode* node, glitch::video::SColor color, eColorType type);
    static void drawCircle(const Vector3& center, float radius, unsigned int segments,
                           const glitch::video::SColor& color);
    static void draw3DLineBuffered(const Vector3& from, const Vector3& to, glitch::video::SColor color);
};

class Weapon {
public:
    int getWeaponType() const;
    bool isDouble() const;
    int getRange() const;

    unsigned char unobserved0[16];
    ISceneNode* sceneNode;              // +0x10
    unsigned char unobserved14[0x94 - 0x14];
    ISceneNode* secondarySceneNode;     // +0x94
};

class WeaponManager {
public:
    static Weapon* createWeapon(int type);
    static bool isMeleeWeapon(int type);
};

class AnimationManager {
public:
    struct Clip;

    static AnimationManager* getInstance();
    void getCombatAnimList(Character& character, const Weapon& weapon) const;
    const Data::AnimationSet& getAnimationSet(int id) const;
};

typedef bool (*AnimationCallback)(Character*, AnimationManager::Clip);

class CharacterAnimator {
public:
    // Words 0-3, 5 and 6 are the scene parameters grabbed with the node.
    struct AnimationInfo {
        AnimationInfo() : unknown0(0), unknown4(0), shadowNode(0), leftHand(0), rightHand(0) {}
        void* unknown0;
        void* unknown4;
        ISceneNode* shadowNode;         // +0x08
        void* unknownC;
        void* unknown10;
        ISceneNode* leftHand;           // +0x14
        ISceneNode* rightHand;          // +0x18
    };

    bool isCurrentMainAnimation(int animation) const;
    bool updateAnimation(int elapsed);

    Data::AnimationSet animationSet;    // +0x00
};

class IEvent {
public:
    explicit IEvent(int id) : eventID(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int eventID;
};

class EvNPCAttacked : public IEvent {
public:
    explicit EvNPCAttacked(NPC* npc) : IEvent(19), m_npc(npc) {}
    NPC* getNPC() const { return m_npc; }

private:
    NPC* m_npc;
};

class IEventReceiver;

class EventManager {
public:
    static EventManager* const s_eventManager;
    void raise(const IEvent& event);
    bool attach(int eventID, IEventReceiver* receiver);
    void detach(int event, IEventReceiver* receiver);
};

class IEventReceiver {
public:
    virtual ~IEventReceiver();
    virtual void onEvent(const IEvent* event, const EventManager* manager);
};

class Vehicle;

// ---------------------------------------------------------------------------
// LevelObject (partial): retail virtual order.

class LevelObject {
public:
    virtual ISceneNode* grabSceneNode(int, void***);                  // 0
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);                           // 5
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;                         // 10
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vector3 getTargetingOffset() const;                       // 15
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();                                       // 20
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector3 GetPosition() const;                              // 23 (+0x5c)
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vector3 GetRight() const;                                 // 25
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3&);
    virtual void SetRotation(const Vector3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);                                // 30
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;                                      // 34 (+0x88)
    virtual float getSpeed() const;                                   // 35
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual ISceneNode* getSkinMesh();                                // 38 (+0x98)
    virtual void* getBoundingBox();
    virtual void Update(int);                                         // 40
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean();                                             // 45
    virtual int applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);                 // 50
    virtual void playSFX(int);

    bool isEnabled() const;
    void showHighlight(int mode);
    int GetMetatype();
    // Three separate returns: retail's block order in NPC::onEvent depends on them.
    bool isVisible() const
    {
        if (!sceneNode)
            return false;
        if (sceneNode->flags & 1)
            return true;
        return false;
    }

    static unsigned char s_nodePoolID[256];
    static signed char s_type[];

    unsigned short flags4;                          // +0x04, bit 2 = targetable
    unsigned short unobserved6;
    unsigned char unobserved8[0x0c - 0x08];
    LevelObject* next;                              // +0x0c
    ISceneNode* sceneNode;                          // +0x10
    unsigned char unobserved14[0x1c - 0x14];
    void* unknown1c;                                // +0x1c
    unsigned char unobserved20[0x24 - 0x20];
    unsigned char objectType;                       // +0x24, index into s_nodePoolID / s_type
    unsigned char unobserved25[0x2c - 0x25];
};

class Vehicle : public LevelObject {
public:
    void setDriver(Character* driver);
    void adjustPosForSquishedPedestrian(const glitch::core::aabbox3d<float>& bounds);
};

struct VehicleDriver {
    unsigned char unobserved0[0x280];
    Character* driver;              // +0x280
};

struct TypeEightObject {
    unsigned char unobserved0[0x64c];
    Character* owner;               // +0x64c
};

// The unnamed primary base of Character: it fills the object up to the event receiver.
class CharacterBase : public LevelObject {
public:
    CharacterAnimator animator;                         // +0x2c
    int animationSetId;                                 // +0x2e0
    unsigned char unobserved2e4[0x2e8 - 0x2e4];
    CharacterAnimator::AnimationInfo animationInfo;     // +0x2e8
    unsigned char unobserved304[0x3d0 - 0x304];
};

class Transformation {
public:
    const glitch::core::quaternion& GetRotation() const;

    unsigned char unobserved0[0x4c];
};

class Character : public CharacterBase, public IEventReceiver {
public:
    Character();
    virtual ~Character();
    // LevelObject overrides.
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
    virtual void clean();
    virtual Vector3 getTargetingOffset() const;
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual Vector3 GetPosition() const;
    virtual void SetPosition(const Vector3&);
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual ISceneNode* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual int applyDamage(int damage, int type, LevelObject* source);
    virtual void playSFX(int);
    // New Character virtuals, from slot 52.
    virtual void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);
    virtual void aiSetIntention(int);
    virtual void finishedStopDriving();
    virtual bool hasMeleeToken() const;                              // 55
    virtual void accelerate(float);
    virtual void brake(float);
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;                 // 60
    virtual void die(bool, bool);
    virtual void setWeapon(int type);                                // 62 (+0xf8)
    virtual void updatePhysic(int elapsed);                          // 63 (+0xfc)
    virtual void updateSceneNode(int);
    virtual void render();                                           // 65
    virtual void setVehicle(Vehicle*);
    virtual Vehicle* getVehicle() const;
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual void takeCover();                                        // 70
    virtual void leaveCover();
    virtual void setLockTarget(Character*);
    virtual Character* getLockTarget() const;
    virtual void setCameraOffset(const Vector3&);
    virtual Vector3 getCameraOffset() const;                         // 75
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon* getWeapon() const;
    virtual void* getWeaponInfos() const;                            // 80
    virtual void teleportTo(const LevelObject*);
    virtual void orientTowards(Vector3&);
    virtual void moveOutOfVehicle(bool);
    virtual void startDriving();
    virtual void drive();                                            // 85
    virtual void stopDrive();
    virtual void show(bool);
    virtual void hide();
    virtual void damageArmor(int);
    virtual void onEvent(const IEvent* event, const EventManager* manager);     // 90
    virtual AIController* getAIController() const;
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD();
    virtual void AOEDamage(LevelObject*, Vector3, Vector3, float, float, int);
    virtual void move(float, float);                                 // 95
    virtual void setNextAnimation(int, int, bool, int);
    virtual void setAnimation(int id, float speed, bool loop, int layer, int blend, AnimationCallback callback); // 97 (+0x184)
    virtual bool setAnimation2(int, float, bool, int, int, AnimationCallback);  // 98 (+0x188)
    virtual bool isTargetable();
    virtual bool canDetect(Character*);                              // 100
    virtual float getThreatFactor(Character*);

    virtual void debug(glitch::video::IVideoDriver*);
    void initPhysic();
    void reparentToWorld();
    bool isKnockedOut() const;
    bool isUnderVehicle() const;
    bool isInAVehicle() const;
    Vector3 getGuardZoneCenter() const;
    void loadAnimationSet(int id);
    void bindAnimation(CharacterAnimator::AnimationInfo& info, ISceneNode* node, bool loop);

    unsigned char unobserved3d4[0x430 - 0x3d4];
    bool unknown430;                                    // +0x430
    unsigned char unobserved431[0x451 - 0x431];
    bool alerted;                                       // +0x451
    unsigned char unobserved452[0x45f - 0x452];
    bool unknown45f;                                    // +0x45f
    unsigned char unobserved460[0x464 - 0x460];
    int unknown464;                                     // +0x464
    unsigned char unobserved468[0x4b8 - 0x468];
    Character* unknown4b8;                              // +0x4b8, the character that targets this one
    unsigned char unobserved4bc[0x4e8 - 0x4bc];
    AIController* ai;                                   // +0x4e8
    int behavior;                                       // +0x4ec
    unsigned char unobserved4f0[0x560 - 0x4f0];
    Vehicle* lastHitVehicle;                            // +0x560
    unsigned char unobserved564[0x574 - 0x564];
    int maxHealth;                                      // +0x574
    int health;                                         // +0x578
    unsigned char unobserved57c[0x584 - 0x57c];
    int unknown584;                                     // +0x584
    int unknown588;                                     // +0x588
    unsigned char unobserved58c[0x594 - 0x58c];
    int unknown594;                                     // +0x594
    int faction;                                        // +0x598
    unsigned char unobserved59c[0x5a6 - 0x59c];
    bool unknown5a6;                                    // +0x5a6
    unsigned char unobserved5a7[0x5ac - 0x5a7];
    int unknown5ac;                                     // +0x5ac
    unsigned char unobserved5b0[0x5bc - 0x5b0];
    int unknown5bc;                                     // +0x5bc
    unsigned char unobserved5c0[0x5d8 - 0x5c0];
    int unknown5d8;                                     // +0x5d8
    unsigned char unobserved5dc[0x5f0 - 0x5dc];
    Transformation transformation;                      // +0x5f0
};

class IMapTrackable {
public:
    virtual int getMarkerType() = 0;
};

class Player : public IMapTrackable, public Character {
public:
    static Player* s_player;
    void _SetTarget(LevelObject* target, bool force);
};

struct PlayerTarget {
    unsigned char unobserved0[0x650];
    LevelObject* target;            // +0x650
};

// ---------------------------------------------------------------------------
// NPC.

class NPC : public Character {
public:
    // Declared first: the key function, so this file emits _ZTV3NPC as retail does.
    virtual ISceneNode* grabSceneNode(int id, void*** parameters);
    virtual void clean();
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int id, ISceneNode* node, int count, void** parameters);
    virtual ~NPC();
    virtual void WarmUp();
    virtual void OnDespawn();
    virtual void Update(int elapsed);
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual int applyDamage(int damage, int type, LevelObject* source);
    virtual void debug(glitch::video::IVideoDriver* driver);
    virtual bool hasMeleeToken() const;
    virtual void die(bool, bool);
    virtual void onEvent(const IEvent* event, const EventManager* manager);
    // Header-inline: retail binds it WEAK, emitted with this file's vtable.
    virtual bool isTargetable()
    {
        if (isDead())
            return false;
        if (!GameObjectManager::isCritter(this) && animator.isCurrentMainAnimation(72))
            return false;
        return (flags4 & 4) != 0;
    }

    NPC();
    void Load(const Structs::NPC& data);
    void attachWeaponToHand(ISceneNode* hand, ISceneNode* model);
    void tagForKill(bool tagged);
    void equipWeapon();
    void notifyAttacked(LevelObject* attacker);
    void notifyTargeted(bool targeted, Character* character);
    void UpdateCarPosIfUnderWheel();
    LevelObject* getAttacker() const { return attacker; }
    static bool requestToken(const NPC* npc, bool renew);

    // Only the token owner may attack the player in melee.
    static const NPC* s_currentTokenOwner;
    static unsigned int s_tokenTimer;

    float guardRadius;                                  // +0x63c
    float guardRange;                                   // +0x640
    float guardAngle;                                   // +0x644
    unsigned char unobserved648[0x64c - 0x648];
    LevelObject* attacker;                              // +0x64c
    unsigned char unobserved650[0x6b0 - 0x650];
    Weapon* weapon;                                     // +0x6b0
    int weaponType;                                     // +0x6b4
    int weaponType6b8;                                  // +0x6b8
    int unknown6bc;                                     // +0x6bc
    int unknown6c0;                                     // +0x6c0
    int unknown6c4;                                     // +0x6c4
    int unknown6c8;                                     // +0x6c8
    int unknown6cc;                                     // +0x6cc
    int unknown6d0;                                     // +0x6d0
    float attackRange;                                  // +0x6d4, multiplies the weapon range
    int unknown6d8;                                     // +0x6d8
    unsigned char unobserved6dc[0x6e0 - 0x6dc];
    int pendingAnimation;                               // +0x6e0
    unsigned char unobserved6e4[0x6f4 - 0x6e4];
    ISceneNode* leftHand;                               // +0x6f4, secondary weapon hand
    ISceneNode* rightHand;                              // +0x6f8, main weapon hand
    unsigned int state;                                 // +0x6fc, bit 21 = tagged for kill
    int cash;                                           // +0x700
    int unknown704;                                     // +0x704
    bool unknown708;                                    // +0x708
    unsigned char unobserved709[3];
    int soundId;                                        // +0x70c
    int soundHandle;                                    // +0x710
};

// ---------------------------------------------------------------------------
// Definitions, in retail address order.

// Frees the two animation objects setupSceneNode stored, unless +0xc8 returns an object.
void NpcUnsetupSceneNode(int, ISceneNode* node, int, void** parameters)
{
    AnimationObject* first = static_cast<AnimationObject*>(parameters[5]);
    AnimationObject* second = static_cast<AnimationObject*>(parameters[6]);
    if (node->getUnknown50() == 0) {
        delete second;
        delete first;
    }
}

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    bool manage(int poolID, LevelObject* owner, int category);
};

void NPC::attachWeaponToHand(ISceneNode* hand, ISceneNode* model)
{
    if (hand) {
        hand->removeAll();
        if (model) {
            hand->addChild(model);
            hand->setVisible(true);
            model->setVisible(true);
        }
    }
}

void NPC::tagForKill(bool tagged)
{
    if (tagged) {
        state |= 0x200000u;
        flags4 |= 4;
        CHudManager::displayOnMinimap(this, true, true);
        showHighlight(0);
    } else {
        state &= ~0x200000u;
        CHudManager::displayOnMinimap(this, false, true);
        showHighlight(-1);
    }
}

void NPC::enable()
{
    Character::enable();
    alerted = false;
    unknown45f = true;
    unknown5ac = 0;
    unknown5a6 = false;
    state = 0;
    health = maxHealth;
    setWeapon(weaponType);
}

void NPC::OnDespawn()
{
    if (weapon)
        GameObjectManager::s_gom->RemoveAndDestroy(reinterpret_cast<LevelObject*>(weapon));
    weapon = 0;
    Character::OnDespawn();
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        if (LevelObject::s_type[object->objectType] == 8) {
            TypeEightObject* other = reinterpret_cast<TypeEightObject*>(object);
            if (this == other->owner)
                other->owner = 0;
        }
        if (LevelObject::s_type[object->objectType] == 11) {
            Player* player = static_cast<Player*>(object);
            reinterpret_cast<PlayerTarget*>(player)->target = 0;
            player->_SetTarget(0, true);
        }
    }
    Player* player = Player::s_player;
    PlayerTarget* targeting = reinterpret_cast<PlayerTarget*>(player);
    if (this == targeting->target) {
        targeting->target = 0;
        player->_SetTarget(0, true);
    }
    if (soundId >= 0) {
        SoundManager::getInstance()->stop(soundId, soundHandle, 2000.0f);
        soundId = -1;
        soundHandle = -1;
    }
}

void NPC::disable()
{
    if (!isEnabled())
        return;
    if (state & 0x200000) {
        tagForKill(false);
        ScriptManager::getInstance()->taggedKilled();
    }
    Character::disable();
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        if (LevelObject::s_type[object->objectType] == 8) {
            TypeEightObject* other = reinterpret_cast<TypeEightObject*>(object);
            if (this == other->owner)
                other->owner = 0;
        } else if (object->unknown1c && GameObjectManager::isVehicle(object)
                   && reinterpret_cast<VehicleDriver*>(object)->driver == this) {
            static_cast<Vehicle*>(object)->setDriver(0);
        }
    }
    Player* player = Player::s_player;
    PlayerTarget* targeting = reinterpret_cast<PlayerTarget*>(player);
    if (targeting->target == this) {
        targeting->target = 0;
        player->_SetTarget(0, true);
    }
}

void NPC::equipWeapon()
{
    GameObjectManager::s_gom->RemoveAndDestroy(reinterpret_cast<LevelObject*>(weapon));
    weapon = WeaponManager::createWeapon(weaponType);

    ISceneNode* secondaryModel = 0;
    ISceneNode* mainModel = 0;
    if (weapon->getWeaponType() != 1) {
        mainModel = weapon->sceneNode;
        if (weapon->isDouble())
            secondaryModel = weapon->secondarySceneNode;
    }
    attachWeaponToHand(leftHand, secondaryModel);
    attachWeaponToHand(rightHand, mainModel);
    AnimationManager::getInstance()->getCombatAnimList(*this, *weapon);
}

// The NPC clears a pending kill tag and re-arms unless it is a critter. If drops are allowed and it
// is not protected, it drops its weapon (when flagged droppable) and its cash.
void NPC::die(bool instant, bool drop)
{
    Character::die(instant, drop);
    if (state & 0x200000) {
        tagForKill(false);
        ScriptManager::getInstance()->taggedKilled();
    }
    if (!GameObjectManager::isCritter(this))
        equipWeapon();
    if (drop && !StoryManager::getInstance()->isProtected(this)) {
        const bool dropsWeapon = weapon && (reinterpret_cast<LevelObject*>(weapon)->flags4 & 8);
        if (dropsWeapon) {
            Item::drop(reinterpret_cast<LevelObject*>(weapon)->GetMetatype(), GetPosition(), 0, true);
            GameObjectManager::s_gom->RemoveAndDestroy(reinterpret_cast<LevelObject*>(weapon));
            weapon = 0;
        }
        if (cash > 0) {
            if (isUnderVehicle())
                Item::drop(33, GetPosition(), cash, true);
            else
                Item::drop(32, GetPosition(), cash, true);
        }
    }
}

// An attack on a friendly NPC within range alerts this one, which adopts the attacker. Its type
// is 19, the id of EvNPCAttacked.
// Inferred: an object of the whole function whose destructor does nothing. It leaves no code, but
// it separates the call of the base class from the return, as retail's register choice shows.
struct DebugScope {
    ~DebugScope() {}
};

// Debug overlays: the attack ranges and the guard zone with its view cone.
void NPC::debug(glitch::video::IVideoDriver* driver)
{
    DebugScope scope;
    if (gDebugNPCAttackRange) {
        GS3DStuff::drawCircle(GetPosition(), 300.0f, 360, glitch::video::SColor(255, 255, 255, 255));
        if (getWeapon()) {
            GS3DStuff::drawCircle(GetPosition(), getWeapon()->getRange() * attackRange, 360,
                                  glitch::video::SColor(255, 255, 0, 0));
            GS3DStuff::drawCircle(GetPosition(), getWeapon()->getRange(), 360,
                                  glitch::video::SColor(255, 255, 0, 0));
        }
    }
    if (gDebugGuard && guardRadius > 0.0f && !isDead()) {
        {
            Vector3 center = getGuardZoneCenter();
            center.Z += 100.0f;
            GS3DStuff::drawCircle(center, guardRadius, 360, glitch::video::SColor(255, 255, 255, 255));
            Vector3 edge = center - glitch::core::quaternion(transformation.GetRotation())
                * Vector3(0.0f, guardRadius, 0.0f);
            GS3DStuff::draw3DLineBuffered(center, edge, glitch::video::SColor(255, 255, 255, 255));
        }
        {
            glitch::video::SColor color(255, 255, 255, 255);
            if (attacker) {
                color.g = 0;
                color.r = 0;
            }
            Vector3 position = GetPosition();
            position.Z += 100.0f;
            const Vector3& front = GetFront();
            float range = getWeapon()->getRange();
            Vector3 end(position.X + front.X * range, position.Y + front.Y * range, position.Z);
            Vector3 side = end;
            side.rotateXYBy(guardAngle, position);
            GS3DStuff::draw3DLineBuffered(position, side, color);
            Vector3 otherSide = end;
            otherSide.rotateXYBy(-guardAngle, position);
            GS3DStuff::draw3DLineBuffered(position, otherSide, color);
            GS3DStuff::drawCircle(GetPosition(), guardRange, 360, color);
        }
    }
    Character::debug(driver);
}

void NPC::onEvent(const IEvent* event, const EventManager*)
{
    if (!(flags4 & 1))
        return;
    if (!isVisible()) {
        if (!isInAVehicle())
            return;
    }
    if (event->getEventID() != 19)
        return;
    if (!FactionsManager::getInstance()->isActive(faction))
        return;
    if (alerted)
        return;
    NPC* sender = static_cast<const EvNPCAttacked*>(event)->getNPC();
    int range = isInAVehicle() ? 2000 : 1000;
    if (!FactionsManager::getInstance()->isFriendly(faction, sender->faction))
        return;
    if (!sender->attacker)
        return;
    Vector3 offset = GetPosition() - sender->GetPosition();
    if ((float)(range * range) >= offset.getLengthSQ()) {
        alerted = true;
        attacker = sender->attacker;
    }
}

void NPC::notifyAttacked(LevelObject* source)
{
    if (source) {
        attacker = source;
        if (!GameObjectManager::isCritter(this))
            EventManager::s_eventManager->raise(EvNPCAttacked(this));
    }
}

void NPC::notifyTargeted(bool targeted, Character* character)
{
    Application::GetInstance();
    if (targeted) {
        if (WeaponManager::isMeleeWeapon(character->getWeapon()->getWeaponType()))
            return;
        if (Player::s_player == character) {
            if (GameObjectManager::isCop(this))
                WantedLevelManager::getInstance()->incrementMayhemPoints(0);
        }
        if (!unknown4b8)
            playSFX(5);
        unknown4b8 = character;
    } else {
        unknown4b8 = 0;
    }
}

int NPC::applyDamage(int damage, int type, LevelObject* source)
{
    if (source && GameObjectManager::isCharacter(source)
        && FactionsManager::getInstance()->isFriendly(faction, static_cast<NPC*>(source)->faction))
        return 0;
    int result = Character::applyDamage(damage, type, source);
    // __builtin_expect reproduces the retail block order (the notify path falls through).
    if (__builtin_expect(unknown1c == 0, 0)) {
        if (health <= 0 && source == Player::s_player) {
            if (GameObjectManager::isCop(this))
                WantedLevelManager::getInstance()->incrementMayhemPoints(9);
            else if (!GameObjectManager::isCritter(this))
                WantedLevelManager::getInstance()->incrementMayhemPoints(8);
        } else if (GameObjectManager::isCop(this) && source == Player::s_player) {
            WantedLevelManager::getInstance()->incrementMayhemPoints(4);
        }
    }
    notifyAttacked(source);
    return result;
}

void NPC::Update(int elapsed)
{
    Character::Update(elapsed);
    if (!animator.isCurrentMainAnimation(-1) && sceneNode && (sceneNode->flags & 1)) {
        bool finished = animator.updateAnimation(elapsed);
        if (finished && pendingAnimation != -1) {
            setAnimation(pendingAnimation, 1.0f, true, 7, 125, 0);
            pendingAnimation = -1;
        }
    }
    if (soundId >= 0) {
        if (SoundManager::getInstance()->isSoundPlaying(soundId, soundHandle)) {
            SoundManager::getInstance()->setSourcePos(soundId, soundHandle, GetPosition());
        } else {
            soundId = -1;
            soundHandle = -1;
        }
    }
    updatePhysic(elapsed);
}

void NPC::UpdateCarPosIfUnderWheel()
{
    if (lastHitVehicle) {
        glitch::core::aabbox3d<float> bounds = getSkinMesh()->getTransformedBoundingBox();
        lastHitVehicle->adjustPosForSquishedPedestrian(bounds);
    }
}

// Gives up the melee token, stops listening for event 19, restores the default weapon type
// and destroys the current weapon when its scene node is visible. The second weapon test probably
// comes from a release macro: it leaves no instruction, but it decides the block order.
void NPC::clean()
{
    if (s_currentTokenOwner == this)
        s_currentTokenOwner = 0;
    Character::clean();
    state = 0;
    EventManager::s_eventManager->detach(19, this);
    state &= 0xffe0ffff;
    weaponType = weaponType6b8;
    if (weapon && weapon->sceneNode && (weapon->sceneNode->flags & 1)) {
        if (weapon) {
            GameObjectManager::s_gom->RemoveAndDestroy(reinterpret_cast<LevelObject*>(weapon));
            weapon = 0;
        }
    }
}

void NPC::init()
{
    Character::init();
    if (sceneNode) {
        std::vector<ISceneNode*, glitch::core::SAllocator<ISceneNode*, glitch::memory::EMH_DEFAULT> > nodes;
        sceneNode->getSceneNodesFromType(glitch::scene::ESNT_DAE_SKIN, nodes);
        for (int i = 0; (unsigned int)i < nodes.size(); ++i)
            nodes[i]->setCullingDistance(150);
    }
    setWeapon(weaponType);
    if ((flags4 & 1u) || (flags4 & 128u))
        initPhysic();
    if (sceneNode && getBody()
        && sceneNode->getParent()
            != reinterpret_cast<ApplicationScene*>(Application::GetInstance())->sceneOwner->holder->root)
        reparentToWorld();
    setAnimation2(83, 1.0f, false, 6, 125, 0);
    setAnimation2(91, 1.0f, false, 6, 125, 0);
    unknown4b8 = 0;
    lastHitVehicle = 0;
    unknown584 = 0;
    state = 0;
    EventManager::s_eventManager->attach(19, this);
    state &= 0xffe0ffff;
}

void NPC::WarmUp()
{
    LevelObject::WarmUp();
    if (s_nodePoolID[objectType] != 0xff) {
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        manager->manage(s_nodePoolID[objectType], this, 9);
    }
}

void NPC::Load(const Structs::NPC& data)
{
    Character::Load(data, 0);
    unknown704 = data.unknown40;
    behavior = data.behavior;
    ai->setBehavior(BehaviorManager::getInstance()->getBehavior(behavior));
    health = maxHealth = data.health;
    unknown588 = data.unknown6c;
    weaponType6b8 = weaponType = data.unknowna4;
    unknown6c4 = data.unknown68;
    unknown6bc = data.unknown4c;
    unknown6c0 = data.unknown50;
    unknown6c8 = data.unknown7c;
    unknown6cc = data.unknown60;
    unknown6d0 = data.unknown90;
    attackRange = data.attackRange;
    unknown6d8 = 0;
    cash = data.unknown54;
    faction = data.unknown64;
    unknown5d8 = data.unknowna0;
    unknown594 = data.unknown5c;
    unknown464 = data.unknown98;
    animationSetId = data.animationSet;
    animator.animationSet = AnimationManager::getInstance()->getAnimationSet(animationSetId);
    guardRadius = data.guardRadius;
    guardRange = data.guardRange;
    guardAngle = data.guardAngle;
    unknown5bc = data.unknown94;
    if (__builtin_expect(LevelObject::s_nodePoolID[objectType] == 255, 0)) {
        bindAnimation(animationInfo, 0, true);
        leftHand = sceneNode->getSceneNodeFromUID("l_h_weapon-node");
        rightHand = sceneNode->getSceneNodeFromUID("r_h_weapon-node");
        GS3DStuff::SetColor(sceneNode, glitch::video::SColor(255, 63, 63, 63), GS3DStuff::Color3);
    }
    loadAnimationSet(data.animationSet);
}

SceneNodeCleanup NPC::setupSceneNode(int id, ISceneNode* node, int count, void** parameters)
{
    LevelObject::setupSceneNode(id, node, count, parameters);
    CharacterAnimator::AnimationInfo animation;
    bindAnimation(animation, node, false);
    GS3DStuff::SetColor(node, glitch::video::SColor(255, 63, 63, 63), GS3DStuff::Color3);
    parameters[0] = animation.unknown0;
    parameters[1] = animation.unknown4;
    parameters[2] = animation.shadowNode;
    parameters[3] = animation.unknownC;
    parameters[5] = animation.leftHand;
    parameters[6] = animation.rightHand;
    parameters[7] = node->getSceneNodeFromUID("l_h_weapon-node");
    parameters[8] = node->getSceneNodeFromUID("r_h_weapon-node");
    return NpcUnsetupSceneNode;
}

void NPC::dropSceneNode()
{
    sceneNode->addChild(animationInfo.shadowNode);
    LevelObject::dropSceneNode();
    animationInfo.unknown0 = 0;
    animationInfo.unknown4 = 0;
    if (animationInfo.shadowNode)
        animationInfo.shadowNode->setVisible(false);
    animationInfo.shadowNode = 0;
    animationInfo.unknownC = 0;
    animationInfo.leftHand = 0;
    animationInfo.rightHand = 0;
    rightHand = 0;
    leftHand = 0;
}

ISceneNode* NPC::grabSceneNode(int, void***)
{
    void** parameters;
    ISceneNode* node = LevelObject::grabSceneNode(9, &parameters);
    animationInfo.unknown0 = parameters[0];
    animationInfo.unknown4 = parameters[1];
    animationInfo.shadowNode = static_cast<ISceneNode*>(parameters[2]);
    animationInfo.unknownC = parameters[3];
    animationInfo.leftHand = static_cast<ISceneNode*>(parameters[5]);
    animationInfo.rightHand = static_cast<ISceneNode*>(parameters[6]);
    animationInfo.shadowNode->setVisible(true);
    leftHand = static_cast<ISceneNode*>(parameters[7]);
    rightHand = static_cast<ISceneNode*>(parameters[8]);
    reinterpret_cast<ApplicationScene*>(Application::GetInstance())->sceneOwner->holder->root->addChild(animationInfo.shadowNode);
    return node;
}

NPC::~NPC()
{
    if (weapon)
        GameObjectManager::s_gom->RemoveAndDestroy(reinterpret_cast<LevelObject*>(weapon));
    weapon = 0;
    NPC::clean();
}

NPC::NPC()
{
    state = 0;
    unknown708 = false;
    soundId = -1;
    soundHandle = -1;
}

// Grants the melee token to npc unless its current owner is a live, enabled NPC that also
// targets the player and is at least as close to it. The owner loses the token when it has not
// renewed it for three seconds.
bool NPC::requestToken(const NPC* npc, bool renew)
{
    unsigned int now = reinterpret_cast<ApplicationScene*>(Application::GetInstance())->sceneOwner->clock->getTime();
    if (s_currentTokenOwner == npc) {
        if (renew) {
            s_tokenTimer = now;
        } else if (now >= s_tokenTimer + 3000) {
            s_currentTokenOwner = 0;
            return false;
        }
        return true;
    }
    if (gDebugNPCToken && s_currentTokenOwner) {
        s_currentTokenOwner->isKnockedOut();
        if (gDebugNPCToken)
            s_currentTokenOwner->isDead();
    }
    if (!s_currentTokenOwner || s_currentTokenOwner->unknown5ac || s_currentTokenOwner->isKnockedOut()
        || !(s_currentTokenOwner->flags4 & 2) || s_currentTokenOwner->isDead()
        || s_currentTokenOwner->getAttacker() != Player::s_player
        || s_currentTokenOwner->GetPosition().getDistanceFromSQ(s_currentTokenOwner->attacker->GetPosition())
            > npc->GetPosition().getDistanceFromSQ(s_currentTokenOwner->attacker->GetPosition())) {
        s_currentTokenOwner = npc;
        s_tokenTimer = now;
        return true;
    }
    return false;
}

bool NPC::hasMeleeToken() const
{
    if (attacker && attacker == Player::s_player)
        return requestToken(this, unknown430);
    return true;
}

bool gDebugNPCToken;
const NPC* NPC::s_currentTokenOwner;
unsigned int NPC::s_tokenTimer;
