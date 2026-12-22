// Reconstructed from Miami retail assembly (Helicopter and Moto impact sound
// selection). No WCH counterpart exists for these bodies.
// Bionic's rand() is lrand48().

extern "C" long lrand48();

static inline int rand()
{
    return (int)lrand48();
}

class Vehicle {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual int getSmallImpactSound();  // +0xd4
    virtual int getMediumImpactSound(); // +0xd8
};

class Helicopter : public Vehicle {
public:
    int getImpactSound(float force, int material, Vehicle* other);

    static const int s_heliImpactSounds[3];
    static const int s_pedImpactSounds[3];
};

class Moto : public Vehicle {
public:
    int getImpactSound(float force, int material, Vehicle* other);

    static const int s_motoImpactSounds[3];
};

int Helicopter::getImpactSound(float, int material, Vehicle*)
{
    if (material == 8)
        return s_pedImpactSounds[rand() % 3];
    return s_heliImpactSounds[rand() % 3];
}

int Moto::getImpactSound(float force, int, Vehicle* other)
{
    if (other) {
        if (force > 30.0f)
            return getMediumImpactSound();
        return getSmallImpactSound();
    }
    return s_motoImpactSounds[rand() % 3];
}
