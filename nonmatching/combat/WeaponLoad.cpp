// Weapon::Load: copy weapon data and set up the weapon's scene nodes.
// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI view only; slot and field names are provisional.

extern "C" {
unsigned int strlen(const char* text);
char* strcpy(char* destination, const char* source);
float sinf(float value);
}

void* CustomAlloc(unsigned int size, const char* file, int line, int kind);

inline void* operator new[](unsigned int size, const char* file, int line, int kind)
{
    return CustomAlloc(size, file, line, kind);
}

#define WEAPON_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Weapon\\Weapon.cpp"

namespace glitch {
namespace video { class IVideoDriver; }
namespace scene {
#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();

class ITimelineController {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2)
    virtual void setCurrentTime(int time);                  // +12
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15)
    virtual void setLoop(bool loop);                        // +64

    int unknown4;
    int unknown8;
    int unknown12;
    int unknown16;
    int endTime;                                            // +20
};

class ISceneNodeAnimator {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15)
    UNOBSERVED_SLOT(16)
    virtual ITimelineController* getTimelineController();   // +68
};

struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    ISceneNodeAnimator* value;
};

struct AnimatorList {
    AnimatorListNode* first;
    AnimatorListNode* last;

    bool empty() const { return first == (const AnimatorListNode*)this; }
    const AnimatorListNode* end() const { return (const AnimatorListNode*)this; }
    unsigned int size() const { unsigned int n = 0; for (const AnimatorListNode* it = first; it != end(); it = it->next) ++n; return n; }
};

class ISceneNode {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15)
    UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17)
    virtual void setVisible(bool visible);                  // +72
    UNOBSERVED_SLOT(19) UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22)
    UNOBSERVED_SLOT(23)
    virtual void attachChild(ISceneNode* child);            // +96
    UNOBSERVED_SLOT(25) UNOBSERVED_SLOT(26) UNOBSERVED_SLOT(27) UNOBSERVED_SLOT(28)
    UNOBSERVED_SLOT(29) UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31) UNOBSERVED_SLOT(32)
    UNOBSERVED_SLOT(33) UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(35) UNOBSERVED_SLOT(36)
    UNOBSERVED_SLOT(37) UNOBSERVED_SLOT(38) UNOBSERVED_SLOT(39) UNOBSERVED_SLOT(40)
    UNOBSERVED_SLOT(41) UNOBSERVED_SLOT(42) UNOBSERVED_SLOT(43) UNOBSERVED_SLOT(44)
    UNOBSERVED_SLOT(45)
    virtual void updateAbsolutePosition(bool recursive);    // +184

    const AnimatorList& getAnimators() const;
};

#undef UNOBSERVED_SLOT

struct ISceneManager {
    int unknown0;
    ISceneNode* rootSceneNode;      // +4
};
}

namespace collada {
class CColladaFactory;
class CColladaDatabase {
public:
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file,
        CColladaFactory* factory);
};
}
}

using glitch::scene::ISceneNode;
using glitch::scene::ITimelineController;

class CLightFactory {
public:
    static glitch::collada::CColladaFactory* getInstance();
};

struct DeviceContext {
    unsigned char unknown0[0x10];
    glitch::video::IVideoDriver* driver;        // +16
    unsigned char unknown20[0x1c - 0x14];
    glitch::scene::ISceneManager* sceneManager; // +28
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    DeviceContext* device;                      // +0x179bc
};

namespace Structs {
struct GameObjectBasic {
    unsigned char unknown0[0x18];
    const char* sceneName;          // +24
    unsigned char unknown28[0x40 - 0x1c];
};

struct Weapon : public GameObjectBasic {
    int ammoType;                   // +64
    int unknown68;                  // +68
    int clipSize;                   // +72
    int cone;                       // +76
    int unknown80;                  // +80
    int unknown84;                  // +84
    int unknown88;                  // +88
    int unknown92;                  // +92
    int unknown96;                  // +96
    char* muzzleName;               // +100
    unsigned char unknown104;       // +104
    bool doubleWeapon;              // +105
    unsigned char unknown106;
    bool twoHanded;                 // +107
    int unknown108;                 // +108
    int unknown112;                 // +112
    int range;                      // +116
    int unknown120;                 // +120
    int unknown124;                 // +124
    int weaponType;                 // +128
};
}

class WeaponInfos;

class LevelObject {
public:
    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);

