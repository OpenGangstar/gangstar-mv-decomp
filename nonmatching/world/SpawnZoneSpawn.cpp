// Inactive research source; no credit. See SpawnZoneSpawn.md.
// Near miss for SpawnZone::spawn(const SpawnPointInfo&), retail 0x32d9c0, 908 bytes (form 26: 908, only the
// registers of three values differ).
// It goes into src/game/world/SpawnPoint.cpp between SpawnZone::_initRoadBlock and
// SpawnPoint::_initRoadBlock, with these additions to that file's views:
//   extern "C" long lrand48();
//   SpawnPointInfo:    unsigned char laneCount; at +1
//   GameObjectManager: static bool isCop(int metatype);
// The unsigned copy of the metatype and the empty constructor in front of getSpawnObject are
// inferred. They leave no instruction, but they keep the call out of the block where the police
// tests meet, and retail's block order needs that. The unsigned argument of isLocked is inferred
// as well: it changes only the SSA names, and with them the operand order of the loop compare.

class AchievementManager {
public:
    bool IsAchievementCompleted(int achievement);

    static AchievementManager* s_achievementManager;
};

// Two parked cars have to be unlocked by an achievement.
static inline bool isLocked(AchievementManager* achievements, unsigned int candidate)
{
    bool locked = false;
    if (candidate == 64) {
        if (!achievements->IsAchievementCompleted(24))
            locked = true;
    } else if (candidate == 193) {
        if (!achievements->IsAchievementCompleted(25))
            locked = true;
    }
    return locked;
}

template <class T> static inline T min_(T a, T b) { return a < b ? a : b; }

void SpawnZone::spawn(const SpawnPointInfo& info)
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    int index = spawnGroup;
    if (SpawnPoint::kind == 16 || SpawnPoint::kind == 17 || SpawnPoint::kind == 5)
        index = info.owner->metatype;
    unsigned char metatypes[64];
    unsigned int count = s_metatypesCount[index];
    count = min_(64u, count);
    const unsigned int candidates = count;
    count = min_(count, 64u);
    memcpy(metatypes, s_spawnMetatypes[index], count);
    std::random_shuffle(metatypes, metatypes + candidates);
    Player* player = Player::s_player;
    Vehicle* vehicle = player->getVehicle();
    if (!vehicle)
        vehicle = *reinterpret_cast<Vehicle**>(reinterpret_cast<char*>(player) + 1800);
    const int playerMetatype = vehicle ? vehicle->GetMetatype() : -1;
    // Branch hint: an empty metatype list is the cold path.
    if (__builtin_expect(candidates != 0, 1)) {
    AchievementManager* achievements = AchievementManager::s_achievementManager;
    for (unsigned int i = 0; i < candidates; ++i) {
        int candidate = ::GetMetatype(metatypes[i]);
        if (SpawnPoint::kind == 16) {
            _initRoadBlock(info, candidate);
            return;
        }
        if (playerMetatype == candidate)
            continue;
        const int level = WantedLevelManager::getInstance()->getLevel();
        const int spawnKind = s_metatypesSpawnCst[spawnGroup]->kind;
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
        if (SpawnPoint::kind == 17) {
            if (isLocked(achievements, candidate))
                return;
        }
        if (level == 0) {
            if (GameObjectManager::isCop(candidate)) {
                if (s_spawnedCops)
                    continue;
                if (lrand48() % 100 >= 50)
                    continue;
            }
        }
        const unsigned int metatype = candidate;
        vector3df place(glitch::core::noInit);
        LevelObject* object = getSpawnObject(metatype);
        if (object) {
        gom->AddGameObjectOfType(SpawnPoint::kind);
        object->setType(SpawnPoint::kind);
        place = info.position;
        // Branch hint: retail keeps the moving-car block inline.
        if (__builtin_expect(SpawnPoint::kind == 3, 1)) {
            place = GetMovingCarPos(info, (float)(glitch::os::Randomizer::rand() % 100),
                                    glitch::os::Randomizer::rand() % info.laneCount);
        }
        object->setRotation(info.rotation);
        object->setPosition(place);
        object->activate();
        object->setRotation(info.rotation);
        object->setPosition(place);
        PhysicAttributes* physics = object->physics;
        physics->Init(info.surface, info.triangle, object->getPosition());
        object->setPosition(place);
        if (GameObjectManager::isVehicle(object)) {
            if (object->node) {
                object->node->setRotation(info.rotation);
                object->node->setPosition(place);
            }
            if (s_metatypesSpawnCst[spawnGroup]->kind != 17) {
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
