// Explosion.cpp: one source for the retail translation unit Explosion.cpp
// (STT_FILE #4235), verified in miami_tu_v1. It merges the bodies of the former
// per-function units ExplosionAnimCallback.cpp and CombatExplosionLoad.cpp on one
// ISceneNode view. Functions appear in retail address order.
// FactionsManager::getInstance is header-inline (WEAK in retail) and applyExplosionDamage
// calls it out of line, so it is marked noinline here; `used` keeps its place in the string
// pool. Retail builds this file with -fstack-protector.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/Explosion.cpp:28. See src/game/world/WCH-LICENSE.txt.
// loadExplosion is reconstructed from Miami retail assembly; its field names are
// provisional. setVisible is ISceneNode slot 18 (+72), matching the slot order in
// WeaponDestructors.cpp, and addChild is slot 23 (+92).

extern "C" long lrand48();
extern "C" double sqrt(double value);
extern "C" int sprintf(char* buffer, const char* format, ...);

namespace glitch {
namespace core {
template<class T> class CMatrix4;
template<class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
}
namespace io { class IAttributes; class SAttributeReadWriteOptions; }
namespace video { class IVideoDriver; }
namespace scene {

class ITimelineController {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void setTime(int time); // +12
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void setLoop(bool loop); // +64

    void setCallback(void (*function)(ITimelineController*, void*), void* data)
    {
        callback = function;
        callbackData = data;
    }

    int unknown4;
    void (*callback)(ITimelineController*, void*); // +8
    void* callbackData;                            // +12
    int startTime;                                 // +16
};

class ISceneNodeAnimator {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16();
    virtual ITimelineController* getTimelineController(); // +68
};

// The head node of an STLport list of animators.
struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* previous;
    ISceneNodeAnimator* value; // +8
};

struct AnimatorList {
    AnimatorListNode* first;
};

class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned);
    virtual void onUpdateTime(unsigned);
    virtual void render(void*);
    virtual unsigned getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool); // +72
    virtual void slot19(); virtual void slot20(); virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child); // +92
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40();
    virtual void setPosition(const core::vector3d<float>& position); // +164
    virtual void slot42(); virtual void slot43(); virtual void slot44(); virtual void slot45();
    virtual void updateAbsolutePosition(bool recursive);             // +184

    const AnimatorList& getAnimators() const;
};

}

namespace collada {
class CColladaFactory;
class CColladaDatabase {
public:
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file,
        bool shared, CColladaFactory* factory);
    static CColladaFactory DefaultFactory;
};
}
}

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

using glitch::scene::ISceneNode;

void ExplosionAnimCallback(glitch::scene::ITimelineController*, void* data)
{
    static_cast<glitch::scene::ISceneNode*>(data)->setVisible(false);
}

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

class FactionsManager {
public:
    FactionsManager();
    void init();
    bool isFriendly(int first, int second);

    // Created on first use through the tagged allocator and initialised once.
    __attribute__((used, noinline)) static FactionsManager* getInstance()
    {
        if (!s_factionsManager) {
            s_factionsManager = new ("..\\..\\..\\project_vs2008/..\\sources/Game/Gangstar/FactionsManager.h",
                                     49, 1) FactionsManager();
            s_factionsManager->init();
        }
        return s_factionsManager;
    }

    static FactionsManager* s_factionsManager;
};

// Box2D 2.0 views (zlib licence, Erin Catto): only the members used here.
struct b2Vec2 {
    float x, y;
};

struct b2AABB {
    b2Vec2 lowerBound, upperBound;
};

class LevelObject;

struct PhysicsBodyData {
    LevelObject* owner; // +0
};

class b2Body {
public:
    void* GetUserData() const { return userData; }

    unsigned char unknown0[144];
    void* userData; // +144
};

class b2Shape {
public:
    b2Body* GetBody() const { return body; }

    unsigned char unknown0[12];
    b2Body* body; // +12
};

class b2World {
public:
    int Query(const b2AABB& aabb, b2Shape** shapes, int maxCount);
};

class PhysicAttributes {
public:
    static b2World* s_world;
};

class LevelObject {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual glitch::core::vector3d<float> getPosition(); // +92
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40(); virtual void slot41(); virtual void slot42(); virtual void slot43();
    virtual void slot44(); virtual void slot45();
    virtual void applyDamage(int amount, int damageType, LevelObject* attacker); // +184

    static signed char s_type[];

    unsigned char unknown4[32];
    unsigned char objectType; // +36
};

class Character : public LevelObject {
public:
    bool isPlayer() const;
    void setOnFire();

    unsigned char unknown40[1432 - 40];
    int faction;              // +1432
    unsigned char unknown1436[1764 - 1436];
    bool onFire;              // +1764
};

class Vehicle : public LevelObject {
public:
    void setFireSwitch(bool enabled);
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
    static bool isCharacter(const LevelObject* object);
};

struct SceneContext {
    void* unknown0;
    ISceneNode* root;               // +4
};

struct DeviceContext {
    unsigned char unknown0[0x10];
    glitch::video::IVideoDriver* driver; // +16
    unsigned char unknown20[0x1c - 0x14];
    SceneContext* scene;            // +28
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    DeviceContext* device;          // +0x179bc
};

class Explosion {
public:
    static glitch::core::vector3d<float> updateShakeFx(int elapsed);
    static void loadExplosion(int type);
    static void drawExplosion(int type, const glitch::core::vector3d<float>& position,
                              glitch::core::vector3d<float> direction);

    static void applyExplosionDamage(LevelObject* source, LevelObject* attacker,
                                     glitch::core::vector3d<float> position, float radius,
                                     int damage, bool incendiary);

