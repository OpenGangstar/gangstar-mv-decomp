// Reconstructed from Miami retail assembly.
// Counts how many pooled instances each metatype needs (one per spawnable
// metatype, plus fixed counts for a few special metatypes), then creates
// them, marks them pooled, frees their names and deactivates them.
// Uncalled virtuals are placeholders.

extern "C" void* memset(void* destination, int value, unsigned int size);

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : x(x), y(y), z(z) {}
    T x, y, z;
};
} // namespace core
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
} // namespace ps
} // namespace glitch

namespace gameloft {
namespace ai {
// Header tables of the AI vehicle state transitions. The header wraps
// each in a table object with a dynamic initialiser, so GCC keeps them in
// this translation unit's anchored .rodata block.
static const int civ_vehicle_trans[9] = {0, 2, 3, 1, 0, 1, 1, 2, 3};
static const int cop_vehicle_trans[33] = {1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
                                          5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1};
static const int scripted_vehicle_trans[18] = {1, 0, 1, 1, 2, 1, 5, 0, 5,
                                               5, 6, 3, 3, 7, 5, 3, 5, 7};
struct VehicleTransitions {
    VehicleTransitions(const int* table, int count) : table(table), count(count) {}
    const int* table;
    int count;
};
static const VehicleTransitions civ_vehicle(civ_vehicle_trans, 9);
static const VehicleTransitions cop_vehicle(cop_vehicle_trans, 33);
static const VehicleTransitions scripted_vehicle(scripted_vehicle_trans, 18);
} // namespace ai
} // namespace gameloft

class LevelObject {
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
    virtual void deactivate(); // +180
    int GetMetatype();

    unsigned short flags; // +4
    char unknown6[22];
    char* name; // +28
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    LevelObject* CreateGameObjectFromMetatype(int metatype);
};

extern LevelObject* s_spawnPool[256];
extern unsigned char* s_spawnMetatypes[256];
extern unsigned char s_metatypesCount[256];

static inline int SpawnMetatypeCount(int type)
{
    return s_metatypesCount[type];
}

class SpawnPoint {
public:
    static void CreateAllSpawnInstances();
};

void SpawnPoint::CreateAllSpawnInstances()
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    int counts[256];
    memset(counts, 0, sizeof(counts));
    int extras[7][2] = {{90, 3}, {60, 3}, {91, 3}, {61, 11}, {190, 3}, {191, 3}, {4, 4}};
    for (int type = 0; type < 256; type++) {
        for (int i = 0; i < SpawnMetatypeCount(type); i++)
            counts[s_spawnMetatypes[type][i]] = 1;
    }
    for (int i = 0; i < 7; i++)
        counts[extras[i][0]] = extras[i][1];
    int offset = 0;
    for (int metatype = 0; metatype < 256; metatype++) {
        int count = counts[metatype];
        if (count <= 0)
            continue;
        LevelObject** slot = &s_spawnPool[offset];
        for (int i = 0; i < count; i++) {
            *slot = gom->CreateGameObjectFromMetatype(metatype);
            (*slot)->flags |= 256;
            (*slot)->GetMetatype();
            LevelObject* object = *slot;
            delete[] object->name;
            object->name = 0;
            (*slot++)->deactivate();
        }
        offset += count;
    }
}
