// Character::init: reset the character's per-spawn state.
// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI view only; field names are provisional.

class Character;
class Behavior;

class IEventReceiver {
public:
    virtual void eventReceiverKeyFunction();
};

class EventManager {
public:
    void attach(int event, IEventReceiver* receiver);

    static EventManager* s_eventManager;
};

class BehaviorManager {
public:
    static BehaviorManager* getInstance();
    const Behavior* getBehavior(int id) const;
};

class AIController {
public:
    void setBehavior(const Behavior* behavior);
    void reset();
};

class AnimationManager {
public:
    struct Clip;
    static AnimationManager* getInstance();
    void resetCombatAnimList(Character& character) const;
};

struct BurnState {
    unsigned char unknown0[20];
    bool active;                    // +20
};

struct BurnNode {
    unsigned char unknown0[144];
    BurnState* state;               // +144
};

struct BurnEffect {
    unsigned char unknown0[12];
    BurnNode* node;                 // +12
};

struct AnimationSlot {
    bool unknown0;
    bool unknown1;
    bool unknown2;
    int unknown4;
    int clip;                       // +8
    int blendTime;                  // +12
    float speed;                    // +16
    int unknown20;
    int unknown24;
    int unknown28;

    void reset()
    {
        clip = -1;
        unknown0 = false;
        speed = 1.0f;
        unknown1 = false;
        unknown2 = false;
        unknown4 = 0;
        blendTime = 125;
        unknown20 = -1;
        unknown24 = -1;
        unknown28 = 0;
    }
};

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();

class LevelObject {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3) UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) 
    virtual void aiSetDestination(LevelObject* destination); // +28
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11) UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15) 
    UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17) UNOBSERVED_SLOT(18) UNOBSERVED_SLOT(19) UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22) UNOBSERVED_SLOT(23) 
    UNOBSERVED_SLOT(24) UNOBSERVED_SLOT(25) UNOBSERVED_SLOT(26) UNOBSERVED_SLOT(27) UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(29) UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31) 
    UNOBSERVED_SLOT(32) UNOBSERVED_SLOT(33) UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(35) UNOBSERVED_SLOT(36) UNOBSERVED_SLOT(37) UNOBSERVED_SLOT(38) UNOBSERVED_SLOT(39) 
    UNOBSERVED_SLOT(40) UNOBSERVED_SLOT(41) UNOBSERVED_SLOT(42) UNOBSERVED_SLOT(43) UNOBSERVED_SLOT(44) UNOBSERVED_SLOT(45) UNOBSERVED_SLOT(46) UNOBSERVED_SLOT(47) 
    UNOBSERVED_SLOT(48) UNOBSERVED_SLOT(49) UNOBSERVED_SLOT(50) UNOBSERVED_SLOT(51) UNOBSERVED_SLOT(52) UNOBSERVED_SLOT(53) UNOBSERVED_SLOT(54) UNOBSERVED_SLOT(55) 
    UNOBSERVED_SLOT(56) UNOBSERVED_SLOT(57) UNOBSERVED_SLOT(58) UNOBSERVED_SLOT(59) UNOBSERVED_SLOT(60) UNOBSERVED_SLOT(61) UNOBSERVED_SLOT(62) UNOBSERVED_SLOT(63) 
    UNOBSERVED_SLOT(64) UNOBSERVED_SLOT(65) UNOBSERVED_SLOT(66) UNOBSERVED_SLOT(67) UNOBSERVED_SLOT(68) UNOBSERVED_SLOT(69) UNOBSERVED_SLOT(70) UNOBSERVED_SLOT(71) 
    UNOBSERVED_SLOT(72) UNOBSERVED_SLOT(73) UNOBSERVED_SLOT(74) UNOBSERVED_SLOT(75) UNOBSERVED_SLOT(76) UNOBSERVED_SLOT(77) UNOBSERVED_SLOT(78) UNOBSERVED_SLOT(79) 
    UNOBSERVED_SLOT(80) UNOBSERVED_SLOT(81) UNOBSERVED_SLOT(82) UNOBSERVED_SLOT(83) UNOBSERVED_SLOT(84) UNOBSERVED_SLOT(85) UNOBSERVED_SLOT(86) UNOBSERVED_SLOT(87) 
    UNOBSERVED_SLOT(88) UNOBSERVED_SLOT(89) UNOBSERVED_SLOT(90) UNOBSERVED_SLOT(91) UNOBSERVED_SLOT(92) UNOBSERVED_SLOT(93) UNOBSERVED_SLOT(94) UNOBSERVED_SLOT(95) 
    UNOBSERVED_SLOT(96) UNOBSERVED_SLOT(97) 
    virtual bool setAnimation2(int id, float speed, bool loop, int layer, int blendTime,
        bool (*callback)(Character*, AnimationManager::Clip)); // +392

    unsigned short objectFlags;     // +4
    unsigned char unknown6[2];
    unsigned char unknown8[804 - 8];
    AnimationSlot animationSlots[2]; // +804
    unsigned char unknown868[976 - 868];
};

#undef UNOBSERVED_SLOT

class GameObjectManager {
public:
    static bool isCritter(LevelObject* object);
};

