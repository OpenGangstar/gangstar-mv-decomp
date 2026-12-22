// Reconstructed from Miami retail assembly.
// Loads the checkpoint data and target, registers with the minimap and
// attaches the scene node to the game's scene root.

namespace Structs {
struct Checkpoint {
    char unknown0[80];
};
struct CheckpointTeleport : Checkpoint {
    int target; // +80
};
} // namespace Structs

class LevelObject;

class MiniMap {
public:
    void registerForMapTracking(LevelObject* object, bool always);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    char unknown0[156];
    MiniMap* miniMap; // +156
};

class SceneRoot {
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
    virtual void addChild(void* node);
};

struct SceneManagerHolder {
    int unknown0;
    SceneRoot* root; // +4
};

struct GameScene {
    char unknown0[28];
    SceneManagerHolder* holder; // +28
};

class Application {
public:
    static Application* GetInstance();

    char unknown0[0x179bc];
    GameScene* scene; // +0x179bc
};

class LevelObject {
public:
    char unknown0[16];
    void* sceneNode; // +16
};

class Checkpoint : public LevelObject {
public:
    void Load(const Structs::Checkpoint& data);

    char unknown20[56];
    int target; // +76
};

class Teleport : public Checkpoint {
public:
    void Load(const Structs::CheckpointTeleport& data);
};

void Teleport::Load(const Structs::CheckpointTeleport& data)
{
    Checkpoint::Load(data);
    target = data.target;
    MiniMap* miniMap = CHudManager::s_hudManager->miniMap;
    if (miniMap)
        miniMap->registerForMapTracking(this, false);
    Application::GetInstance()->scene->holder->root->addChild(sceneNode);
}
