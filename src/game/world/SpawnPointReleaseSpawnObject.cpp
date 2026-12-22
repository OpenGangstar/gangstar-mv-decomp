// Reconstructed from Miami retail assembly.
// Returns a spawned object to the pool (when flagged as pooled) and keeps the
// spawned-cop count in step.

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
    virtual int getObjectType();

    unsigned short flags; // +4
};

class GameObjectManager {
public:
    void RemoveGameObjectOfType(int type);
    static bool isCop(LevelObject* object);

    static GameObjectManager* s_gom;
};

extern LevelObject* s_spawnPool[];

class SpawnPoint {
public:
    static void releaseSpawnObject(LevelObject* object);

    static unsigned char s_spawnedCops;
};

void SpawnPoint::releaseSpawnObject(LevelObject* object)
{
    GameObjectManager::s_gom->RemoveGameObjectOfType(object->getObjectType());
    if (!(object->flags & 0x100))
        return;
    for (int i = 0; i < 256; ++i) {
        if (!s_spawnPool[i]) {
            s_spawnPool[i] = object;
            if (GameObjectManager::isCop(object) && s_spawnedCops)
                --s_spawnedCops;
            return;
        }
    }
}
