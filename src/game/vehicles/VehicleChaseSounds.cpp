// Reconstructed from Miami retail assembly. Vehicle chase reset, menu
// cleanup and impact-sound selection.
// Offsets: +0x180 state flags (bit 29 keeps the current speed, bits 12/14
// are chase flags, bits 0-1 are cleared by menuCleanup), +0x1f8 and +0x264
// cleared by menuCleanup, +0x29c current speed.
// Virtual slots: +208 menu reset hook, +212/+216/+220 light/medium/heavy
// impact sounds.

class CarSounds {
public:
    static void UnregisterCallbacks();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int sound, int handle, float fade);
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
    virtual void resetForMenu();            // +208
    virtual int getLightImpactSound();      // +212
    virtual int getMediumImpactSound();     // +216
    virtual int getHeavyImpactSound();      // +220

    static int getSpawnInitialSpeed(int type);
    void stopSiren();

    void clearChase();
    void menuCleanup();
    int getImpactSound(float force, int material, Vehicle* other);
    void UnRegisterCarSoundsCallbacks();

private:
    unsigned char unknown004[0x180 - 0x004];
    unsigned int stateFlags;                // +0x180
    unsigned char unknown184[0x1f8 - 0x184];
    float unknown1f8;                       // +0x1f8
    unsigned char unknown1fc[0x264 - 0x1fc];
    float unknown264;                       // +0x264
    unsigned char unknown268[0x29c - 0x268];
    int currentSpeed;                       // +0x29c
};

void Vehicle::clearChase()
{
    stopSiren();
    int speed = getSpawnInitialSpeed(0);
    if (!(stateFlags & 0x20000000))
        currentSpeed = speed;
    stateFlags &= ~0x5000u;
}

void Vehicle::menuCleanup()
{
    SoundManager::getInstance()->stop(299, -1, 0.0f);
    SoundManager::getInstance()->stop(282, -1, 0.0f);
    unknown1f8 = 0.0f;
    unknown264 = 0.0f;
    stateFlags &= ~3u;
    resetForMenu();
}

int Vehicle::getImpactSound(float force, int material, Vehicle*)
{
    if (material == 8 || material == 11)
        return getLightImpactSound();
    if (force > 60.0f)
        return getHeavyImpactSound();
    if (force > 30.0f)
        return getMediumImpactSound();
    return getLightImpactSound();
}

void Vehicle::UnRegisterCarSoundsCallbacks()
{
    CarSounds::UnregisterCallbacks();
}
