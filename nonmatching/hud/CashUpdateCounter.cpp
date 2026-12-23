// Cash::updateCounter (Miami; the Gangstar WCH counter in src/game/ui/Cash.cpp
// differs). WCH MIT notice retained in src/game/rendering/WCH-LICENSE.txt.
// When the HUD cash widget reports a change, the counter re-plans: it spreads
// the cash difference over 1.5 s (3 s to 4.5 s after now, or extends the end
// time when a count is running) in steps sized by the frame time. While
// running, the displayed value moves one step per update toward the player's
// money, in a direction set by the widget color. Names describe observed use
// only. Unnamed vtable slots are placeholders.

class Player {
public:
    static Player* s_player;

private:
    unsigned char beforeMoney[0x74c];

public:
    int money;                   // +0x74c
};

class Cash {
public:
    void updateCounter(double dt);
    int GetCash();
    void SetCash(int value);
    int getColor() const;

private:
    unsigned char before88[88];
    int displayed;               // +88
    unsigned char before117[25];
    bool counting;               // +117
    unsigned char pad118[2];
    unsigned int startTime;      // +120
    unsigned int endTime;        // +124
    unsigned int counter;        // +128
    int delta;                   // +132
    int step;                    // +136

public:
    bool changed;                // +140
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

private:
    unsigned char beforeCash[184];

public:
    Cash* cash;                  // +184
};

class ITimer {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual unsigned int getTime(); // vtable +0x10
};

class Device {
private:
    unsigned char beforeTimer[32];

public:
    ITimer* timer;               // +32
};

class Application {
public:
    static Application* GetInstance();

private:
    unsigned char beforeDevice[0x179bc];

public:
    Device* device;              // +0x179bc
};

void Cash::updateCounter(double dt)
{
    Player* player = Player::s_player;
    const unsigned int now = Application::GetInstance()->device->timer->getTime();

    if (CHudManager::s_hudManager->cash->changed) {
        delta = CHudManager::s_hudManager->cash->GetCash();
        unsigned int duration;
        if (!counting) {
            startTime = now + 3000;
            endTime = now + 4500;
            duration = 1500;
        } else {
            delta = delta - step * counter;
            if (now < startTime) {
                startTime = now + 3000;
                endTime = now + 4500;
                duration = 1500;
            } else {
                endTime = endTime + 3000;
                duration = endTime - now;
            }
        }
        counting = true;
        step = static_cast<int>(delta / (duration / dt));
        if (step == 0)
            step = 1;
        counter = 0;
        CHudManager::s_hudManager->cash->changed = false;
    }

    if (counting) {
        if (now >= endTime) {
            counting = false;
            return;
        }
        if (now < startTime)
            return;
        if (counter * step > static_cast<unsigned int>(delta))
            return;
        if (CHudManager::s_hudManager->cash->getColor() == 1)
            displayed = (player->money - delta) + counter * step;
        else if (CHudManager::s_hudManager->cash->getColor() == 2)
            displayed = player->money + delta - step * counter;
        ++counter;
    } else {
        CHudManager::s_hudManager->cash->SetCash(0);
        displayed = player->money;
    }
}
