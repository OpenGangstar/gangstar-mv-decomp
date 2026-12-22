// Reconstructed from Miami retail assembly.
// Reports whether any active object (other than type 9, the given object and
// the ignored driver) lies within 500 units of the spawn point in the XY
// plane. As in retail, the ignored driver is read from the first listed
// object, not from the given vehicle. Uncalled virtuals are placeholders.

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

class Vehicle : public LevelObject {
public:
    char unknown37[603];
    LevelObject* driver; // +640
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    static bool isVehicle(const LevelObject* object);
    LevelObject* GetFirst(int list);
};

class SpawnPoint {
public:
    bool hasCloseNeighbors(const LevelObject* object) const;

private:
    void* vtable;
    float x; // +4
    float y; // +8
};

bool SpawnPoint::hasCloseNeighbors(const LevelObject* object) const
{
    LevelObject* it = GameObjectManager::s_gom->GetFirst(0);
    LevelObject* ignored = 0;
    if (object && GameObjectManager::isVehicle(object))
        ignored = static_cast<Vehicle*>(it)->driver;
    for (; it; it = it->next) {
        if (LevelObject::s_type[it->objectType] == 9)
            continue;
        if (!(it->flags & 1))
            continue;
        if (it == ignored)
            continue;
        if (it == object)
            continue;
        glitch::core::vector3d<float> position = it->getPosition();
        position.Z = 0;
        if ((position - glitch::core::vector3d<float>(x, y, 0)).getLengthSQ() < 250000.0f)
            return true;
    }
    return false;
}
