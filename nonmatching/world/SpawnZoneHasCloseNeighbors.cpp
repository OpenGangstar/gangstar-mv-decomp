// Reconstructed from Miami retail assembly.
// Reports whether any active object (other than type 9) lies close to the
// given spawn point in the XY plane: within 500 units, or within 1000 units
// while the player drives at 100 or faster. Uncalled virtuals are
// placeholders.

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
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual glitch::core::vector3d<float> getPosition() const; // +92

    static signed char s_type[];

    unsigned short flags; // +4
    char unknown6[6];
    LevelObject* next; // +12
    char unknown16[20];
    unsigned char objectType; // +36
};

class Vehicle {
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
    virtual float getSpeed() const; // +140
};

class Player {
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
    virtual Vehicle* getVehicle(); // +68
    static Player* s_player;
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    LevelObject* GetFirst(int list);
};

struct SpawnPointInfo {
    int unknown0;
    int unknown4;
    float x; // +8
    float y; // +12
};

class SpawnZone {
public:
    bool hasCloseNeighbors(const SpawnPointInfo& info) const;
};

bool SpawnZone::hasCloseNeighbors(const SpawnPointInfo& info) const
{
    LevelObject* it = GameObjectManager::s_gom->GetFirst(0);
    int radiusSq = 250000;
    Vehicle* vehicle = Player::s_player->getVehicle();
    if (vehicle && vehicle->getSpeed() >= 100.0f)
        radiusSq = 1000000;
    for (; it; it = it->next) {
        if (LevelObject::s_type[it->objectType] == 9)
            continue;
        if (!(it->flags & 1))
            continue;
        glitch::core::vector3d<float> position = it->getPosition();
        position.Z = 0;
        if ((position - glitch::core::vector3d<float>(info.x, info.y, 0)).getLengthSQ() < radiusSq)
            return true;
    }
    return false;
}
