// Teleport.cpp: one source for the retail translation unit Teleport.cpp (STT_FILE
// #13255, retail path sources/Game/Gangstar/Teleport.cpp), verified in per-TU mode
// (miami_tu_v1). It merges the former units TeleportAccessors, TeleportUnlock,
// TeleportLoad and TeleportDestructors on one class view. Functions appear in retail
// address order.
//
// The constructors are folded in from the misc-2 pool worker.
//
// The teleport list is an STLport vector. Its resize, _M_insert_overflow and
// _M_fill_insert_aux are only ever called on s_teleports, so GCC specialises each into
// a local IPA clone, as retail does. The clones are local extras (uncredited): resize
// and _M_insert_overflow are verified equal to retail, _M_fill_insert_aux is not matched.
//
// Reconstructed from Miami retail assembly. Class view: offsets are those of the
// retail loads and stores; gaps are unobserved; uncalled virtuals are placeholders.

void* CustomAlloc(unsigned int size);
void CustomFree(void* memory, int hint);
extern "C" unsigned int strlen(const char* text);
extern "C" int memcmp(const void* left, const void* right, unsigned int size);
extern "C" void* memmove(void* destination, const void* source, unsigned int size);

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
    int getDistanceFromSQ(const vector3d& other) const
    {
        return static_cast<int>((*this - other).getLengthSQ());
    }
    T X, Y, Z;
};
class quaternion;
} // namespace core
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
} // namespace glitch

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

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
    virtual void slot23(void* node);
    virtual void addChild(void* node);
};

struct SceneManagerHolder {
    int unknown0;
    SceneRoot* root; // +4
};

class Clock {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual unsigned int getTime();
};

struct GameScene {
    char unknown0[28];
    SceneManagerHolder* holder; // +28
    Clock* clock;               // +32
};

class Application {
public:
    static Application* GetInstance();

    char unknown0[0x179bc];
    GameScene* scene; // +0x179bc
};

// The virtual functions are those of the retail vtable, in its order.
class LevelObject {
public:
    virtual void* grabSceneNode(int id, void*** parameters);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode* node, int count, void** parameters);
    virtual ~LevelObject(); // +12
    virtual void aiSetSource(LevelObject* object);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject* object);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject* object);
    virtual LevelObject* aiGetTarget() const; // +40
    virtual void aiSetVehicle(LevelObject* object);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual glitch::core::vector3d<float> getTargetingOffset() const; // +60
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType(); // +80
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual glitch::core::vector3d<float> GetPosition() const; // +92
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const; // +100
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float>& position);
    virtual void SetRotation(const glitch::core::vector3d<float>& rotation);
    virtual void SetRotation(const glitch::core::quaternion& rotation);
    virtual void moveTo(LevelObject* object); // +120
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const; // +140
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual glitch::scene::ISceneNode* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int elapsed); // +160
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean(); // +180
    virtual int applyDamage(int amount, int type, LevelObject* source);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver* driver); // +200
    virtual void playSFX(int id);

    unsigned short flags;  // +4
    char unknown6[10];
    void* sceneNode;       // +16
    char unknown20[8];
    const char* name;      // +28
};

class Transformation : public LevelObject {
public:
    virtual void dropSceneNode();
    virtual ~Transformation();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float>& position);
    virtual void SetRotation(const glitch::core::vector3d<float>& rotation);
    virtual void SetRotation(const glitch::core::quaternion& rotation);
};

class Checkpoint : public Transformation {
public:
    Checkpoint();
    virtual void* grabSceneNode(int id, void*** parameters);
    virtual ~Checkpoint();
    virtual void SetPosition(const glitch::core::vector3d<float>& position);
    virtual bool isDead() const;
    virtual void Update(int elapsed);
    virtual void enable();
    virtual void show(); // +208
    virtual void hide();
    void Load(const Structs::Checkpoint& data);

    char unknown32[44];
    int target;            // +76
};

class Teleport;

template <class T> class GameAllocator {
public:
    T* allocate(unsigned int count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T* pointer) { CustomFree(pointer, 0); }
};

// STLport vector subset for trivially copyable elements.
struct __true_type {};
struct __false_type {};

static inline void* copyTrivial(const void* first, const void* last, void* result)
{
    unsigned int bytes = static_cast<const char*>(last) - static_cast<const char*>(first);
    return bytes ? static_cast<void*>(static_cast<char*>(memmove(result, first, bytes)) + bytes) : result;
}

