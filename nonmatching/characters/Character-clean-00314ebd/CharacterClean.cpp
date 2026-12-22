// Character::clean(), Miami reconstruction from retail assembly.
// WCH (gangstar-wch 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/characters/Character.cpp)
// clears the flags (keeping bit 4), the turn state, the physics, the vehicle, the target and the
// blood puddle. Miami also detaches the event receiver, leaves its vehicle when it is a passenger,
// stops particles, and resets the follow path, the prop, the fire objects, the combat animation
// list and two 32-byte state blocks. Partial ABI view; unnamed members are named by offset.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    T X, Y, Z;
};
}
namespace scene {
class ISceneNode;
}
}

class IEventReceiver;
class Character;
class LevelObject;

class EventManager {
public:
    void detach(int event, IEventReceiver* receiver);
    static EventManager* s_eventManager;
};

class Vehicle {
public:
    void removePassenger(Character* passenger);
};

class AnimationManager {
public:
    static AnimationManager* getInstance();
    void resetCombatAnimList(Character& character) const;
};

class GameObjectManager {
public:
    static bool isCritter(LevelObject* object);
};

class FireObject {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17();
    virtual void setVisible(bool visible); // slot 18 (+72)
};

struct Follower {
    unsigned char unobserved0[276];
    Character* leader; // 276
};

struct LinkedState {
    unsigned char unobserved0[20];
    bool active; // 20
};

struct LinkedData {
    unsigned char unobserved0[144];
    LinkedState* state; // 144
};

struct Linked {
    unsigned char unobserved0[12];
    LinkedData* data; // 12
};

struct ResetSlot {
    void reset()
    {
        value8 = -1;
        flag0 = false;
        scale = 1.0f;
        flag1 = false;
        flag2 = false;
        value4 = 0;
        value12 = 125;
        value20 = -1;
        value24 = -1;
        value28 = 0;
    }

    bool flag0;   // 0
    bool flag1;   // 1
    bool flag2;   // 2
    int value4;   // 4
    int value8;   // 8
    int value12;  // 12
    float scale;  // 16
    int value20;  // 20
    int value24;  // 24
    int value28;  // 28
};

class LevelObject {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7(int value); // +28
    virtual void slot8();
    virtual void slot9(int value); // +36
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
    virtual void slot62(int handle); // +248
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual bool isPassengerSlot(); // +268
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual void slot77();
    virtual void slot78();
    virtual void slot79();
    virtual void slot80();
    virtual void slot81();
    virtual void slot82();
    virtual void slot83();
    virtual void slot84();
    virtual void slot85();
    virtual void slot86();
    virtual void slot87();
    virtual void slot88();
    virtual void slot89();
    virtual void slot90();
    virtual void slot91();
    virtual void slot92();
    virtual void slot93();
    virtual void slot94();
    virtual void slot95();
    virtual void slot96();
    virtual void slot97();
    virtual void slot98(int animation, float speed, bool flag, int layer, int priority, int extra); // +392
};

class Character : public LevelObject {
public:
    void clean();

    void cleanPhysic();
    void removeBloodPuddle();
    static void stopParticlesFX(glitch::scene::ISceneNode* node);
    void clearFollowPath();
    void detachProp();
    void freeFireObjects();

