// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class LevelObject;

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
    static bool isMoto(LevelObject* object);
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    int getReputationLevel(int first, int second);
};

class Character;
struct CharacterDispatch {
    void* unknown0[23];
    vector3df (*getPosition)(const Character*); // +92
    void* unknown96[9];
    int (*getHealth)(Character*); // +132
    void* unknown136[33];
    LevelObject* (*getVehicle)(const Character*); // +268
};

class Character {
public:
    float getThreatFactor(Character* other);
    bool isInMeleeRange() const;

    bool isInAVehicle() const;
    bool isCurrentPlayer() const;
    bool isDown() const;
    bool isKnockedOut() const;
    Character* getTarget() const { return target; }

    vector3df getPosition() const { return dispatch->getPosition(this); }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x598 - 0x4];
    int faction;                    // +0x598
    unsigned char unknown1436[0x64c - 0x59c];
    Character* target;              // +0x64c
};

float Character::getThreatFactor(Character* other)
{
    float factor = !other->isInAVehicle() ? 1.0f : 0.5f;
    if (other->dispatch->getHealth(other) <= 25)
        factor *= 0.0f;
    if (other->isCurrentPlayer())
        factor += factor;
    if (other == getTarget())
        factor *= 1.5f;
    if (this == other->getTarget())
        factor *= 1.5f;
    if (other->isDown())
        factor *= 0.25f;
    if (other->isKnockedOut())
        factor *= 0.0f;
    if (other->faction == 1)
        factor *= 0.0f;
    else
        factor *= 1.5f;
    return (float)-FactionsManager::getInstance()->getReputationLevel(faction, other->faction) + factor;
}

bool Character::isInMeleeRange() const
{
    Character* other = target;
    if (!other)
        return false;
    float distance = (getPosition() - target->getPosition()).getLengthSQ();
    if (GameObjectManager::isCharacter(reinterpret_cast<LevelObject*>(other)) && other->isInAVehicle()
        && GameObjectManager::isMoto(other->dispatch->getVehicle(other)))
        return distance <= 22500.0f;
    return distance <= 90000.0f;
}
