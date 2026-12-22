// ArmorBar::update, reconstructed from Miami retail assembly.
// Player +1408 holds the armor value.

class Player {
public:
    static Player* s_player;

    unsigned char unobserved0[1408];
    int armor;  // +1408
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unobserved0[4];
    int currentMode;  // +4
    unsigned char unobserved8[4];
    int hiddenMode;   // +12
};

class Gauge {
public:
    void update(double elapsed);

protected:
    unsigned char unobserved0[12];
    unsigned int flags;  // +12
    unsigned char unobserved16[72];
    int range;           // +88
    unsigned char unobserved92[4];
    int value;           // +96
};

class ArmorBar : public Gauge {
public:
    void update(double elapsed);
};

void ArmorBar::update(double elapsed)
{
    Player* player = Player::s_player;
    if (player) {
        int armor = player->armor;
        value = range + armor * range / -200;
        if (armor > 0 && CHudManager::s_hudManager->currentMode != CHudManager::s_hudManager->hiddenMode)
            flags |= 1;
        else
            flags &= ~1;
    } else {
        flags &= ~1;
    }
    Gauge::update(elapsed);
}
