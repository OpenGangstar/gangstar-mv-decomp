// Reconstructed from Miami retail assembly. The stick event carries the
// direction at +8 and the deflection at +12; a stick with no deflection is
// ignored (handleStickReleased resets it).

struct EvStickMove {
    unsigned char unobserved0[8];
    float angle;     // +8
    float strength;  // +12
};

class Character {
public:
    virtual ~Character();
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
    virtual void unknownCharacterSlot67();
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
    virtual void unknownCharacterSlot84();
    virtual void unknownCharacterSlot85();
    virtual void unknownCharacterSlot86();
    virtual void unknownCharacterSlot87();
    virtual void unknownCharacterSlot88();
    virtual void unknownCharacterSlot89();
    virtual void unknownCharacterSlot90();
    virtual void unknownCharacterSlot91();
    virtual void unknownCharacterSlot92();
    virtual void unknownCharacterSlot93();
    virtual void unknownCharacterSlot94();
    virtual void setStick(float angle, float strength);  // slot 95 (+380)
};

class OnFootControlHandler {
public:
    void handleStickMove(const EvStickMove* event);

    void* vtable;
    Character* character;  // +4
};

class SniperControlHandler {
public:
    void handleStickMove(const EvStickMove* event);

    void* vtable;
    Character* character;  // +4
};

void OnFootControlHandler::handleStickMove(const EvStickMove* event)
{
    float strength = event->strength;
    if (strength > 0.0f)
        character->setStick(event->angle, strength);
}

void SniperControlHandler::handleStickMove(const EvStickMove* event)
{
    float strength = event->strength;
    if (strength > 0.0f)
        character->setStick(event->angle, strength);
}
