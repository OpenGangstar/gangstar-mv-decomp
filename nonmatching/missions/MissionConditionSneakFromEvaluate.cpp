// MissionConditionSneakFrom::evaluate (nonmatching).
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; class and field names are provisional.
// Spotter is a secondary base at offset 4 of Player. Each class declares an
// undefined virtual first, so no vtable is emitted.

class Spotter {
public:
    virtual void spotterKeyFunction();
};

class PrimaryBase {
public:
    virtual void primaryKeyFunction();
};

class Player : public PrimaryBase, public Spotter {
public:
    virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6();
    virtual void slot7(); virtual void slot8(); virtual void slot9();
    virtual void slot10(); virtual void slot11(); virtual void slot12();
    virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16();
    virtual Spotter* getSpotter();  // +68

    static Player* s_player;
};

class Target {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16(); virtual void slot17();
    virtual void slot18(); virtual void slot19(); virtual void slot20();
    virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27(); virtual void slot28(); virtual void slot29();
    virtual void slot30(); virtual void slot31(); virtual void slot32();
    virtual void slot33();
    virtual bool isDead();          // +136

    unsigned char unknown4[0x64c - 0x4];
    Spotter* spotter;               // +1612
};

class MissionCondition {
public:
    virtual void conditionKeyFunction();
};

class MissionConditionSneakFrom : public MissionCondition {
public:
    bool evaluate(int dt);

private:
    Target* target;                 // +4
    int timer;                      // +8
    bool spotted;                   // +12
};

bool MissionConditionSneakFrom::evaluate(int dt)
{
    if (target && target->isDead())
        return false;
    if (spotted) {
        timer -= dt;
    } else {
        Spotter* spotter = target->spotter;
        if (spotter == Player::s_player
            || (spotter && Player::s_player->getSpotter() == spotter)) {
            spotted = true;
            timer = 2000;
        }
    }
    if (!spotted)
        return true;
    return timer > 0;
}
