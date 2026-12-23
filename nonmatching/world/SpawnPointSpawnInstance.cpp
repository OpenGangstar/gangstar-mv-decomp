// Inactive research source; no credit. See SpawnPointSpawnInstance.md.
// Compiles inside src/game/world/SpawnPoint.cpp, before SpawnPoint::SpawnPoint(), with these
// additions to its class views:
//   LevelObject::animator as IObjectAnimator* (the class view in SpawnZoneSpawn.cpp);
//   GameObjectManager: static bool isVehicle(const LevelObject*);
//                      void spawnNPCInVehicle(Vehicle*, int);
//   Vehicle: void setSpeed();
//   SpawnPoint: void spawn(); int _getCopMetatype(int) const;
//   extern unsigned char s_metatypesCount[];

// Spawns one object of the point's metatype list, sometimes a police model while the wanted
// level allows more, or a road block at wanted level 5. Vehicles get a speed and a driver.
void SpawnPoint::spawn()
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    const int random = glitch::os::Randomizer::rand();
    int candidate = s_spawnMetatypes[metatype][random % s_metatypesCount[metatype]];
    const int level = WantedLevelManager::getInstance()->getLevel();
    if (s_metatypesSpawnCst[metatype]->kind == 16) {
        if (level == 5) {
            _initRoadBlock();
            return;
        }
    }
    if (s_spawnedCops < level && (random & 1)) {
        const int cop = _getCopMetatype(level);
        if (cop >= 0)
            candidate = cop;
    }
    LevelObject* object = getSpawnObject(candidate);
    if (!object)
        return;
    gom->AddGameObjectOfType(s_metatypesSpawnCst[metatype]->kind);
    object->setType(s_metatypesSpawnCst[metatype]->kind);
    object->activate();
    glitch::core::quaternion turn = rotation;
    object->setRotation(turn);
    vector3df place(position);
    object->setPosition(place);
    PhysicAttributes* physics = object->physics;
    physics->Init(physicsType, physicsFlags, object->getPosition());
    object->setPosition(place);
    if (GameObjectManager::isVehicle(object)) {
        object->node->setRotation(turn);
        object->node->setPosition(object->getPosition());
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
}
