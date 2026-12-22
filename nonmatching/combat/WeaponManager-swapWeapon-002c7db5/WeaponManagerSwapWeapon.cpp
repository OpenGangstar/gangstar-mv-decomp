// WeaponManager::swapWeapon(Character&, WeaponInfos&), Miami reconstruction from retail assembly.
// Puts the selected weapon in the right hand (reloading an empty rocket launcher), clears the
// left-hand node for single weapons, and also gives the left hand double, two-handed and type-1
// weapons.
// Partial ABI views only.

namespace glitch {
namespace scene {
class ISceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24();
    virtual void removeAll();                  // slot 25 (+100)

    ISceneNode* getSceneNodeFromUID(const char* uid);
};
}
}

class WeaponInfos;

class Weapon {
public:
    int getWeaponType() const;
    int getClip() const;
    bool isDouble() const;
    bool isTwoHanded() const;
    void reloadRocket(WeaponInfos* infos);

    unsigned char unobserved0[124];
    int reserve;                               // +124
};

class WeaponInfos {
public:
    Weapon* weapons[27];                       // +0
    int current;                               // +108
};

class Character {
public:
    unsigned char unobserved0[16];
    glitch::scene::ISceneNode* sceneNode;     // +16
};

class WeaponManager {
public:
    void swapWeapon(Character& character, WeaponInfos& infos);
    void setRHWeapon(Character& character, Weapon* weapon);
    void setLHWeapon(Character& character, Weapon* weapon);
};

void WeaponManager::swapWeapon(Character& character, WeaponInfos& infos)
{
    Weapon* weapon = infos.weapons[infos.current];
    setRHWeapon(character, weapon);
    if (weapon->getWeaponType() == 11) {
        if (weapon->getClip() == 1 && weapon->reserve == 0)
            weapon->reloadRocket(&infos);
    }
    if (__builtin_expect(!weapon->isDouble(), 1)) {
        glitch::scene::ISceneNode* leftHand = character.sceneNode->getSceneNodeFromUID("l_h_weapon-node");
        if (leftHand)
            leftHand->removeAll();
    }
    if (weapon->isDouble() || weapon->isTwoHanded() || weapon->getWeaponType() == 1)
        setLHWeapon(character, weapon);
}
