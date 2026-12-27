// Reconstructed from Miami retail assembly.
// AnimationManager.cpp translation unit (retail file symbol index 13336).
// Partial Miami ABI views only; field and slot names are provisional.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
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

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new[](unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

#define ANIMATION_NEW(line) \
    new("..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\AnimationManager.cpp", (line), 2)

class IStreamBase;

struct IStreamBaseMethods {
    void (*unknown0[5])();
    void (*read)(IStreamBase*, void*, unsigned long long); // +20
};

class IStreamBase {
public:
    void read(void* buffer, unsigned long long size) { methods->read(this, buffer, size); }

    const IStreamBaseMethods* methods;
};

class FileSystemBase {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4();
    virtual void close(IStreamBase** stream);       // +0x14
    virtual void slot6();
    virtual IStreamBase* open(const char* file);    // +0x1c
    static FileSystemBase* s_fileSystemBase;
};

class StreamReader {
public:
    template<class T> static void readAs(IStreamBase* stream, T* value);
};

// Byte-swap on big-endian hosts (runtime endian probe), shared by the
// Data::*::read family.
template<class T> inline void FromLittleEndian(T& value)
{
    int probe = 1;
    if (*reinterpret_cast<unsigned char*>(&probe) == 0) {
        unsigned char* first = reinterpret_cast<unsigned char*>(&value);
        unsigned char* last = first + sizeof(T) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

template<class T> inline void ReadField(IStreamBase* stream, T& value)
{
    StreamReader::readAs(stream, &value);
    FromLittleEndian(value);
}

namespace Data {

// Retail vtable _ZTVN4Data19AnimationDescriptorE: finalize, read (both
// inline, emitted WEAK in this TU).
class AnimationDescriptor {
public:
    AnimationDescriptor() {}
    virtual void finalize() {}
    virtual void read(IStreamBase* stream)
    {
        ReadField(stream, first);
        ReadField(stream, second);
        stream->read(&flag, 1);
        ReadField(stream, third);
        ReadField(stream, fourth);
        ReadField(stream, type);
    }

    int first;   // +4
    int second;  // +8
    char flag;   // +12
    int third;   // +16
    int fourth;  // +20
    int type;    // +24: 1 full, 3 sub, 4 blend2, 5 blend9
};

// Retail vtable _ZTVN4Data12AnimationSetE: finalize, read. read loads the
// 172 words at +4..+688 in declaration order.
class AnimationSet {
public:
    AnimationSet() {}
    virtual void finalize() {}
    virtual void read(IStreamBase* stream)
    {
        ReadField(stream, m_field4);
        ReadField(stream, m_field8);
        ReadField(stream, m_field12);
        ReadField(stream, m_field16);
        ReadField(stream, m_field20);
        ReadField(stream, m_field24);
        ReadField(stream, m_field28);
        ReadField(stream, m_field32);
        ReadField(stream, m_field36);
        ReadField(stream, m_field40);
        ReadField(stream, m_field44);
        ReadField(stream, m_field48);
        ReadField(stream, m_field52);
        ReadField(stream, m_field56);
        ReadField(stream, m_field60);
        ReadField(stream, m_field64);
        ReadField(stream, m_field68);
        ReadField(stream, m_field72);
        ReadField(stream, m_field76);
        ReadField(stream, m_field80);
        ReadField(stream, m_field84);
        ReadField(stream, m_field88);
        ReadField(stream, m_field92);
        ReadField(stream, m_field96);
        ReadField(stream, m_field100);
        ReadField(stream, m_field104);
        ReadField(stream, m_field108);
        ReadField(stream, m_field112);
        ReadField(stream, m_field116);
        ReadField(stream, m_field120);
        ReadField(stream, m_field124);
        ReadField(stream, m_field128);
        ReadField(stream, m_field132);
        ReadField(stream, m_field136);
        ReadField(stream, m_field140);
        ReadField(stream, m_field144);
        ReadField(stream, m_field148);
        ReadField(stream, m_field152);
        ReadField(stream, m_field156);
        ReadField(stream, m_field160);
        ReadField(stream, m_field164);
        ReadField(stream, m_field168);
        ReadField(stream, m_field172);
        ReadField(stream, m_field176);
        ReadField(stream, m_field180);
        ReadField(stream, m_field184);
        ReadField(stream, m_field188);
        ReadField(stream, m_field192);
        ReadField(stream, m_field196);
        ReadField(stream, m_field200);
        ReadField(stream, m_field204);
        ReadField(stream, m_field208);
        ReadField(stream, m_field212);
        ReadField(stream, m_field216);
        ReadField(stream, m_field220);
        ReadField(stream, m_field224);
        ReadField(stream, m_field228);
        ReadField(stream, m_field232);
        ReadField(stream, m_field236);
        ReadField(stream, m_field240);
        ReadField(stream, m_field244);
        ReadField(stream, m_field248);
        ReadField(stream, m_field252);
        ReadField(stream, m_field256);
        ReadField(stream, m_field260);
        ReadField(stream, m_field264);
        ReadField(stream, m_field268);
        ReadField(stream, m_field272);
        ReadField(stream, m_field276);
        ReadField(stream, m_field280);
        ReadField(stream, m_field284);
        ReadField(stream, m_field288);
        ReadField(stream, m_field292);
        ReadField(stream, m_field296);
        ReadField(stream, m_field300);
        ReadField(stream, m_field304);
        ReadField(stream, m_field308);
        ReadField(stream, m_field312);
        ReadField(stream, m_field316);
        ReadField(stream, m_field320);
        ReadField(stream, m_field324);
        ReadField(stream, m_field328);
        ReadField(stream, m_field332);
        ReadField(stream, m_field336);
        ReadField(stream, m_field340);
        ReadField(stream, m_field344);
        ReadField(stream, m_field348);
        ReadField(stream, m_field352);
        ReadField(stream, m_field356);
        ReadField(stream, m_field360);
        ReadField(stream, m_field364);
        ReadField(stream, m_field368);
        ReadField(stream, m_field372);
        ReadField(stream, m_field376);
        ReadField(stream, m_field380);
        ReadField(stream, m_field384);
        ReadField(stream, m_field388);
        ReadField(stream, m_field392);
        ReadField(stream, m_field396);
        ReadField(stream, m_field400);
        ReadField(stream, m_field404);
        ReadField(stream, m_field408);
        ReadField(stream, m_field412);
        ReadField(stream, m_field416);
        ReadField(stream, m_field420);
        ReadField(stream, m_field424);
        ReadField(stream, m_field428);
        ReadField(stream, m_field432);
        ReadField(stream, m_field436);
        ReadField(stream, m_field440);
        ReadField(stream, m_field444);
        ReadField(stream, m_field448);
        ReadField(stream, m_field452);
        ReadField(stream, m_field456);
        ReadField(stream, m_field460);
        ReadField(stream, m_field464);
        ReadField(stream, m_field468);
        ReadField(stream, m_field472);
        ReadField(stream, m_field476);
        ReadField(stream, m_field480);
        ReadField(stream, m_field484);
        ReadField(stream, m_field488);
        ReadField(stream, m_field492);
        ReadField(stream, m_field496);
        ReadField(stream, m_field500);
        ReadField(stream, m_field504);
        ReadField(stream, m_field508);
        ReadField(stream, m_field512);
        ReadField(stream, m_field516);
        ReadField(stream, m_field520);
        ReadField(stream, m_field524);
        ReadField(stream, m_field528);
        ReadField(stream, m_field532);
        ReadField(stream, m_field536);
        ReadField(stream, m_field540);
        ReadField(stream, m_field544);
        ReadField(stream, m_field548);
        ReadField(stream, m_field552);
        ReadField(stream, m_field556);
        ReadField(stream, m_field560);
        ReadField(stream, m_field564);
        ReadField(stream, m_field568);
        ReadField(stream, m_field572);
        ReadField(stream, m_field576);
        ReadField(stream, m_field580);
        ReadField(stream, m_field584);
        ReadField(stream, m_field588);
        ReadField(stream, m_field592);
        ReadField(stream, m_field596);
        ReadField(stream, m_field600);
        ReadField(stream, m_field604);
        ReadField(stream, m_field608);
        ReadField(stream, m_field612);
        ReadField(stream, m_field616);
        ReadField(stream, m_field620);
        ReadField(stream, m_field624);
        ReadField(stream, m_field628);
        ReadField(stream, m_field632);
        ReadField(stream, m_field636);
        ReadField(stream, m_field640);
        ReadField(stream, m_field644);
        ReadField(stream, m_field648);
        ReadField(stream, m_field652);
        ReadField(stream, m_field656);
        ReadField(stream, m_field660);
        ReadField(stream, m_field664);
        ReadField(stream, m_field668);
        ReadField(stream, m_field672);
        ReadField(stream, m_field676);
        ReadField(stream, m_field680);
        ReadField(stream, m_field684);
        ReadField(stream, m_field688);
    }

    union {
        struct {
            int m_field4; // +4
            int m_field8; // +8
            int m_field12; // +12
            int m_field16; // +16
            int m_field20; // +20
            int m_field24; // +24
            int m_field28; // +28
            int m_field32; // +32
            int m_field36; // +36
            int m_field40; // +40
            int m_field44; // +44
            int m_field48; // +48
            int m_field52; // +52
            int m_field56; // +56
            int m_field60; // +60
            int m_field64; // +64
            int m_field68; // +68
            int m_field72; // +72
            int m_field76; // +76
            int m_field80; // +80
            int m_field84; // +84
            int m_field88; // +88
            int m_field92; // +92
            int m_field96; // +96
            int m_field100; // +100
            int m_field104; // +104
            int m_field108; // +108
            int m_field112; // +112
            int m_field116; // +116
            int m_field120; // +120
            int m_field124; // +124
            int m_field128; // +128
            int m_field132; // +132
            int m_field136; // +136
            int m_field140; // +140
            int m_field144; // +144
            int m_field148; // +148
            int m_field152; // +152
            int m_field156; // +156
            int m_field160; // +160
            int m_field164; // +164
            int m_field168; // +168
            int m_field172; // +172
            int m_field176; // +176
            int m_field180; // +180
            int m_field184; // +184
            int m_field188; // +188
            int m_field192; // +192
            int m_field196; // +196
            int m_field200; // +200
            int m_field204; // +204
            int m_field208; // +208
            int m_field212; // +212
            int m_field216; // +216
            int m_field220; // +220
            int m_field224; // +224
            int m_field228; // +228
            int m_field232; // +232
            int m_field236; // +236
            int m_field240; // +240
            int m_field244; // +244
            int m_field248; // +248
            int m_field252; // +252
            int m_field256; // +256
            int m_field260; // +260
            int m_field264; // +264
            int m_field268; // +268
            int m_field272; // +272
            int m_field276; // +276
            int m_field280; // +280
            int m_field284; // +284
            int m_field288; // +288
            int m_field292; // +292
            int m_field296; // +296
            int m_field300; // +300
            int m_field304; // +304
            int m_field308; // +308
            int m_field312; // +312
            int m_field316; // +316
            int m_field320; // +320
            int m_field324; // +324
            int m_field328; // +328
            int m_field332; // +332
            int m_field336; // +336
            int m_field340; // +340
            int m_field344; // +344
            int m_field348; // +348
            int m_field352; // +352
            int m_field356; // +356
            int m_field360; // +360
            int m_field364; // +364
            int m_field368; // +368
            int m_field372; // +372
            int m_field376; // +376
            int m_field380; // +380
            int m_field384; // +384
            int m_field388; // +388
            int m_field392; // +392
            int m_field396; // +396
            int m_field400; // +400
            int m_field404; // +404
            int m_field408; // +408
            int m_field412; // +412
            int m_field416; // +416
            int m_field420; // +420
            int m_field424; // +424
            int m_field428; // +428
            int m_field432; // +432
            int m_field436; // +436
            int m_field440; // +440
            int m_field444; // +444
            int m_field448; // +448
            int m_field452; // +452
            int m_field456; // +456
            int m_field460; // +460
            int m_field464; // +464
            int m_field468; // +468
            int m_field472; // +472
            int m_field476; // +476
            int m_field480; // +480
            int m_field484; // +484
            int m_field488; // +488
            int m_field492; // +492
            int m_field496; // +496
            int m_field500; // +500
            int m_field504; // +504
            int m_field508; // +508
            int m_field512; // +512
            int m_field516; // +516
            int m_field520; // +520
            int m_field524; // +524
            int m_field528; // +528
            int m_field532; // +532
            int m_field536; // +536
            int m_field540; // +540
            int m_field544; // +544
            int m_field548; // +548
            int m_field552; // +552
            int m_field556; // +556
            int m_field560; // +560
            int m_field564; // +564
            int m_field568; // +568
            int m_field572; // +572
            int m_field576; // +576
            int m_field580; // +580
            int m_field584; // +584
            int m_field588; // +588
            int m_field592; // +592
            int m_field596; // +596
            int m_field600; // +600
            int m_field604; // +604
            int m_field608; // +608
            int m_field612; // +612
            int m_field616; // +616
            int m_field620; // +620
            int m_field624; // +624
            int m_field628; // +628
            int m_field632; // +632
            int m_field636; // +636
            int m_field640; // +640
            int m_field644; // +644
            int m_field648; // +648
            int m_field652; // +652
            int m_field656; // +656
            int m_field660; // +660
            int m_field664; // +664
            int m_field668; // +668
            int m_field672; // +672
            int m_field676; // +676
            int m_field680; // +680
            int m_field684; // +684
            int m_field688; // +688
        };
        int animations[172]; // +4
    };
};

}  // namespace Data

class Character {
public:
    virtual void characterSlot0(); virtual void characterSlot1(); virtual void characterSlot2(); virtual void characterSlot3(); virtual void characterSlot4(); virtual void characterSlot5(); virtual void characterSlot6(); virtual void characterSlot7(); virtual void characterSlot8(); virtual void characterSlot9(); virtual void characterSlot10(); virtual void characterSlot11(); virtual void characterSlot12(); virtual void characterSlot13(); virtual void characterSlot14(); virtual void characterSlot15(); virtual void characterSlot16(); virtual void characterSlot17(); virtual void characterSlot18(); virtual void characterSlot19(); virtual void characterSlot20(); virtual void characterSlot21(); virtual void characterSlot22(); virtual void characterSlot23(); virtual void characterSlot24(); virtual void characterSlot25(); virtual void characterSlot26(); virtual void characterSlot27(); virtual void characterSlot28(); virtual void characterSlot29(); virtual void characterSlot30(); virtual void characterSlot31(); virtual void characterSlot32(); virtual void characterSlot33(); virtual void characterSlot34(); virtual void characterSlot35(); virtual void characterSlot36(); virtual void characterSlot37(); virtual void characterSlot38(); virtual void characterSlot39(); virtual void characterSlot40(); virtual void characterSlot41(); virtual void characterSlot42(); virtual void characterSlot43(); virtual void characterSlot44(); virtual void characterSlot45(); virtual void characterSlot46(); virtual void characterSlot47(); virtual void characterSlot48(); virtual void characterSlot49(); virtual void characterSlot50(); virtual void characterSlot51(); virtual void characterSlot52(); virtual void characterSlot53(); virtual void characterSlot54(); virtual void characterSlot55(); virtual void characterSlot56(); virtual void characterSlot57(); virtual void characterSlot58(); virtual void characterSlot59(); virtual void characterSlot60(); virtual void characterSlot61(); virtual void characterSlot62(); virtual void characterSlot63(); virtual void characterSlot64(); virtual void characterSlot65(); virtual void characterSlot66(); virtual void characterSlot67();
    virtual bool usesAlternateCombatList(); // +0x110

    unsigned char unknown4[0x2c - 0x4];
    Data::AnimationSet animationSet;    // +0x2c
    int combatAnimationSet;             // +0x2e0
    unsigned char unknown740[0x588 - 0x2e4];
    int combatStance;                   // +0x588
};

class Weapon {
public:
    unsigned char unknown0[0x2c];
    int primaryAnimationSet;            // +0x2c
    int secondaryAnimationSet;          // +0x30
    int alternateAnimationSet;          // +0x34
};

class Vehicle {
public:
    unsigned char unknown0[0x144];
    int drivingAnimationSet;            // +0x144
};

enum { DEFAULT_COMBAT_ANIMATION_SET = 24, ALTERNATE_COMBAT_ANIMATION_SET = 15, COMBAT_STANCE_PRIMARY = 1 };

class AnimationManager {
public:
    struct Clip {
        bool loop;
        bool started;
        bool finished;
        int blendIn;
        int anim;
        int blendOut;
        float speed;
        int requestedAnim;  // +20
        int clipId;         // +24
        bool (*onEnd)(Character*, Clip);
    };

    AnimationManager();
    ~AnimationManager();

    static AnimationManager* getInstance();
    void init();
    static void deleteInstance();

    static bool isSynchronizable(int animation, int other);
    static Data::AnimationDescriptor* getAnimationDescriptor(int index);
    static bool isBlend2Animation(int animation);
    static bool isBlend9Animation(int animation);
    static bool isSubAnimation(int animation);
    static bool isFullAnimation(int animation);
    const Data::AnimationSet* getAnimationSet(int index) const;
    int getAnimation(const Data::AnimationSet& set, int animation) const;
    int getAnimation(int set, int animation) const;
    int getAnimationsSetSize(const Data::AnimationSet& set) const;
    void setAnimation(Data::AnimationSet& set, int animation, int value) const;
    void switchAnimation(Data::AnimationSet& set, int animation,
                         const Data::AnimationSet& source, int sourceAnimation) const;
    void switchAnimations(Data::AnimationSet& set, const Data::AnimationSet& source) const;
    void resetCombatAnimList(Character& character) const;
    void getCombatAnimList(Character& character, const Weapon& weapon) const;
    void getDrivingAnimList(Character& character, const Vehicle& vehicle) const;
    static bool canBeInterrupted(int animation);
    void loadAnimationSets(const char* file);
    void loadAnimations(const char* file);
    static int getFilter(const Data::AnimationSet& set, const Clip& current, const Clip& next);

    static Data::AnimationDescriptor* s_animationDescriptor;
    static AnimationManager* s_animMgr;
};

AnimationManager* AnimationManager::s_animMgr;
Data::AnimationDescriptor* AnimationManager::s_animationDescriptor;
// All animation sets, indexed by set number.
Data::AnimationSet* s_animationSet;

AnimationManager::AnimationManager()
{
}

bool AnimationManager::isSynchronizable(int animation, int other)
{
    if (other == 169 && animation == 164)
        return true;
    if (other == 125 && animation == 123)
        return true;
    if (other == 6 && animation == 5)
        return true;
    return (other == 4) & (animation == 3);
}

Data::AnimationDescriptor* AnimationManager::getAnimationDescriptor(int index)
{
    return &s_animationDescriptor[index];
}

bool AnimationManager::isBlend2Animation(int animation)
{
    if (animation < 0)
        return false;
    return getAnimationDescriptor(animation)->type == 4;
}

bool AnimationManager::isBlend9Animation(int animation)
{
    if (animation < 0)
        return false;
    return getAnimationDescriptor(animation)->type == 5;
}

bool AnimationManager::isSubAnimation(int animation)
{
    if (animation < 0 || getAnimationDescriptor(animation)->type == 3)
        return true;
    return isBlend9Animation(animation);
}

bool AnimationManager::isFullAnimation(int animation)
{
    if (animation < 0)
        return false;
    if (getAnimationDescriptor(animation)->type == 1)
        return true;
    return isBlend2Animation(animation);
}

const Data::AnimationSet* AnimationManager::getAnimationSet(int index) const
{
    return &s_animationSet[index];
}

int AnimationManager::getAnimation(const Data::AnimationSet& set, int animation) const
{
    return set.animations[animation];
}

int AnimationManager::getAnimation(int set, int animation) const
{
    return getAnimation(s_animationSet[set], animation);
}

int AnimationManager::getAnimationsSetSize(const Data::AnimationSet&) const
{
    return 171;
}

void AnimationManager::setAnimation(Data::AnimationSet& set, int animation, int value) const
{
    set.animations[animation] = value;
}

void AnimationManager::switchAnimation(Data::AnimationSet& set, int animation,
                                       const Data::AnimationSet& source, int sourceAnimation) const
{
    setAnimation(set, animation, getAnimation(source, sourceAnimation));
}

void AnimationManager::switchAnimations(Data::AnimationSet& set, const Data::AnimationSet& source) const
{
    int count = getAnimationsSetSize(source);
    for (int i = 0; i < count; ++i) {
        int animation = getAnimation(source, i);
        if (animation != -3)
            setAnimation(set, i, animation);
    }
}

void AnimationManager::resetCombatAnimList(Character& character) const
{
    switchAnimations(character.animationSet, s_animationSet[character.combatAnimationSet]);
    switchAnimations(character.animationSet, s_animationSet[DEFAULT_COMBAT_ANIMATION_SET]);
}

void AnimationManager::getCombatAnimList(Character& character, const Weapon& weapon) const
{
    Data::AnimationSet& target = character.animationSet;
    if (character.usesAlternateCombatList()) {
        switchAnimations(target, s_animationSet[ALTERNATE_COMBAT_ANIMATION_SET]);
        switchAnimations(target, s_animationSet[weapon.alternateAnimationSet]);
        return;
    }
    switchAnimations(target, s_animationSet[character.combatAnimationSet]);
    if (character.combatStance == COMBAT_STANCE_PRIMARY)
        switchAnimations(target, s_animationSet[weapon.primaryAnimationSet]);
    else
        switchAnimations(target, s_animationSet[weapon.secondaryAnimationSet]);
}

void AnimationManager::getDrivingAnimList(Character& character, const Vehicle& vehicle) const
{
    switchAnimations(character.animationSet, s_animationSet[vehicle.drivingAnimationSet]);
}

bool AnimationManager::canBeInterrupted(int animation)
{
    switch (animation) {
    case 26 ... 30:
    case 145 ... 148:
    case 151 ... 152:
        return false;
    default:
        return true;
    }
}

void AnimationManager::loadAnimationSets(const char* file)
{
    IStreamBase* stream = FileSystemBase::s_fileSystemBase->open(file);
    int count;
    StreamReader::readAs(stream, &count);
    s_animationSet = ANIMATION_NEW(239) Data::AnimationSet[count];
    for (int i = 0; i < count; ++i)
        s_animationSet[i].read(stream);
    FileSystemBase::s_fileSystemBase->close(&stream);
}

void AnimationManager::loadAnimations(const char* file)
{
    IStreamBase* stream = FileSystemBase::s_fileSystemBase->open(file);
    int count;
    StreamReader::readAs(stream, &count);
    s_animationDescriptor = ANIMATION_NEW(216) Data::AnimationDescriptor[count];
    for (int i = 0; i < count; ++i)
        s_animationDescriptor[i].read(stream);
    FileSystemBase::s_fileSystemBase->close(&stream);
}

void AnimationManager::init()
{
    loadAnimations("./anim_ingame.cst.desc.gmap");
    loadAnimationSets("./AnimationSets.gmap");
}

static inline int getTransitionFilter(const Data::AnimationSet& set, const AnimationManager::Clip& next)
{
    int animation = AnimationManager::getInstance()->getAnimation(set, next.requestedAnim);
    if (animation == AnimationManager::getInstance()->getAnimation(set, 80)
        || animation == AnimationManager::getInstance()->getAnimation(set, 79))
        return 4;
    return 8;
}

int AnimationManager::getFilter(const Data::AnimationSet& set, const Clip& current, const Clip& next)
{
    if (isFullAnimation(current.clipId))
        return 1;
    int requested = current.requestedAnim;
    if (requested == 164 || requested == 123 || requested == 3 || requested == 5)
        return getTransitionFilter(set, next);
    return 2;
}

AnimationManager::~AnimationManager()
{
    if (s_animationSet)
        delete[] s_animationSet;
    s_animationSet = 0;
    if (s_animationDescriptor)
        delete[] s_animationDescriptor;
    s_animationDescriptor = 0;
}

void AnimationManager::deleteInstance()
{
    if (s_animMgr) {
        delete s_animMgr;
        s_animMgr = 0;
    }
}
