// Teleport.cpp: one source for the retail translation unit Teleport.cpp (STT_FILE
// #13255, retail path sources/Game/Gangstar/Teleport.cpp), verified in per-TU mode
// (miami_tu_v1). It merges the former units TeleportAccessors, TeleportUnlock,
// TeleportLoad and TeleportDestructors on one class view. Functions appear in retail
// address order.
//
// Not selected here: Update, PairUpTeleports, the constructors and the static
// initializer (not reconstructed yet).
//
// The destructor empties the teleport list through a local IPA clone of
// vector<Teleport*>::resize (the list and the size 0 folded away);
// teleportsResizeToEmpty stands in for it (a local extra whose linked bytes and
// relocations are verified equal to the clone's; uncredited).
//
// Reconstructed from Miami retail assembly. Class view: offsets are those of the
// retail loads and stores; gaps are unobserved; uncalled virtuals are placeholders.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T X, Y, Z;
};
} // namespace core
} // namespace glitch

namespace Structs {
struct Checkpoint {
    char unknown0[80];
};
struct CheckpointTeleport : Checkpoint {
    int target; // +80
};
} // namespace Structs

class LevelObject;

class Camera {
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
    virtual const glitch::core::vector3d<float>& getAbsolutePosition() const; // +160
};

class CameraManager {
public:
    static CameraManager* getInstance();
    Camera* camera;
};

class MiniMap {
public:
    void registerForMapTracking(LevelObject* object, bool always);
    void deregisterForMapTracking(LevelObject* object);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    char unknown0[156];
    MiniMap* miniMap; // +156
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    virtual ~GameObjectManager();
    virtual void Remove(LevelObject* object);
    void Add(LevelObject* object, int list);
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
    virtual ~LevelObject();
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
    virtual glitch::core::vector3d<float> getPosition() const; // +92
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
    virtual void slot42(); // +168
    virtual void slot43(); // +172

    unsigned short flags;  // +4
    char unknown6[10];
    void* sceneNode;       // +16
};

class Checkpoint : public LevelObject {
public:
    virtual ~Checkpoint();
    void Load(const Structs::Checkpoint& data);

    char unknown20[56];
    int target;            // +76
};

class Teleport;

// The teleport list, a vector<Teleport*, GameAllocator<Teleport*> > (start, finish,
// end of storage).
struct TeleportList {
    Teleport** start;
    Teleport** finish;
    Teleport** endOfStorage;
};
extern TeleportList s_teleports;

// Stands in for the retail clone of s_teleports.resize(0, value), GCC's IPA
// specialisation with the list and the size folded in; its body reproduces the
// clone's code (resize to 0 is erase(begin(), end())).
void teleportsResizeToEmpty(Teleport* const& value);

class Teleport : public Checkpoint {
public:
    // Update is defined in this file but not reconstructed; declared first, it is the
    // key function and keeps the Teleport vtable out of this file.
    virtual void Update(int time);
    virtual ~Teleport();

    bool unlocked() const;
    void trigger(bool value);
    bool triggered() const;
    int getId();
    void unlock();
    void lock();
    void Load(const Structs::CheckpointTeleport& data);

private:
    char unknown80[16];
    bool isTriggered;      // +96
};

bool Teleport::unlocked() const
{
    return flags & 1;
}

void Teleport::trigger(bool) {}

bool Teleport::triggered() const
{
    return isTriggered;
}

int Teleport::getId()
{
    return 0;
}

// Unlocks a teleport: when it is more than 10000 units from the camera it is flagged
// and re-added to the object manager, otherwise its own handler runs; either way it
// is registered for minimap tracking.
void Teleport::unlock()
{
    glitch::core::vector3d<float> position = getPosition();
    const glitch::core::vector3d<float>& cameraPosition =
        CameraManager::getInstance()->camera->getAbsolutePosition();
    if ((position - cameraPosition).getLengthSQ() > 100000000.0f) {
        flags |= 1;
        GameObjectManager::s_gom->Remove(this);
        GameObjectManager::s_gom->Add(this, 1);
    } else {
        slot42();
    }
    MiniMap* miniMap = CHudManager::s_hudManager->miniMap;
    if (miniMap)
        miniMap->registerForMapTracking(this, false);
}

// Locks a teleport: it stops minimap tracking and runs its own handler.
void Teleport::lock()
{
    MiniMap* miniMap = CHudManager::s_hudManager->miniMap;
    if (miniMap)
        miniMap->deregisterForMapTracking(this);
    slot43();
}

// Loads the checkpoint data and target, registers with the minimap and attaches the
// scene node to the game's scene root.
void Teleport::Load(const Structs::CheckpointTeleport& data)
{
    Checkpoint::Load(data);
    target = data.target;
    MiniMap* miniMap = CHudManager::s_hudManager->miniMap;
    if (miniMap)
        miniMap->registerForMapTracking(this, false);
    Application::GetInstance()->scene->holder->root->addChild(sceneNode);
}

void teleportsResizeToEmpty(Teleport* const&)
{
    Teleport** finish = s_teleports.finish;
    Teleport** start = s_teleports.start;
    unsigned int size = finish - start;
    if (0 < size) {
        if (finish != start)
            s_teleports.finish = start;
    }
}

// A teleport stops minimap tracking and empties the teleport list.
Teleport::~Teleport()
{
    MiniMap* miniMap = CHudManager::s_hudManager->miniMap;
    if (miniMap)
        miniMap->deregisterForMapTracking(this);
    teleportsResizeToEmpty(0);
}
