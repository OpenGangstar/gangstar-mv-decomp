// WeaponManager weapon-type tables: isMeleeWeapon and createWeapon.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional.

namespace glitch {
namespace scene {
class ITimelineController {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void setCurrentTime(int time);      // +12
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual void unknown17();
    virtual void setEnabled(bool enabled);      // +72

    int unknown4Field;
    int unknown8Field;
    int unknown12Field;
    int startTime;                              // +16
};

class ISceneNodeAnimator {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual ITimelineController* getTimelineController(); // +68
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
    const AnimatorListNode* begin() const { return first; }
    const AnimatorListNode* end() const { return (const AnimatorListNode*)this; }
    unsigned int size() const { unsigned int n = 0; for (const AnimatorListNode* it = first; it != end(); it = it->next) ++n; return n; }
};

class ISceneNode {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual void unknown17();
    virtual void setVisible(bool visible);      // +72

    const AnimatorList& getAnimators() const;
};
}
}

class LevelObject {
public:
    static signed char s_type[];

    void* vtable;
    int unknown4;
    int unknown8;
    int unknown12;
    glitch::scene::ISceneNode* sceneNode;       // +16
    int unknown20;
    int unknown24;
    int unknown28;
    int unknown32;
    unsigned char type;                         // +36
};

class Weapon : public LevelObject {
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;

    LevelObject* CreateGameObjectFromMetatype(int metatype);
    void AddGameObjectOfType(int type);
};

class WeaponManager {
public:
    static bool isMeleeWeapon(int type);
    static Weapon* createWeapon(int type);
};

bool WeaponManager::isMeleeWeapon(int type)
{
    switch (type) {
    case 1:
    case 2:
        return true;
    default:
        return false;
    }
}

Weapon* WeaponManager::createWeapon(int type)
{
    int metatype;
    switch (type) {
    case 1: metatype = 93; break;
    case 2: metatype = 10; break;
    case 3: metatype = 12; break;
    case 4: metatype = 117; break;
    case 5: metatype = 76; break;
    case 6: metatype = 194; break;
    case 7: metatype = 245; break;
    case 8: metatype = 77; break;
    case 9: metatype = 0; break;
    case 10: metatype = 94; break;
    case 11: metatype = 176; break;
    case 12: metatype = 124; break;
    case 13: metatype = 159; break;
    case 14: metatype = 197; break;
    case 15: metatype = 26; break;
    default: metatype = -1; break;
    }
    if (metatype < 0)
        return 0;

    GameObjectManager* gom = GameObjectManager::s_gom;
    Weapon* weapon = (Weapon*)gom->CreateGameObjectFromMetatype(metatype);
    if (weapon) {
        if (weapon->sceneNode) {
            const glitch::scene::AnimatorList& animators = weapon->sceneNode->getAnimators();
            if (!animators.empty()) {
                animators.size();
                glitch::scene::ITimelineController* controller =
                    animators.first->value->getTimelineController();
                if (controller) {
                    controller->setCurrentTime(controller->startTime);
                    controller->setEnabled(false);
                }
            }
            weapon->sceneNode->setVisible(false);
        }
        gom->AddGameObjectOfType(LevelObject::s_type[weapon->type]);
    }
    return weapon;
}
