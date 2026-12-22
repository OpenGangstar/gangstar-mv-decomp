// Adapted from gangstar-wch-decomp 69988911, src/game/app/GSFade.cpp:66. See src/game/world/WCH-LICENSE.txt.
// Miami's StateMachine time stamp is a double, so the countdown (+12) is
// updated in double precision, and every phase other than 1 is the fade-in.

class StateMachine {
public:
    static StateMachine* getInstance();
    double getTimeStamp() const;
    void popState();
};

class Vehicle {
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
    virtual void UpdateCarSounds();  // slot 52 (+208)

    void mobilize();
};

class GSFade {
public:
    void update(StateMachine* machine);

private:
    void* vtable;
    int phase;       // +4
    int duration;    // +8
    int remaining;   // +12
    Vehicle* vehicle;  // +16
};

void GSFade::update(StateMachine* machine)
{
    if (vehicle)
        vehicle->UpdateCarSounds();
    remaining -= machine->getTimeStamp();
    switch (phase) {
    default:
        if (remaining < 0) {
            phase = 1;
            remaining = 250;
            duration = 250;
        }
        break;
    case 1:
        if (remaining < 0) {
            if (vehicle)
                vehicle->mobilize();
            StateMachine::getInstance()->popState();
        }
        break;
    }
}