class Character : public LevelObject, public IEventReceiver {
public:
    void init();
    void removeMainAnimation(int layer);
    void loadFireObjects(const char* file);
    void removeBloodPuddle();

    bool unknown980; // +980
    unsigned char gap981[2];
    bool unknown983; // +983
    bool unknown984; // +984
    bool unknown985; // +985
    unsigned char gap986[2];
    int unknown988; // +988
    int unknown992; // +992
    float unknown996; // +996
    unsigned char gap1000[68];
    BurnEffect* burnEffect; // +1068
    bool unknown1072; // +1072
    unsigned char gap1073[3];
    int unknown1076; // +1076
    int unknown1080; // +1080
    int unknown1084; // +1084
    int unknown1088; // +1088
    unsigned char gap1092[12];
    bool unknown1104; // +1104
    bool unknown1105; // +1105
    bool unknown1106; // +1106
    bool unknown1107; // +1107
    bool unknown1108; // +1108
    unsigned char gap1109[9];
    bool unknown1118; // +1118
    bool unknown1119; // +1119
    int unknown1120; // +1120
    unsigned char gap1124[24];
    bool unknown1148; // +1148
    unsigned char gap1149[11];
    float unknown1160; // +1160
    int unknown1164; // +1164
    unsigned char gap1168[8];
    int unknown1176; // +1176
    int unknown1180; // +1180
    bool unknown1184; // +1184
    bool unknown1185; // +1185
    unsigned char gap1186[2];
    int unknown1188; // +1188
    unsigned char gap1192[64];
    AIController* aiController; // +1256
    int behaviorId; // +1260
    unsigned char gap1264[116];
    int unknown1380; // +1380
    unsigned char gap1384[12];
    int unknown1396; // +1396
    int unknown1400; // +1400
    unsigned char gap1404[8];
    int unknown1412; // +1412
    unsigned char gap1416[28];
    bool unknown1444; // +1444
    bool unknown1445; // +1445
    bool unknown1446; // +1446
    bool unknown1447; // +1447
    bool unknown1448; // +1448
    bool unknown1449; // +1449
    unsigned char gap1450[2];
    int unknown1452; // +1452
    unsigned char gap1456[36];
    bool unknown1492; // +1492
    bool unknown1493; // +1493
    unsigned char gap1494[6];
    int* unknown1500; // +1500
    unsigned char gap1504[104];
    bool unknown1608; // +1608
    unsigned char gap1609[39];
    int unknown1648; // +1648
    unsigned char gap1652[3];
    bool unknown1655; // +1655
    unsigned char gap1656[12];
    int unknown1668; // +1668
    int unknown1672; // +1672
    int unknown1676; // +1676
    int unknown1680; // +1680
    unsigned char gap1684[23];
    bool unknown1707; // +1707
    unsigned char gap1708[44];
    int unknown1752; // +1752
    unsigned char gap1756[4];
};

void Character::init()
{
    EventManager* events = EventManager::s_eventManager;
    events->attach(22, this);
    events->attach(21, this);
    removeMainAnimation(0);
    unknown1452 = 0;
    unknown1400 = unknown1396;
    objectFlags &= ~0x10;
    unknown1412 = 0;
    unknown1148 = false;
    unknown1444 = false;
    unknown1445 = false;
    unknown1105 = false;
    unknown1119 = true;
    unknown1449 = false;
    unknown1106 = false;
    unknown1104 = false;
    unknown1608 = false;
    unknown1668 = 0;
    unknown1672 = 0;
    unknown1676 = 0;
    unknown1680 = 0;
    unknown1655 = false;
    unknown1446 = false;
    unknown1447 = false;
    unknown1448 = false;
    unknown1072 = false;
    unknown1118 = false;
    unknown1076 = 0;
    unknown1080 = -1;
    unknown1084 = -1;
    unknown1088 = -1;
    unknown1180 = 0;
    unknown1176 = 2;
    aiSetDestination(0);
    unknown1164 = 0;
    unknown1160 = 0.0f;
    unknown1184 = false;
    unknown1185 = false;
    unknown1188 = -5000;
    unknown1120 = 0;
    aiController->setBehavior(BehaviorManager::getInstance()->getBehavior(behaviorId));
    aiController->reset();
    loadFireObjects("./p_fire_00.bdae");
    unknown1648 = 0;
    unknown1752 = 0;
    unknown1107 = false;
    if (unknown980 && burnEffect)
        burnEffect->node->state->active = false;
    unknown980 = false;
    unknown983 = true;
    unknown984 = false;
    unknown985 = false;
    unknown988 = 4;
    unknown992 = -1;
    unknown996 = 0.0f;
    burnEffect = 0;
    unknown1108 = true;
    unknown1380 = 0;
    for (int i = 0; i < 39; ++i)
        unknown1500[i] = -1;
    animationSlots[0].reset();
    animationSlots[1].reset();
    if (!GameObjectManager::isCritter(this))
        AnimationManager::getInstance()->resetCombatAnimList(*this);
    setAnimation2(83, 1.0f, false, 6, 125, 0);
    setAnimation2(91, 1.0f, false, 6, 125, 0);
    unknown1492 = true;
    unknown1118 = true;
    unknown1493 = true;
    unknown1707 = false;
    removeBloodPuddle();
}
