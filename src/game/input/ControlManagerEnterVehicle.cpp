// Reconstructed from Miami retail assembly.
// CControlManager::enterVehicle syncs the HUD radio toggle with
// Vehicle::s_radioOn, points the minimap at the vehicle and switches to
// the driving or flying handler depending on the vehicle's level-object
// type (6 = helicopter).

class LevelObject {
public:
    static unsigned char s_type[];
    virtual void unknownLevelObjectSlot0();
    unsigned char unobserved4[32];
    unsigned char typeId;  // +36
};

class Vehicle : public LevelObject {
public:
    static bool s_radioOn;
};

class Character {
public:
    virtual void unknownCharacterSlot0();
    virtual void unknownCharacterSlot1();
    virtual void unknownCharacterSlot2();
    virtual void unknownCharacterSlot3();
    virtual void unknownCharacterSlot4();
    virtual void unknownCharacterSlot5();
    virtual void unknownCharacterSlot6();
    virtual void unknownCharacterSlot7();
    virtual void unknownCharacterSlot8();
    virtual void unknownCharacterSlot9();
    virtual void unknownCharacterSlot10();
    virtual void unknownCharacterSlot11();
    virtual void unknownCharacterSlot12();
    virtual void unknownCharacterSlot13();
    virtual void unknownCharacterSlot14();
    virtual void unknownCharacterSlot15();
    virtual void unknownCharacterSlot16();
    virtual void unknownCharacterSlot17();
    virtual void unknownCharacterSlot18();
    virtual void unknownCharacterSlot19();
    virtual void unknownCharacterSlot20();
    virtual void unknownCharacterSlot21();
    virtual void unknownCharacterSlot22();
    virtual void unknownCharacterSlot23();
    virtual void unknownCharacterSlot24();
    virtual void unknownCharacterSlot25();
    virtual void unknownCharacterSlot26();
    virtual void unknownCharacterSlot27();
    virtual void unknownCharacterSlot28();
    virtual void unknownCharacterSlot29();
    virtual void unknownCharacterSlot30();
    virtual void unknownCharacterSlot31();
    virtual void unknownCharacterSlot32();
    virtual void unknownCharacterSlot33();
    virtual void unknownCharacterSlot34();
    virtual void unknownCharacterSlot35();
    virtual void unknownCharacterSlot36();
    virtual void unknownCharacterSlot37();
    virtual void unknownCharacterSlot38();
    virtual void unknownCharacterSlot39();
    virtual void unknownCharacterSlot40();
    virtual void unknownCharacterSlot41();
    virtual void unknownCharacterSlot42();
    virtual void unknownCharacterSlot43();
    virtual void unknownCharacterSlot44();
    virtual void unknownCharacterSlot45();
    virtual void unknownCharacterSlot46();
    virtual void unknownCharacterSlot47();
    virtual void unknownCharacterSlot48();
    virtual void unknownCharacterSlot49();
    virtual void unknownCharacterSlot50();
    virtual void unknownCharacterSlot51();
    virtual void unknownCharacterSlot52();
    virtual void unknownCharacterSlot53();
    virtual void unknownCharacterSlot54();
    virtual void unknownCharacterSlot55();
    virtual void unknownCharacterSlot56();
    virtual void unknownCharacterSlot57();
    virtual void unknownCharacterSlot58();
    virtual void unknownCharacterSlot59();
    virtual void unknownCharacterSlot60();
    virtual void unknownCharacterSlot61();
    virtual void unknownCharacterSlot62();
    virtual void unknownCharacterSlot63();
    virtual void unknownCharacterSlot64();
    virtual void unknownCharacterSlot65();
    virtual void unknownCharacterSlot66();
    virtual Vehicle* getVehicle();          // slot 67 (+268)
    virtual void unknownCharacterSlot68();
    virtual void unknownCharacterSlot69();
    virtual void unknownCharacterSlot70();
    virtual void unknownCharacterSlot71();
    virtual void unknownCharacterSlot72();
    virtual void unknownCharacterSlot73();
    virtual void unknownCharacterSlot74();
    virtual void unknownCharacterSlot75();
    virtual void unknownCharacterSlot76();
    virtual void unknownCharacterSlot77();
    virtual void unknownCharacterSlot78();
    virtual void unknownCharacterSlot79();
    virtual void unknownCharacterSlot80();
    virtual void unknownCharacterSlot81();
    virtual void unknownCharacterSlot82();
    virtual void unknownCharacterSlot83();
    virtual void stopActions();             // slot 84 (+336)
};

class RadioToggle {
public:
    unsigned char unobserved0[96];
    bool toggled;  // +96
};

class RadioButton {
public:
    unsigned char unobserved0[116];
    unsigned int flags;  // +116; 1 = muted
};

class MinimapTarget {
public:
    unsigned char unobserved0[100];
    LevelObject* target;  // +100
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    unsigned char unobserved0[116];
    RadioToggle* radioToggle;   // +116
    RadioButton* radioButton;   // +120
    unsigned char unobserved124[32];
    MinimapTarget* miniMap;     // +156
};

class IControlHandler {
public:
    virtual void unknownHandlerSlot0();
    virtual void unknownHandlerSlot1();
    virtual void unknownHandlerSlot2();
    virtual void unknownHandlerSlot3();
    virtual void unknownHandlerSlot4();
    virtual void unknownHandlerSlot5();
    virtual void unknownHandlerSlot6();
    virtual void unknownHandlerSlot7();
    virtual void unknownHandlerSlot8();
    virtual void setTarget(LevelObject* target);  // slot 9 (+36)
};

class CControlManager {
public:
    void enterVehicle(Character* character, Vehicle* vehicle, bool enabled);
    void enter(int handler);

private:
    IControlHandler* m_activeHandler;   // +0
    IControlHandler* m_onFoot;          // +4
    IControlHandler* m_driving;         // +8
    IControlHandler* m_flying;          // +12
    IControlHandler* m_sniper;          // +16
    unsigned char unknown20[6];
    bool m_enabled;                     // +26
    bool m_inVehicle;                   // +27
};

void CControlManager::enterVehicle(Character* character, Vehicle* vehicle, bool enabled)
{
    m_enabled = enabled;
    m_inVehicle = true;
    character->stopActions();
    CHudManager* hud = CHudManager::s_hudManager;
    if (character->getVehicle()->s_radioOn) {
        hud->radioToggle->toggled = true;
        hud->radioButton->flags &= ~1;
    } else {
        hud->radioToggle->toggled = false;
        hud->radioButton->flags |= 1;
    }
    hud = CHudManager::s_hudManager;
    Vehicle* current = character->getVehicle();
    if (hud->miniMap)
        hud->miniMap->target = current;
    if (LevelObject::s_type[vehicle->typeId] == 6) {
        m_flying->setTarget(vehicle);
        enter(2);
    } else {
        m_driving->setTarget(vehicle);
        enter(1);
    }
}
