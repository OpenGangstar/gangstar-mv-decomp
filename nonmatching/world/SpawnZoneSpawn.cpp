// Near miss for SpawnZone::spawn(const SpawnPointInfo&), retail 0x32d9c0, 904 bytes.
// It compiles in src/game/world/SpawnPoint.cpp with the declarations below added to that
// file's views. See SpawnZoneSpawn.md.

extern "C" long lrand48();
extern "C" void* memcpy(void* destination, const void* source, unsigned int size);
extern unsigned char s_metatypesCount[];
int GetMetatype(int index);

// Added to GameObjectManager:
//     static bool isCop(int metatype);
//     static bool isVehicle(const LevelObject* object);
//     void spawnNPCInVehicle(Vehicle* vehicle, int metatype);
// Added to Vehicle: void setSpeed();
// Added to Player: Vehicle* lastVehicle at +1800 (from the start of Player).
// Added to SpawnPoint: int _getCopMetatype(int wantedLevel) const;
// Added to SpawnZone: void spawn(const SpawnPointInfo& info);
// LevelObject::animator (+16) is an IObjectAnimator*.

// Animator slots observed through the vtable: +184 switches it on.
class IObjectAnimator {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40(); virtual void slot41(); virtual void slot42(); virtual void slot43();
    virtual void slot44(); virtual void slot45();
    virtual void setEnabled(bool enabled); // +184
};

class AchievementManager {
public:
    bool IsAchievementCompleted(int achievement);

    static AchievementManager* s_achievementManager;
};

// Tries the zone's metatypes in random order and spawns the first one that is allowed at the
// point: not the player's own model, no late police models at low wanted levels, no locked
// parked cars. Vehicles get a driver unless they are parked.
void SpawnZone::spawn(const SpawnPointInfo& info)
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    int index = metatype;
    if (kind == 16 || kind == 17 || kind == 5)
        index = info.owner->metatype;
    unsigned char metatypes[64];
    unsigned int count = s_metatypesCount[index];
    if (count > 64)
        count = 64;
    unsigned int candidates = count;
    if (count >= 64)
        candidates = 64;
    memcpy(metatypes, s_spawnMetatypes[index], count);
    std::random_shuffle(metatypes, metatypes + candidates);
    Player* player = Player::s_player;
    Vehicle* vehicle = player->getVehicle();
    if (!vehicle)
        vehicle = player->lastVehicle;
    const int playerMetatype = vehicle ? vehicle->GetMetatype() : -1;
    // Branch hint: an empty metatype list is the cold path.
    if (__builtin_expect(candidates != 0, 1)) {
    AchievementManager* achievements = AchievementManager::s_achievementManager;
    for (unsigned int i = 0; i < candidates; ++i) {
        int candidate = ::GetMetatype(metatypes[i]);
        if (kind == 16) {
            _initRoadBlock(info, candidate);
            return;
        }
        if (playerMetatype == candidate)
            continue;
        const int level = WantedLevelManager::getInstance()->getLevel();
        const int spawnKind = s_metatypesSpawnCst[metatype]->kind;
        if (s_spawnedCops < level && (spawnKind == 8 || spawnKind == 3 || spawnKind == 5) && (i & 1)) {
            const int cop = _getCopMetatype(level);
            if (cop >= 0)
                candidate = cop;
        }
        if (candidate == 61 && level <= 2)
            continue;
        if (level <= 3 && (candidate == 91 || candidate == 92))
            continue;
        if (level <= 4 && (candidate == 190 || candidate == 191))
            continue;
        if (kind == 17) {
            if (candidate == 64) {
                if (!achievements->IsAchievementCompleted(24))
                    return;
            } else if (candidate == 193) {
                if (!achievements->IsAchievementCompleted(25))
                    return;
            }
        }
        if (level == 0 && GameObjectManager::isCop(candidate)
            && (s_spawnedCops || lrand48() % 100 >= 50))
            continue;
        LevelObject* object = getSpawnObject(candidate);
        if (object) {
        gom->AddGameObjectOfType(kind);
        object->setType(kind);
        vector3df place(info.position);
        // Branch hint: moving cars are the hot path.
        if (__builtin_expect(kind == 3, 1)) {
            place = GetMovingCarPos(info, (float)(glitch::os::Randomizer::rand() % 100),
                                    glitch::os::Randomizer::rand() % info.laneCount);
        }
        object->setRotation(info.rotation);
        object->setPosition(place);
        object->activate();
        object->setRotation(info.rotation);
        object->setPosition(place);
        object->physics->Init(info.surface, info.triangle, object->getPosition());
        object->setPosition(place);
        if (GameObjectManager::isVehicle(object)) {
            if (object->node) {
                object->node->setRotation(info.rotation);
                object->node->setPosition(place);
            }
            if (s_metatypesSpawnCst[metatype]->kind != 17) {
                static_cast<Vehicle*>(object)->setSpeed();
                object->animator->setEnabled(true);
                GameObjectManager::s_gom->spawnNPCInVehicle(static_cast<Vehicle*>(object), -1);
            }
        }
        object->GetMetatype();
        if (object->name)
            delete[] object->name;
        object->name = 0;
        return;
        }
    }
    }
}
