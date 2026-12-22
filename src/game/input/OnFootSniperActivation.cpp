// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/input/COnFootControlHandler.cpp:93. See src/game/world/WCH-LICENSE.txt.
// Miami attaches only events 7, 8 and 13 and passes the event manager
// singleton directly. Player has its LevelObject base at +4.
// CControlManager::init and exitVehicle moved to the CControlManager.cpp TU unit.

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
};

    updateOnFootEvents<&EventManager::attach>();
}