static inline void* uninitializedCopyTrivial(const void* first, const void* last, void* result)
{
    // Retail calls memcpy here. The only caller, _M_fill_insert_aux, does not match yet,
    // and the unit may not import a function that only an unmatched local extra uses.
    if (last == first)
        return result;
    const unsigned int bytes = static_cast<const char*>(last) - static_cast<const char*>(first);
    return static_cast<char*>(memmove(result, first, bytes)) + bytes;
}

static inline void copyTrivialBackward(const void* first, const void* last, void* result)
{
    const int bytes = static_cast<const char*>(last) - static_cast<const char*>(first);
    if (bytes > 0)
        memmove(static_cast<char*>(result) - bytes, first, bytes);
}

template <class T> inline const T& maxOf(const T& a, const T& b)
{
    return a < b ? b : a;
}

template <class T> inline T* fillN(T* first, unsigned int count, const T& value)
{
    for (; count > 0; --count, ++first)
        *first = value;
    return first;
}

template <class T> inline T* uninitializedFillN(T* first, unsigned int count, const T& value)
{
    T* last = first + count;
    for (int n = last - first; n > 0; --n, ++first)
        *first = value;
    return last;
}

template <class T> inline void fill(T* first, T* last, const T& value)
{
    for (; first != last; ++first)
        *first = value;
}

namespace std {
template <class T, class A> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    // Library code; the static initializer takes its address.
    ~vector();
    T* begin() { return start; }
    T* end() { return finish; }
    unsigned int size() const { return static_cast<unsigned int>(finish - start); }
    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            _M_insert_overflow(finish, value, __true_type(), 1, true);
        }
    }
    void resize(unsigned int count, const T& value);

private:
    bool _M_is_inside(const T& value) const { return &value >= start && &value < finish; }
    void erase(T* first, T* last)
    {
        if (first == last)
            return;
        finish = static_cast<T*>(copyTrivial(last, finish, first));
    }
    void _M_fill_insert(T* position, unsigned int count, const T& value)
    {
        if (count != 0) {
            if (static_cast<unsigned int>(endOfStorage - finish) >= count)
                _M_fill_insert_aux(position, count, value, __false_type());
            else
                _M_insert_overflow(position, value, __true_type(), count, false);
        }
    }
    void _M_insert_overflow(T* position, const T& value, const __true_type&, unsigned int count, bool atEnd);
    void _M_fill_insert_aux(T* position, unsigned int count, const T& value, const __false_type&);

    T* start;
    T* finish;
    T* endOfStorage;
};

template <class T, class A>
void vector<T, A>::resize(unsigned int count, const T& value)
{
    if (count < size())
        erase(start + count, finish);
    else
        _M_fill_insert(finish, count - size(), value);
}

template <class T, class A>
void vector<T, A>::_M_insert_overflow(T* position, const T& value, const __true_type&, unsigned int count,
                                      bool atEnd)
{
    const unsigned int oldSize = size();
    unsigned int length = oldSize + maxOf(oldSize, count);
    T* newStart = A().allocate(length);
    T* newFinish = static_cast<T*>(copyTrivial(start, position, newStart));
    newFinish = fillN(newFinish, count, value);
    if (!atEnd)
        newFinish = static_cast<T*>(copyTrivial(position, finish, newFinish));
    A().deallocate(start);
    start = newStart;
    finish = newFinish;
    endOfStorage = newStart + length;
}

template <class T, class A>
void vector<T, A>::_M_fill_insert_aux(T* position, unsigned int count, const T& value, const __false_type&)
{
    if (_M_is_inside(value)) {
        T copy = value;
        _M_fill_insert_aux(position, count, copy, __false_type());
        return;
    }
    const unsigned int elementsAfter = finish - position;
    T* oldFinish = finish;
    if (elementsAfter > count) {
        uninitializedCopyTrivial(oldFinish - count, oldFinish, oldFinish);
        finish += count;
        copyTrivialBackward(position, oldFinish - count, oldFinish);
        fill(position, position + count, value);
    } else {
        finish = uninitializedFillN(finish, count - elementsAfter, value);
        uninitializedCopyTrivial(position, oldFinish, finish);
        finish += elementsAfter;
        fill(position, oldFinish, value);
    }
}
} // namespace std

class Teleport;

class Script {
public:
    enum eType { TYPE_0 };
    void run();
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    Script* getScript(int id, Script::eType type) const;
};

class Character : public LevelObject {
public:
    bool isInAVehicle() const;

    char unknown32[0x584 - 32];
    unsigned int state;                 // +0x584, bit 16 blocks teleports
    char unknown588[0x724 - 0x588];
    Teleport* teleport;                 // +0x724, the destination
};

class IMapTrackable {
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
};

