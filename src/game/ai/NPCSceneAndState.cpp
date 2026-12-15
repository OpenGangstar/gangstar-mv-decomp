// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ai/NPC.cpp:82. See src/game/world/WCH-LICENSE.txt.
//
// Miami differences verified from retail assembly: the NPC layout is larger
// (flags at +0x6fc, weapon type at +0x6b4), grabSceneNode requests nine
// scene parameters and parents the shadow node under an Application scene
// root, tagForKill uses bit 21 and CHudManager, isTargetable checks
// critters and main animation 72, and UpdateCarPosIfUnderWheel delegates to
// Vehicle::adjustPosForSquishedPedestrian.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
template <class T> struct aabbox3d { vector3d<T> MinEdge, MaxEdge; };
}
namespace scene {
// Partial vtable: slot numbers derived from Miami call sites.
class ISceneNode {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12();
    virtual const core::aabbox3d<float>& getTransformedBoundingBox() const; // 0x34
    virtual void v14(); virtual void v15(); virtual void v16(); virtual void v17();
    virtual void setVisible(bool visible);              // 0x48
    virtual void v19(); virtual void v20(); virtual void v21(); virtual void v22();
    virtual void addChild(ISceneNode* child);           // 0x5c
    virtual void v24();
    virtual void removeAll();                           // 0x64
};
}
}

using glitch::scene::ISceneNode;

class LevelObject;

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool shown, bool flag);
};

class GameObjectManager {
public:
    static bool isCritter(LevelObject* object);
};

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;
};

class Vehicle {
public:
    void adjustPosForSquishedPedestrian(const glitch::core::aabbox3d<float>& bounds);
};

// Application scene root chain: +0x179bc -> +0x1c -> +0x04.
struct SceneRootHolder { int unknown0; ISceneNode* root; };
struct SceneRootOwner { unsigned char unknown0[0x1c]; SceneRootHolder* holder; };

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    SceneRootOwner* sceneOwner;     // +0x179bc
};

class LevelObject {
public:
    // Placeholder virtual slots; only 34, 38 and 62 are called here.
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
    virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33();
    virtual bool isDead();                              // 0x88
    virtual void v35(); virtual void v36(); virtual void v37();
    virtual ISceneNode* getSceneNode();                 // 0x98
    virtual void v39(); virtual void v40(); virtual void v41(); virtual void v42();
    virtual void v43(); virtual void v44(); virtual void v45(); virtual void v46();
    virtual void v47(); virtual void v48(); virtual void v49(); virtual void v50();
    virtual void v51(); virtual void v52(); virtual void v53(); virtual void v54();
    virtual void v55(); virtual void v56(); virtual void v57(); virtual void v58();
    virtual void v59(); virtual void v60(); virtual void v61();
    virtual void SetWeapon(int type);                   // 0xf8

    ISceneNode* grabSceneNode(int id, void*** parameters);
    void dropSceneNode();
    void showHighlight(int mode);

    unsigned short unknown4;                            // +0x04
    unsigned short unknown6;
    unsigned char unknown8[0x08];
    ISceneNode* sceneNode;                              // +0x10
    unsigned char unknown20[0x18];
    CharacterAnimator animator;                         // +0x2c
    unsigned char unknown45[3];   // keeps derived fields from reusing tail padding
};

class Character : public LevelObject {
public:
    void enable();
};

class NPC : public Character {
public:
    ISceneNode* grabSceneNode(int id, void*** parameters);
    void dropSceneNode();
    void enable();
    bool isTargetable();
    void tagForKill(bool tagged);
    void attachWeaponToHand(ISceneNode* hand, ISceneNode* model);
    void UpdateCarPosIfUnderWheel();

