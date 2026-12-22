// Reconstructed from Miami retail assembly.
// WeaponSelector draws the clip and reserve ammo counts right to left
// with the digit frames of its sprite (frame = character - 6, so '0' is
// frame 42); frame 41 is the separator between the two numbers.

extern "C" int sprintf(char* buffer, const char* format, ...);

struct SpriteBounds {
    int left, right, top, bottom;
};

class ASprite {
public:
    const SpriteBounds& GetFrameBoundingRect(int frame) const;
    void PaintFrame(int frame, int x, int y, int flags) const;
    int GetFrameWidth(int frame) const { return GetFrameBoundingRect(frame).right - GetFrameBoundingRect(frame).left; }
};

class WeaponInfos;

class Weapon {
public:
    int getWeaponType() const;
    int getAmmoType() const;
    int getClip() const;
};

class WeaponManager {
public:
    static WeaponManager* s_weaponManager;
    int getAmmo(int ammoType, WeaponInfos& infos);
};

class PlayerPrimary {
public:
    virtual void unknownPlayerSlot0();
    virtual void unknownPlayerSlot1();
    virtual void unknownPlayerSlot2();
    virtual void unknownPlayerSlot3();
    virtual void unknownPlayerSlot4();
    virtual void unknownPlayerSlot5();
    virtual void unknownPlayerSlot6();
    virtual void unknownPlayerSlot7();
    virtual void unknownPlayerSlot8();
    virtual void unknownPlayerSlot9();
    virtual void unknownPlayerSlot10();
    virtual void unknownPlayerSlot11();
    virtual void unknownPlayerSlot12();
    virtual void unknownPlayerSlot13();
    virtual void unknownPlayerSlot14();
    virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16();
    virtual void unknownPlayerSlot17();
    virtual void unknownPlayerSlot18();
    virtual void unknownPlayerSlot19();
    virtual void unknownPlayerSlot20();
    virtual void unknownPlayerSlot21();
    virtual void unknownPlayerSlot22();
    virtual void unknownPlayerSlot23();
    virtual void unknownPlayerSlot24();
    virtual void unknownPlayerSlot25();
    virtual void unknownPlayerSlot26();
    virtual void unknownPlayerSlot27();
    virtual void unknownPlayerSlot28();
    virtual void unknownPlayerSlot29();
    virtual void unknownPlayerSlot30();
    virtual void unknownPlayerSlot31();
    virtual void unknownPlayerSlot32();
    virtual void unknownPlayerSlot33();
    virtual void unknownPlayerSlot34();
    virtual void unknownPlayerSlot35();
    virtual WeaponInfos& getWeaponInfos();  // slot 36 (+144)
};

class Player : public PlayerPrimary {
public:
    static Player* s_player;
};

class WeaponSelector {
public:
    void drawNumber(int number, int& x, int y, int spacing) const;
    void drawAmmo() const;

    unsigned char unobserved0[44];
    ASprite* m_sprite;  // +44
    unsigned char unobserved48[48];
    Weapon* m_weapon;   // +96
};

void WeaponSelector::drawNumber(int number, int& x, int y, int spacing) const
{
    signed char text[8];
    sprintf(reinterpret_cast<char*>(text), "%i", number);
    int len = 0;
    while (len < 5 && text[len])
        ++len;
    for (int i = len - 1; i >= 0; --i) {
        int frame = text[i] - 6;
        x -= m_sprite->GetFrameWidth(frame) + spacing;
        m_sprite->PaintFrame(frame, x, y, 0);
    }
}

void WeaponSelector::drawAmmo() const
{
    if (!m_weapon)
        return;
    int ammoType = m_weapon->getAmmoType();
    if (ammoType != 9 && ammoType >= 0 && m_weapon->getWeaponType() != 4) {
        int ammo = WeaponManager::s_weaponManager->getAmmo(ammoType, Player::s_player->getWeaponInfos());
        int x = 457;
        int clip = m_weapon->getClip();
        drawNumber(ammo, x, 65, -2);
        x += 2 - m_sprite->GetFrameWidth(41);
        m_sprite->PaintFrame(41, x, 65, 0);
        if (m_weapon->getWeaponType() == 10 && clip > 0)
            drawNumber(clip - 1, x, 65, -2);
        else
            drawNumber(clip, x, 65, -2);
    }
}
