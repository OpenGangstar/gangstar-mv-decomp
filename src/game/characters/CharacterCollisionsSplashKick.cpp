// Character resetCollisions, triggerBigWaterSplash and meleeKicked.
// Reconstructed from Miami retail assembly. Character's virtual slots before
// byte offset 0x188 are placeholders; only the animation call at slot 98 is
// used here. The scene node at +0x10 adds the splash node through its vtable
// byte offset 0x5c. The collision filter is copied into each
// physics shape.

namespace glitch {
namespace scene {
class ISceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16(); virtual void slot17();
    virtual void setVisible(bool);                  // +0x48
    virtual void slot19(); virtual void slot20(); virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child);       // +0x5c
};
}
}

namespace Data { struct AnimationSet { unsigned char unobserved[692]; }; }

class LevelObject;

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    glitch::scene::ISceneNode* grab(int id, LevelObject* owner, int flags, void*** userData);
};

class AnimationManager {
public:
    enum Clip { CLIP_UNKNOWN };
    static AnimationManager* getInstance();
    void switchAnimation(Data::AnimationSet& set, int animation, const Data::AnimationSet& from, int blend) const;
    int getAnimation(const Data::AnimationSet& set, int animation) const;
};

struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

struct b2Shape {
    unsigned char unknown0[8];
    b2Shape* m_next;                // +0x8
    unsigned char unknownc[0x22 - 0xc];
    b2FilterData m_filter;          // +0x22
};

struct b2Body {
    unsigned char unknown0[0x64];
    b2Shape* m_shapeList;           // +0x64
};

class b2World {
public:
    void Refilter(b2Shape* shape);
};

class PhysicAttributes {
public:
    static b2World* s_world;
};

enum {
    ANIMATION_MELEE_KICKED = 0x67,
    ANIMATION_MELEE_KICKED_BLEND = 0x4a,
    ANIMATION_MELEE_KICKED_END_TIME = 125
};

class Character {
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
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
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
    virtual void playAnimation(int animation, float speed, int flags, int loop, int endTime,
                               void (*onEnd)(Character*, AnimationManager::Clip));   // +0x188

    void resetCollisions();
    void triggerBigWaterSplash();
    void meleeKicked();
    static void startParticlesFX(glitch::scene::ISceneNode* node, bool, bool);
    static void onMeleeKickedAnimationEnd(Character* character, AnimationManager::Clip clip);

    static int s_bigWaterSplash;

private:
    unsigned char unknown4[0x10 - 0x4];
    glitch::scene::ISceneNode* sceneNode;           // +0x10
    unsigned char unknown14[0x2c - 0x14];
    Data::AnimationSet animationSet;                // +0x2c
    unsigned char unknown2e0[0x4c8 - 0x2e0];
    glitch::scene::ISceneNode* bigWaterSplash;      // +0x4c8
    unsigned char unknown4cc[0x4f4 - 0x4cc];
    b2FilterData collisionFilter;                   // +0x4f4
    unsigned char unknown4fa[0x550 - 0x4fa];
    b2Body* body;                                   // +0x550
};

void Character::resetCollisions()
{
    if (!body)
        return;
    for (b2Shape* shape = body->m_shapeList; shape; shape = shape->m_next) {
        shape->m_filter = collisionFilter;
        PhysicAttributes::s_world->Refilter(shape);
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