    unsigned char unknown48[0x451 - 0x30];
    bool unknown1105;                                   // +0x451
    unsigned char unknown1106[0x45f - 0x452];
    bool unknown1119;                                   // +0x45f
    unsigned char unknown1120[0x560 - 0x460];
    Vehicle* lastHitVehicle;                            // +0x560
    unsigned char unknown1380[0x574 - 0x564];
    int maxHealth;                                      // +0x574
    int health;                                         // +0x578
    unsigned char unknown1404[0x5a6 - 0x57c];
    bool unknown1446;                                   // +0x5a6
    unsigned char unknown1447[0x5ac - 0x5a7];
    int unknown1452;                                    // +0x5ac
    unsigned char unknown1456[0x6b4 - 0x5b0];
    int weaponType;                                     // +0x6b4
};

// The scene-parameter fields precede the NPC block above in memory, so they
// are accessed through a separate view keyed by absolute offsets.
struct NPCSceneView {
    unsigned char unknown0[0x2e8];
    void* unknown744;                                   // +0x2e8
    void* unknown748;                                   // +0x2ec
    ISceneNode* shadowNode;                             // +0x2f0
    void* unknown756;                                   // +0x2f4
    void* unknown760;                                   // +0x2f8
    ISceneNode* leftHand;                               // +0x2fc
    ISceneNode* rightHand;                              // +0x300
    unsigned char unknown772[0x6f4 - 0x304];
    void* unknown1780;                                  // +0x6f4
    void* unknown1784;                                  // +0x6f8
    unsigned int flags;                                 // +0x6fc
};

static inline NPCSceneView& view(NPC* npc) { return *reinterpret_cast<NPCSceneView*>(npc); }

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

bool NPC::isTargetable()
{
    if (isDead())
        return false;
    if (!GameObjectManager::isCritter(this) && animator.isCurrentMainAnimation(72))
        return false;
    return (unknown4 & 4) != 0;
}

void NPC::tagForKill(bool tagged)
{
    if (tagged) {
        view(this).flags |= 0x200000u;
        unknown4 |= 4;
        CHudManager::displayOnMinimap(this, true, true);
        showHighlight(0);
    } else {
        view(this).flags &= ~0x200000u;
        CHudManager::displayOnMinimap(this, false, true);
        showHighlight(-1);
    }
}

void NPC::enable()
{
    Character::enable();
    unknown1105 = false;
    unknown1119 = true;
    unknown1452 = 0;
    unknown1446 = false;
    view(this).flags = 0;
    health = maxHealth;
    SetWeapon(weaponType);
}

void NPC::UpdateCarPosIfUnderWheel()
{
    if (lastHitVehicle) {
        glitch::core::aabbox3d<float> bounds = getSceneNode()->getTransformedBoundingBox();
        lastHitVehicle->adjustPosForSquishedPedestrian(bounds);
    }
}

void NPC::dropSceneNode()
{
    NPCSceneView& v = view(this);
    sceneNode->addChild(v.shadowNode);
    LevelObject::dropSceneNode();
    v.unknown744 = 0;
    v.unknown748 = 0;
    if (v.shadowNode)
        v.shadowNode->setVisible(false);
    v.shadowNode = 0;
    v.unknown756 = 0;
    v.leftHand = 0;
    v.rightHand = 0;
    v.unknown1784 = 0;
    v.unknown1780 = 0;
}

ISceneNode* NPC::grabSceneNode(int, void***)
{
    void** parameters;
    ISceneNode* node = LevelObject::grabSceneNode(9, &parameters);
    NPCSceneView& v = view(this);
    v.unknown744 = parameters[0];
    v.unknown748 = parameters[1];
    v.shadowNode = static_cast<ISceneNode*>(parameters[2]);
    v.unknown756 = parameters[3];
    v.leftHand = static_cast<ISceneNode*>(parameters[5]);
    v.rightHand = static_cast<ISceneNode*>(parameters[6]);
    v.shadowNode->setVisible(true);
    v.unknown1780 = parameters[7];
    v.unknown1784 = parameters[8];
    Application::GetInstance()->sceneOwner->holder->root->addChild(v.shadowNode);
    return node;
}