    unsigned short flags; // 4
    unsigned char unobserved6[798];
    ResetSlot slotA; // 804
    ResetSlot slotB; // 836
    unsigned char unobserved868[108];
    unsigned char eventReceiver[4]; // 976 IEventReceiver base
    bool b980; // 980
    unsigned char unobserved981[2];
    bool b983; // 983
    bool b984; // 984
    bool b985; // 985
    unsigned char unobserved986[2];
    int i988; // 988
    int i992; // 992
    float f996; // 996
    unsigned char unobserved1000[68];
    Linked* p1068; // 1068
    unsigned char unobserved1072[33];
    bool b1105; // 1105
    unsigned char unobserved1106[1];
    bool b1107; // 1107
    bool b1108; // 1108
    unsigned char unobserved1109[11];
    int i1120; // 1120
    unsigned char unobserved1124[4];
    float f1128; // 1128
    float f1132; // 1132
    float f1136; // 1136
    unsigned char unobserved1140[4];
    float f1144; // 1144
    unsigned char unobserved1148[1];
    bool b1149; // 1149
    unsigned char unobserved1150[6];
    int i1156; // 1156
    unsigned char unobserved1160[32];
    bool b1192; // 1192
    bool b1193; // 1193
    unsigned char unobserved1194[10];
    int i1204; // 1204
    unsigned char unobserved1208[12];
    FireObject* fireObject; // 1220
    glitch::scene::ISceneNode* particles0; // 1224
    glitch::scene::ISceneNode* particles1; // 1228
    unsigned char unobserved1232[16];
    int i1248; // 1248
    Follower* follower; // 1252
    unsigned char unobserved1256[112];
    Vehicle* vehicle; // 1368
    unsigned char unobserved1372[40];
    unsigned int stateFlags; // 1412
    unsigned char unobserved1416[72];
    void* prop; // 1488
    unsigned char unobserved1492[120];
    Character* target; // 1612
    unsigned char unobserved1616[4];
    glitch::core::vector3d<float> turnDirection; // 1620
    unsigned char unobserved1632[4];
    bool turning; // 1636
    unsigned char unobserved1637[11];
    int i1648; // 1648
    unsigned char unobserved1652[55];
    bool b1707; // 1707
    unsigned char unobserved1708[44];
    int i1752; // 1752
};

void Character::clean()
{
    EventManager* eventManager = EventManager::s_eventManager;
    IEventReceiver* receiver = reinterpret_cast<IEventReceiver*>(eventReceiver);
    eventManager->detach(22, receiver);
    eventManager->detach(21, receiver);

    if (vehicle && (stateFlags & 0x2000000) && isPassengerSlot()) {
        vehicle->removePassenger(this);
        stateFlags &= ~0x2000000u;
    }

    const bool keep4 = flags & 4;
    const bool keep256 = flags & 0x100;
    flags = 0;
    if (keep4)
        flags |= 4;
    else
        flags &= ~4u;
    if (keep256)
        flags |= 0x100;
    else
        flags &= ~0x100u;

    turnDirection.X = 0.0f;
    turnDirection.Y = 0.0f;
    turnDirection.Z = 0.0f;
    turning = false;
    cleanPhysic();
    vehicle = 0;
    target = 0;
    removeBloodPuddle();

    stopParticlesFX(particles0);
    stopParticlesFX(particles1);
    f1128 = 0.0f;
    f1132 = 0.0f;
    f1136 = 0.0f;
    f1144 = 0.0f;
    slot7(0);
    slot9(0);
    clearFollowPath();

    if (follower) {
        follower->leader = 0;
        follower = 0;
    }
    if (prop)
        detachProp();
    i1248 = 0;
    if (fireObject) {
        fireObject->setVisible(false);
        freeFireObjects();
    }

    b1192 = false;
    b1193 = false;
    i1120 = 0;
    slotA.reset();
    slotB.reset();

    if (!GameObjectManager::isCritter(this))
        AnimationManager::getInstance()->resetCombatAnimList(*this);
    slot98(83, 1.0f, false, 6, 125, 0);
    slot98(91, 1.0f, false, 6, 125, 0);

    b1149 = false;
    i1648 = 0;
    i1752 = 0;
    b1107 = false;
    b1105 = false;
    if (b980 && p1068)
        p1068->data->state->active = false;
    b980 = false;
    b983 = true;
    b984 = false;
    b985 = false;
    i988 = 4;
    i992 = -1;
    f996 = 0.0f;
    p1068 = 0;
    i1156 = 0;
    b1108 = true;
    if (i1204 >= 0) {
        slot62(i1204);
        i1204 = -1;
    }
    b1707 = false;
}
