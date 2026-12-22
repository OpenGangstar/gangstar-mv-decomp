// Reconstructed from Miami retail assembly.
// Partial Miami ABI view of GameObjectManager. Frees the metatype name table
// and the two lookup buffers, then destroys the three tracked lists. The
// destructor is the key function, so the four-slot vtable is emitted here.

class LevelObject;

class GameObjectList {
public:
    ~GameObjectList();

private:
    void* vtable;
    void* head;
    int count;
};

class GameObjectManager {
public:
    virtual ~GameObjectManager();
    virtual void Remove(LevelObject* object);
    virtual void RemoveAndDestroy(LevelObject* object);

private:
    char unknown4[1028];
    int nameCount;      // +1032
    char** names;       // +1036
    char* unknown1040;  // +1040
    char* unknown1044;  // +1044
    GameObjectList vehicles;   // +1048
    GameObjectList characters; // +1060
    GameObjectList others;     // +1072
};

GameObjectManager::~GameObjectManager()
{
    for (int i = 0; i < nameCount; i++) {
        char*& name = names[i];
        delete[] name;
        name = 0;
    }
    delete[] names;
    names = 0;
    delete[] unknown1040;
    unknown1040 = 0;
    delete[] unknown1044;
    unknown1044 = 0;
}
