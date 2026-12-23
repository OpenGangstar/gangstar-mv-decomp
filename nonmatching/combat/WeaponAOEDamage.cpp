// Reconstructed from Miami retail assembly; near miss, see WeaponAOEDamage.md.
// Fragment: it was compiled inside src/game/combat/Weapon.cpp. Besides the declarations below, that
// file's class view needs: vector3d::normalize() (out of line), dotProduct, getLength (through the
// double sqrt) and getDistanceFrom; LevelObject::isEnabled() const; GameObjectManager::isCharacter;
// Character::setOnFire(), Character::faction at +0x598 and the bool unknown6e4 at +0x6e4.

extern "C" double cos(double);
extern "C" double sqrt(double);

namespace glitch {
namespace core {
template<class T> inline T clamp(T value, T low, T high)
{
    if (__builtin_expect(value < low, 1))
        value = low;
    else if (!(value < high))
        value = high;
    return value;
}
}
}

class Vehicle : public LevelObject {
public:
    void setFireSwitch(bool on);
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    bool isFriendly(int first, int second);
};

struct b2Vec2 {
    float x, y;
};

struct b2AABB {
    b2Vec2 lowerBound;
    b2Vec2 upperBound;
};

// Body user data: the game object that owns the physics.
struct BodyUserData {
    LevelObject* object;                    // +0x00
};

struct b2Body {
    unsigned char unknown00[0x90];
    BodyUserData* userData;                 // +0x90
};

class b2Shape {
public:
    unsigned char unknown00[0x0c];
    b2Body* body;                           // +0x0c
};

class b2World {
public:
    int Query(const b2AABB& bounds, b2Shape** shapes, int maxCount);
};

class PhysicAttributes {
public:
    static b2World* s_world;
};

// Damages every enabled object around position that lies inside the cone of the given half angle
// (degrees) around direction. The damage falls off linearly with the distance to the source.
void Weapon::AOEDamage(LevelObject* source, Vector3 position, Vector3 direction, float radius,
                       float angle, int damage)
{
    b2World* world = PhysicAttributes::s_world;
    b2Shape* shapes[100] = {0};
    b2AABB bounds;
    bounds.lowerBound.x = (position.X - radius) / 100.0f;
    bounds.lowerBound.y = (position.Y - radius) / 100.0f;
    bounds.upperBound.x = (position.X + radius) / 100.0f;
    bounds.upperBound.y = (position.Y + radius) / 100.0f;
    world->Query(bounds, shapes, 100);
    for (int i = 0; i < 100; ++i) {
        if (!shapes[i])
            break;
        BodyUserData* data = shapes[i]->body->userData;
        if (!data || !data->object || data->object == source)
            continue;
        if (source && GameObjectManager::isCharacter(source)
            && GameObjectManager::isCharacter(data->object)
            && FactionsManager::getInstance()->isFriendly(
                   static_cast<Character*>(data->object)->faction,
                   static_cast<Character*>(source)->faction))
            continue;
        LevelObject* object = data->object;
        if (!object->isEnabled())
            continue;
        if ((object->GetPosition() - source->GetPosition()).normalize().dotProduct(direction)
            > cos(angle * 3.14159265 / 180.0)) {
            const float distance = object->GetPosition().getDistanceFrom(source->GetPosition());
            const float ratio = glitch::core::clamp((radius - distance) / radius, 0.0f, 1.0f);
            object->applyDamage(static_cast<int>(damage * ratio), 4, source);
            if (GameObjectManager::isCharacter(object)
                && !static_cast<Character*>(object)->unknown6e4)
                static_cast<Character*>(object)->setOnFire();
            const signed char type = LevelObject::s_type[object->type];
            if (type == 3 || type == 5 || type == 6 || type == 4)
                static_cast<Vehicle*>(object)->setFireSwitch(true);
        }
    }
}
