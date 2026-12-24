// Reconstructed from Miami retail assembly (SpawnZone.cpp).
// A zone may spawn while its metatype is under the zone's limit (night
// limit after dark, phone-performance caps for some zone kinds) and the
// world holds fewer than eight pedestrians and vehicles in total.

struct SpawnMetatypeConstants {
    int type;           // +0x00
    int defaultLimit;   // +0x04
};

extern SpawnMetatypeConstants* s_metatypesSpawnCst[];

struct PhonePerf {
    unsigned char unknown0[28];
    int maxZoneType3;   // +0x1c
    int maxZoneType8;   // +0x20
    int maxZoneType17;  // +0x24
};

extern PhonePerf gPhonePerf;

class DayTime {
public:
    int unknown0;
    int period;         // +0x04

    static DayTime s_dayTime;
};

class LevelObject {
public:
    virtual void v000();
    virtual void v004();
    virtual void v008();
    virtual void v00c();
    virtual void v010();
    virtual void v014();
    virtual void v018();
    virtual void v01c();
    virtual void v020();
    virtual void v024();
    virtual void v028();
    virtual void v02c();
    virtual void v030();
    virtual void v034();
    virtual void v038();
    virtual void v03c();
    virtual void v040();
    virtual void v044();
    virtual void v048();
    virtual void v04c();
    virtual void v050();
    virtual void v054();
    virtual void v058();
    virtual void v05c();
    virtual void v060();
    virtual void v064();
    virtual void v068();
    virtual void v06c();
    virtual void v070();
    virtual void v074();
    virtual void v078();
    virtual void v07c();
    virtual void v080();
    virtual void v084();
    virtual void v088();
    virtual void v08c();
    virtual void v090();
    virtual void v094();
    virtual void v098();
    virtual void v09c();
    virtual void v0a0();
    virtual void v0a4();
    virtual void v0a8();
    virtual void v0ac();
    virtual void v0b0();
    virtual void v0b4();
    virtual void v0b8();
    virtual void v0bc();
    virtual void v0c0();
    virtual void v0c4();
    virtual void v0c8();
    virtual void v0cc();
    virtual void v0d0();
    virtual void v0d4();
    virtual void v0d8();
    virtual void v0dc();
    virtual void v0e0();
    virtual void v0e4();
    virtual void v0e8();
    virtual void v0ec();
    virtual void v0f0();
    virtual void v0f4();
    virtual void v0f8();
    virtual void v0fc();
    virtual void v100();
    virtual void v104();
    virtual void v108();
    virtual int isSpawnCounted();    // +0x10c

    unsigned char unknown4[8];
    LevelObject* next;              // +0x0c
    unsigned char unknown10[20];
    unsigned char typeIndex;        // +0x24
    unsigned char unknown25[0x584 - 0x25];
    unsigned int flags;             // +0x584

    bool hasFlags(unsigned int mask) const { return (flags & mask) == mask; }

    static signed char s_type[];
};

class GameObjectManager {
public:
    LevelObject* GetFirst(int list);

    unsigned char unknown0[0x414];
    int* typeCounts;                // +0x414

    static GameObjectManager* s_gom;
};

class SpawnZone {
public:
    bool HasFreeSlot() const;

    unsigned char unknown0[40];
    int zoneType;                   // +0x28
    unsigned char metatype;         // +0x2c
    unsigned char unknown2d[0x88 - 0x2d];
    int limit;                      // +0x88
    int nightLimit;                 // +0x8c
};

bool SpawnZone::HasFreeSlot() const
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    SpawnMetatypeConstants* constants = s_metatypesSpawnCst[metatype];
    int type = constants->type;
    int* counts = gom->typeCounts;
    int count3 = counts[3];
    int count17 = counts[17];
    int count16 = counts[16];
    int count8 = counts[8];
    int current = counts[type];

    int zoneLimit = __builtin_expect(DayTime::s_dayTime.period == 3, 0) ? nightLimit : limit;
    int maxCount = constants->defaultLimit;
    if (zoneLimit >= 0)
        maxCount = zoneLimit;

    if (__builtin_expect(zoneType == 3, 0)) {
        maxCount = zoneLimit >= 0 ? zoneLimit : 4;
        if (maxCount > gPhonePerf.maxZoneType3)
            maxCount = gPhonePerf.maxZoneType3;
    } else if (zoneType == 17) {
        maxCount = zoneLimit >= 0 ? zoneLimit : 4;
        if (maxCount > gPhonePerf.maxZoneType17)
            maxCount = gPhonePerf.maxZoneType17;
    } else if (zoneType == 8) {
        maxCount = zoneLimit >= 0 ? zoneLimit : 4;
        if (maxCount > gPhonePerf.maxZoneType8)
            maxCount = gPhonePerf.maxZoneType8;
    }

    if (type == 16)
        return current < maxCount;

    int counted = 0;
    for (LevelObject* object = gom->GetFirst(0); object; object = object->next) {
        if (LevelObject::s_type[object->typeIndex] == 8 && object->hasFlags(0x400))
            counted += object->isSpawnCounted() != 0;
    }
    if (type == 8)
        current -= counted;
    if (current >= maxCount)
        return false;
    return count17 + count3 + count16 + count8 - counted < 8;
}