protected:
    void* vtable;
    unsigned short objectFlags;     // +4
    unsigned char unknown6[0x10 - 0x6];
    ISceneNode* sceneNode;          // +16
    unsigned char unknown20[0x1c - 0x14];
    char* unknown28;                // +28
    unsigned char unknown32[0x2c - 0x20];
};

class Weapon : public LevelObject {
public:
    void Load(const Structs::Weapon& data);
    bool isDouble() const;
    void reloadRocket(WeaponInfos* infos);
    void reloadGrenade(WeaponInfos* infos);
    void reloadMolotov(WeaponInfos* infos);
    void loadWeaponFlash(const char* file, ISceneNode* parent, ISceneNode*& flash,
        ITimelineController*& controller);

private:
    int unknown44;                  // +44
    int unknown48;                  // +48
    int unknown52;                  // +52
    int weaponType;                 // +56
    int clipSize;                   // +60
    int unknown64;                  // +64
    int clip;                       // +68
    int range;                      // +72
    float cone;                     // +76
    int unknown80;                  // +80
    int unknown84;                  // +84
    int unknown88;                  // +88
    int unknown92;                  // +92
    int ammoType;                   // +96
    unsigned int flags;             // +100
    unsigned char unknown104[0x70 - 0x68];
    int unknown112;                 // +112
    int unknown116;                 // +116
    unsigned char unknown120[0x8c - 0x78];
    ISceneNode* muzzle;             // +140
    ITimelineController* timeline;  // +144
    ISceneNode* secondSceneNode;    // +148
    ISceneNode* secondMuzzle;       // +152
    ITimelineController* secondTimeline; // +156
    unsigned char unknown160[2];
    unsigned char unknown162;       // +162
};

static inline void rewindTimeline(ISceneNode* node)
{
    const glitch::scene::AnimatorList& animators = node->getAnimators();
    if (!animators.empty()) {
        animators.size();
        ITimelineController* controller = animators.first->value->getTimelineController();
        if (controller) {
            controller->setLoop(false);
            controller->setCurrentTime(controller->endTime);
        }
    }
}

void Weapon::Load(const Structs::Weapon& data)
{
    DeviceContext* device;
    char* name = (char*)CustomAlloc(strlen(data.sceneName) + 1, WEAPON_FILE, 87, 2);
    strcpy(name, data.sceneName);
    LevelObject::Load(data, 0);
    if (sceneNode)
        Application::GetInstance()->device->sceneManager->rootSceneNode->attachChild(sceneNode);
    device = Application::GetInstance()->device;
    weaponType = data.weaponType;
    clipSize = data.clipSize;
    unknown64 = data.unknown68;
    clip = clipSize;
    range = data.range;
    cone = sinf((float)data.cone * 0.017453292f * 0.5f);
    unknown80 = data.unknown112;
    unknown84 = data.unknown84 / unknown80;
    unknown88 = data.unknown120;
    unknown92 = data.unknown88;
    unknown162 = data.unknown104;
    unknown44 = data.unknown96;
    unknown48 = data.unknown108;
    unknown52 = data.unknown80;
    unknown112 = data.unknown92;
    unknown116 = data.unknown124;
    if (data.doubleWeapon) flags |= 1; else flags &= ~1U;
    if (data.twoHanded) flags |= 4; else flags &= ~4U;
    ammoType = data.ammoType;
    if (sceneNode && weaponType != 4)
        loadWeaponFlash(data.muzzleName, sceneNode, muzzle, timeline);
    if (isDouble()) {
        secondSceneNode = glitch::collada::CColladaDatabase::constructScene(device->driver, name,
            CLightFactory::getInstance());
        if (sceneNode && (objectFlags & 2))
            sceneNode->setVisible(true);
        secondSceneNode->updateAbsolutePosition(false);
        loadWeaponFlash(data.muzzleName, secondSceneNode, secondMuzzle, secondTimeline);
        rewindTimeline(secondSceneNode);
    }
    if (sceneNode)
        rewindTimeline(sceneNode);
    if (name)
        delete[] name;
    if (data.muzzleName)
        delete[] data.muzzleName;
    if (unknown28)
        delete[] unknown28;
    unknown28 = 0;
    if (weaponType == 11)
        reloadRocket(0);
    if (weaponType == 12)
        reloadGrenade(0);
    if (weaponType == 13)
        reloadMolotov(0);
}
