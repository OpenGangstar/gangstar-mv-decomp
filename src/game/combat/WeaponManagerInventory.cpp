// Reconstructed from Miami retail assembly (no WCH counterpart for these
// WeaponInfos-based helpers). WeaponInfos layout matches WeaponManagerInfos.cpp.
// Character virtual slot 67 (+268) returns the occupied vehicle.

class LevelObject {
public:
    int GetMetatype();
};

class Character {
public:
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
    virtual void unknownSlot52();
    virtual void unknownSlot53();
    virtual void unknownSlot54();
    virtual void unknownSlot55();
    virtual void unknownSlot56();
    virtual void unknownSlot57();
    virtual void unknownSlot58();
    virtual void unknownSlot59();
    virtual void unknownSlot60();
    virtual void unknownSlot61();
    virtual void unknownSlot62();
    virtual void unknownSlot63();
    virtual void unknownSlot64();
    virtual void unknownSlot65();
    virtual void unknownSlot66();
    virtual LevelObject* getVehicle();      // +268
};

class Weapon : public LevelObject {
public:
    int getWeaponType() const;
    int getAmmoType() const;
    int getClipSize() const;
    void setClipSize(int size);
    bool isLocked() const;
    bool isGun() const;
    bool isTwoHanded() const;
    bool isDouble() const;
    bool isProjectile() const;
    void unlock();
};

struct WeaponInfos {
    Weapon* weapons[16];        // +0x00
    int ammunition[11];         // +0x40
    int current;                // +0x6c
    bool showSelector;          // +0x70
    bool unlimited;             // +0x71
};

class WeaponManager {
public:
    int getAmmo(int type, WeaponInfos& infos);
    void setAmmo(int type, int count, WeaponInfos& infos);
    Weapon* getWeaponInList(int index, WeaponInfos& infos);
    bool isWeaponUsable(Character& character, Weapon* weapon);

    bool isWeaponUsableFromVehicle(Character& character, Weapon* weapon);
    int nextWeapon(Character& character, WeaponInfos& infos, int step);
    void addWeapon(Weapon* weapon, WeaponInfos& infos);
    int unlockWeapon(int index, WeaponInfos& infos, bool giveAmmo);
};

void WeaponManager::addWeapon(Weapon* weapon, WeaponInfos& infos)
{
    if (infos.weapons[weapon->getWeaponType()]) {
        Weapon* existing = infos.weapons[weapon->getWeaponType()];
        existing->setClipSize(existing->getClipSize() + weapon->getClipSize());
    } else {
        infos.weapons[weapon->getWeaponType()] = weapon;
    }
}