    static ISceneNode* s_explosion[2][3];
    static int s_curExplosion[2];
    static float s_cameraShakeTimer;
};

// Runs the camera shake timer down and returns a random offset that shrinks with it.
glitch::core::vector3d<float> Explosion::updateShakeFx(int elapsed)
{
    glitch::core::vector3d<float> shake(0.0f, 0.0f, 0.0f);
    if (s_cameraShakeTimer > 0.0f) {
        s_cameraShakeTimer = s_cameraShakeTimer - (float)elapsed;
        if (s_cameraShakeTimer < 0.0f)
            s_cameraShakeTimer = 0.0f;
        float x = (float)(lrand48() % 201 - 100) * 0.01f;
        float y = (float)(lrand48() % 201 - 100) * 0.01f;
        float z = (float)(lrand48() % 201 - 100) * 0.01f;
        const float scale = s_cameraShakeTimer * 0.1f;
        x *= scale;
        y *= scale;
        z *= scale;
        shake.X = x;
        shake.Y = y;
        shake.Z = z;
    }
    return shake;
}

static inline float clampFloat(float value, float low, float high)
{
    const float raised = value < low ? low : value;
    return raised < high ? raised : high;
}

// Damages every object around the explosion, less with the distance. An incendiary explosion
// reaches three times as far, spares vehicles three quarters of the damage and sets
// characters and vehicles on fire.
void Explosion::applyExplosionDamage(LevelObject* source, LevelObject* attacker,
                                     glitch::core::vector3d<float> position, float radius,
                                     int damage, bool incendiary)
{
    b2World* world = PhysicAttributes::s_world;
    b2Shape* shapes[100] = {0};
    b2AABB bounds;
    bounds.lowerBound.x = (position.X - radius) / 100.0f;
    bounds.lowerBound.y = (position.Y - radius) / 100.0f;
    bounds.upperBound.x = (radius + position.X) / 100.0f;
    bounds.upperBound.y = (radius + position.Y) / 100.0f;
    world->Query(bounds, shapes, 100);
    for (int i = 0; i < 100; ++i) {
        if (!shapes[i])
            break;
        PhysicsBodyData* data = static_cast<PhysicsBodyData*>(shapes[i]->GetBody()->GetUserData());
        if (!data || !data->owner || data->owner == source)
            continue;
        LevelObject* object = data->owner;
        if (incendiary) {
            const float range = radius * 3.0f;
            const float factor = clampFloat(
                (range - (object->getPosition() - source->getPosition()).getLength()) / range,
                0.0f, 1.0f);
            if (GameObjectManager::isVehicle(object))
                object->applyDamage((int)(damage * factor * 0.25f), 4, attacker);
            else
                object->applyDamage((int)(damage * factor), 4, attacker);
            if (GameObjectManager::isCharacter(object)) {
                Character* character = static_cast<Character*>(object);
                // Branch hint: characters are rarely on fire already.
                if (__builtin_expect(!character->onFire, 1)) {
                    if (character->isPlayer() && static_cast<Character*>(attacker)->isPlayer())
                        character->setOnFire();
                    if (attacker && GameObjectManager::isCharacter(attacker)
                        && !FactionsManager::getInstance()->isFriendly(
                            character->faction, static_cast<Character*>(attacker)->faction))
                        character->setOnFire();
                }
            }
            const signed char type = LevelObject::s_type[object->objectType];
            if (type == 3 || type == 5)
                static_cast<Vehicle*>(object)->setFireSwitch(true);
            else if (type == 6 || type == 4)
                static_cast<Vehicle*>(object)->setFireSwitch(true);
        } else {
            const float factor = clampFloat(
                (radius - (object->getPosition() - source->getPosition()).getLength()) / radius,
                0.0f, 1.0f);
            object->applyDamage((int)(damage * factor), 3, attacker);
        }
    }
}

void Explosion::loadExplosion(int type)
{
    s_curExplosion[type] = (s_curExplosion[type] + 1) % 3;
    if (s_explosion[type][s_curExplosion[type]])
        return;
    char path[64];
    sprintf(path, "./p_explosion_0%i.bdae", type);
    s_explosion[type][s_curExplosion[type]] = glitch::collada::CColladaDatabase::constructScene(
        Application::GetInstance()->device->driver, path, true,
        &glitch::collada::CColladaDatabase::DefaultFactory);
    s_explosion[type][s_curExplosion[type]]->setVisible(false);
    Application::GetInstance()->device->scene->root->addChild(
        s_explosion[type][s_curExplosion[type]]);
}

// Shows the current explosion node of this type at the position, restarts its
// animation without looping and starts the one-second camera shake.
void Explosion::drawExplosion(int type, const glitch::core::vector3d<float>& position,
                              glitch::core::vector3d<float>)
{
    loadExplosion(type);
    ISceneNode* node = s_explosion[type][s_curExplosion[type]];
    node->setVisible(true);
    node->setPosition(position);
    node->updateAbsolutePosition(true);
    glitch::scene::ITimelineController* controller =
        node->getAnimators().first->value->getTimelineController();
    if (controller) {
        controller->setLoop(false);
        controller->setTime(controller->startTime);
        controller->setCallback(ExplosionAnimCallback, node);
    }
    s_cameraShakeTimer = 1000.0f;
}

// Three pooled scene nodes per explosion type, and the one used last.
ISceneNode* Explosion::s_explosion[2][3];
int Explosion::s_curExplosion[2];
float Explosion::s_cameraShakeTimer = 0.0f;
