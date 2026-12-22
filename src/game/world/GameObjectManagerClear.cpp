// Reconstructed from Miami retail assembly.
// Clears the three tracked lists, then deletes the singleton.

class GameObjectList {
public:
    void Clear();

private:
    void* vtable;
    void* head;
    int count;
};

class GameObjectManager {
public:
    virtual ~GameObjectManager();
    void Clear();

    static GameObjectManager* s_gom;

private:
    char unknown4[1044];
    GameObjectList vehicles;   // +1048
    GameObjectList characters; // +1060
    GameObjectList others;     // +1072
};

void GameObjectManager::Clear()
{
    if (s_gom) {
        vehicles.Clear();
        characters.Clear();
        others.Clear();
    }
    delete this;
    s_gom = 0;
}
