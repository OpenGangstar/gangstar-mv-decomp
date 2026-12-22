// HealthBar::update, reconstructed from Miami retail assembly.
// The health queries are Character vtable slots 32 (+128) and 33 (+132);
// the earlier slots are placeholders for the unmodeled virtual functions.

#define VSLOT(n) virtual void slot##n();
#define VSLOT8(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) \
    VSLOT(n##4) VSLOT(n##5) VSLOT(n##6) VSLOT(n##7)

class PlayerBase {
public:
    virtual void playerBaseSlot0();
};

class Character {
public:
    VSLOT8(0) VSLOT8(1) VSLOT8(2) VSLOT8(3)
    virtual int getMaxHealth();  // +128
    virtual int getHealth();     // +132
};

class Player : public PlayerBase, public Character {
public:
    static Player* s_player;
};

class Gauge {
public:
    void update(double elapsed);
    void triggerFlash(int duration, int color);

protected:
    unsigned char unobserved0[88];
    int range;  // +88
    unsigned char unobserved92[4];
    int value;  // +96
};

class HealthBar : public Gauge {
public:
    void update(double elapsed);
};

void HealthBar::update(double elapsed)
{
    Player* player = Player::s_player;
    if (player) {
        if (player->getHealth() < 100)
            triggerFlash(250, -1);
        value = range - range * player->getHealth() / player->getMaxHealth();
        Gauge::update(elapsed);
    }
}
