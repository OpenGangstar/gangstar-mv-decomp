// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/input/COnFootControlHandler.cpp:93. See src/game/world/WCH-LICENSE.txt.
// Miami attaches only events 7, 8 and 13 and passes the event manager
// singleton directly. Player has its LevelObject base at +4.

class IEventReceiver {
public:
    virtual void onEvent();
};

class EventManager {
public:
    static EventManager* s_eventManager;
    bool detach(int type, IEventReceiver* receiver);
    bool attach(int type, IEventReceiver* receiver);
};

class LevelObject {
public:
    virtual void unknownLevelObjectSlot0();
};

class PlayerPrimary {
public:
    virtual void unknownPlayerSlot0();
};

class Shop {
public:
    void trigger(bool enter);
};

class Player : public PlayerPrimary, public LevelObject {
public:
    static Player* s_player;
    unsigned char unobserved8[0x70c - 8];
    Shop* closestShop;  // +0x70c
};

class Character {
public:
    unsigned char unobserved0[0x666];
    bool shopButtonHeld;  // +0x666
};

class HudTargetElement {
public:
    unsigned char unobserved0[100];
    LevelObject* target;  // +100
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void sniping();
    unsigned char unobserved0[156];
    HudTargetElement* targetElement;  // +156
};

struct EvVirtualButton {
    unsigned char unobserved0[8];
    int state;  // +8
};

class IControlHandler : public IEventReceiver {
public:
    virtual void unknownHandlerSlot1();
    virtual void unknownHandlerSlot2();
    virtual void unknownHandlerSlot3();
    virtual void unknownHandlerSlot4();
    virtual void unknownHandlerSlot5();
    virtual void unknownHandlerSlot6();
    virtual void unknownHandlerSlot7();
    virtual void unknownHandlerSlot8();
    virtual void setTarget(LevelObject* target);  // slot 9 (+36)

protected:
    template<bool (EventManager::*operation)(int, IEventReceiver*)>
    inline __attribute__((always_inline)) void updateOnFootEvents()
    {
        EventManager* events = EventManager::s_eventManager;
        (events->*operation)(7, this);
        (events->*operation)(8, this);
        (events->*operation)(13, this);
    }
};

class OnFootControlHandler : public IControlHandler {
public:
    void deactivate();
    void activate();
    void handleEnterShopButton(const EvVirtualButton* button);

    Character* character;  // +4
};

class SniperControlHandler : public IControlHandler {
public:
    void deactivate();
    void activate();
};

class CControlManager {
public:
    void init();
    void exitVehicle(bool enabled);
    void enter(int handler);

private:
    IControlHandler* m_activeHandler;   // +0
    OnFootControlHandler* m_onFoot;     // +4
    IControlHandler* m_driving;         // +8
    IControlHandler* m_flying;          // +12
    SniperControlHandler* m_sniper;     // +16
    unsigned char unknown20[6];
    bool m_enabled;                     // +26
};

void OnFootControlHandler::deactivate()
{
    updateOnFootEvents<&EventManager::detach>();
}

void OnFootControlHandler::activate()
{
    updateOnFootEvents<&EventManager::attach>();
}

void SniperControlHandler::deactivate()
{
    updateOnFootEvents<&EventManager::detach>();
}

void SniperControlHandler::activate()
{
    CHudManager::s_hudManager->sniping();
    updateOnFootEvents<&EventManager::attach>();
}

void OnFootControlHandler::handleEnterShopButton(const EvVirtualButton* button)
{
    switch (button->state) {
    case 2: {
        Shop* shop = Player::s_player->closestShop;
        if (shop)
            shop->trigger(true);
        break;
    }
    case 1:
    case 3:
        break;
    default:
        character->shopButtonHeld = false;
        break;
    }
}

void CControlManager::init()
{
    m_onFoot->setTarget(Player::s_player);
    m_sniper->setTarget(Player::s_player);
    m_activeHandler = m_onFoot;
}

void CControlManager::exitVehicle(bool enabled)
{
    m_enabled = enabled;
    CHudManager* hud = CHudManager::s_hudManager;
    LevelObject* player = Player::s_player;
    HudTargetElement* element = hud->targetElement;
    if (element)
        element->target = player;
    enter(0);
}
