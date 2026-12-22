// Reconstructed from Miami retail assembly.
// The game's tracked new forwards to CustomAlloc without a null check.

typedef unsigned int size_t;

void* CustomAlloc(size_t size, const char* file, int line, int type);

inline void* operator new(size_t size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

class GameObjectManager {
public:
    GameObjectManager();
    static void Setup();

    static GameObjectManager* s_gom;

private:
    char unknown0[1084];
};

void GameObjectManager::Setup()
{
    s_gom = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\World\\GameObjectManager.cpp", 105, 1)
        GameObjectManager;
}