class Player : public IMapTrackable, public Character {
public:
    static Player* s_player;
};

std::vector<Teleport*, GameAllocator<Teleport*> > s_teleports;
unsigned int s_teleportTimer;
bool s_teleportGateOpen;
unsigned int s_teleportTime = 1500;  // milliseconds

// The gate stays open for s_teleportTime after a teleport. The explicit instantiation
// declaration keeps this a call until the branches have been estimated.
template <class Scene> struct TeleportGate {
    static bool isOpen();
};
template <class Scene> inline bool TeleportGate<Scene>::isOpen()
{
    if (!s_teleportGateOpen)
        return false;
    return Application::GetInstance()->scene->clock->getTime() - s_teleportTimer < s_teleportTime;
}
extern template bool TeleportGate<GameScene>::isOpen();

class Teleport : public Checkpoint {
public:
    Teleport();
    // The key function: this file emits the Teleport vtable.
    virtual void Update(int time);
    virtual ~Teleport();

    static void PairUpTeleports();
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
    bool enabled;          // +97
    Teleport* partner;     // +100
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
    glitch::core::vector3d<float> position = GetPosition();
    const glitch::core::vector3d<float>& cameraPosition =
        CameraManager::getInstance()->camera->getAbsolutePosition();
    if ((position - cameraPosition).getLengthSQ() > 100000000.0f) {
        flags |= 1;
        GameObjectManager::s_gom->Remove(this);
        GameObjectManager::s_gom->Add(this, 1);
    } else {
        enable();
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
    disable();
}

// Pairs teleports whose names have the same length and share all but the last two or three
// characters: the partner is stored on the first one. The named start keeps the loaded
// vector start apart from the iterator, as retail does.
void Teleport::PairUpTeleports()
{
    Teleport** const first = s_teleports.begin();
    for (Teleport** it = first; it != s_teleports.end(); ++it) {
        for (Teleport** other = s_teleports.begin(); other != s_teleports.end(); ++other) {
            Teleport* teleport = *it;
            Teleport* candidate = *other;
            const char* name = teleport->name;
            const char* otherName = candidate->name;
            int length = strlen(name);
            int otherLength = strlen(otherName);
            if (length == otherLength && memcmp(name, otherName, length - 3) == 0 &&
                memcmp(name, otherName, length - 2) != 0)
                teleport->partner = candidate;
        }
    }
}

// Attaches the scene node while the camera is within 5000 units. A player on foot who
// comes within the radius is sent to the partner, which stays disabled until they leave it.
void Teleport::Update(int time)
{
    const float cameraDistance =
        (GetPosition() - CameraManager::getInstance()->camera->getAbsolutePosition()).getLengthSQ();
    if (!(flags & 2)) {
        if (__builtin_expect(cameraDistance <= 25000000.0f, 1)) {
            flags |= 2;
            Application::GetInstance()->scene->holder->root->slot23(sceneNode);
        }
    } else if (__builtin_expect(cameraDistance > 25000000.0f, 1)) {
        flags &= ~2;
        Application::GetInstance()->scene->holder->root->addChild(sceneNode);
    }
    if (!(flags & 2))
        return;

    Checkpoint::Update(time);
    const int distance = Player::s_player->GetPosition().getDistanceFromSQ(GetPosition());
    if (flags & 2) {
        const int radius = target;
        if (distance > 0 && radius * radius > distance) {
            partner->enabled = false;
            if (enabled && !Player::s_player->isInAVehicle() && static_cast<int>(Player::s_player->state << 15) >= 0) {
                s_teleportGateOpen = true;
                s_teleportTimer = Application::GetInstance()->scene->clock->getTime();
                enabled = false;
                static_cast<IMapTrackable*>(Player::s_player)->slot8();
                Player::s_player->teleport = partner;
                ScriptManager::getInstance()->getScript(106, Script::TYPE_0)->run();
                static_cast<IMapTrackable*>(Player::s_player)->slot8();
            }
        } else {
            enabled = true;
        }
    }
    if (!TeleportGate<GameScene>::isOpen())
        s_teleportGateOpen = false;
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

// A teleport starts unpaired and enabled and registers itself in the teleport list.
Teleport::Teleport() : isTriggered(false), enabled(true), partner(0)
{
    s_teleports.push_back(this);
}

// A teleport stops minimap tracking and empties the teleport list.
Teleport::~Teleport()
{
    MiniMap* miniMap = CHudManager::s_hudManager->miniMap;
    if (miniMap)
        miniMap->deregisterForMapTracking(this);
    s_teleports.resize(0, 0);
}
