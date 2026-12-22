// Reconstructed from Miami retail assembly.
// Places two pooled road-block cars (metatype 61) across the spawn point:
// one turned +90 degrees and one turned -90 degrees, each pushed 150 units
// back along its own forward vector. The second car is snapped to the
// ground height. Uncalled virtuals are placeholders.

namespace glitch {
namespace core {
template<class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d operator*(T scale) const
    {
        return vector3d(X * scale, Y * scale, Z * scale);
    }
    vector3d& operator*=(T scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        return *this;
    }

    T X;
    T Y;
    T Z;
};

template<class T>
class aabbox3d {
public:
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

class quaternion {
public:
    quaternion(float x, float y, float z)
    {
        set(x, y, z);
    }
    quaternion& set(float x, float y, float z);
    void toEulerDegree(vector3d<float>& euler) const;

    float X;
    float Y;
    float Z;
    float W;
};
} // namespace core
} // namespace glitch

typedef glitch::core::vector3d<float> vector3df;

class PhysicAttributes {
public:
    void Init(unsigned short type, unsigned short flags, const vector3df& position);
    float GetHeight(const vector3df& position, float height, int layer, bool exact);
};

class SceneNodeHandle {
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
    virtual void setRotation(const glitch::core::quaternion& rotation); // +156
    virtual void slot40();
    virtual void setPosition(const vector3df& position); // +164
};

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
    virtual void activate(); // +68
    virtual void slot18();
    virtual void setType(int type); // +76
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual vector3df getForward(); // +104
    virtual void setPosition(const vector3df& position); // +108
    virtual void slot28();
    virtual void setRotation(const glitch::core::quaternion& rotation); // +116
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual const glitch::core::aabbox3d<float>* getBoundingBox(); // +156

    int GetMetatype();

    unsigned char unknown4[20];
    PhysicAttributes* physics; // +24
    char* name; // +28
    unsigned char unknown32[592];
    SceneNodeHandle* node; // +624
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    void AddGameObjectOfType(int type);
};

class SpawnPoint {
public:
    void _initRoadBlock();
    static LevelObject* getSpawnObject(int metatype);
    virtual void slot0();

    vector3df position; // +4
    glitch::core::quaternion rotation; // +16
    unsigned short physicsType; // +32
    unsigned short physicsFlags; // +34
};

void SpawnPoint::_initRoadBlock()
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    vector3df angles;
    rotation.toEulerDegree(angles);
    angles *= 0.017453292f;
    float originZ;
    float originY;
    float originX;
    originX = position.X;
    originY = position.Y;
    originZ = position.Z;
    vector3df origin(originX, originY, originZ);

    LevelObject* car = getSpawnObject(61);
    if (!car)
        return;
    gom->AddGameObjectOfType(17);
    car->setType(17);
    car->activate();
    const float turnX = angles.X;
    const float turnY = angles.Y;
    const float turnZ = angles.Z + 90.0f;
    car->setRotation(glitch::core::quaternion(turnX, turnY, turnZ));
    vector3df forward = car->getForward();
    vector3df place = origin - forward * 150.0f;
    car->physics->Init(physicsType, physicsFlags, place);
    car->setPosition(place);
    car->node->setRotation(glitch::core::quaternion(turnX, turnY, turnZ));
    car->node->setPosition(place);
    car->GetMetatype();
    delete[] car->name;
    car->name = 0;

    car = getSpawnObject(61);
    if (!car)
        return;
    gom->AddGameObjectOfType(17);
    car->setType(17);
    car->activate();
    const float otherX = angles.X;
    const float otherY = angles.Y;
    const float otherZ = angles.Z - 90.0f;
    car->setRotation(glitch::core::quaternion(otherX, otherY, otherZ));
    vector3df otherForward = car->getForward();
    vector3df otherPlace = origin - otherForward * 150.0f;
    PhysicAttributes* physics = car->physics;
    const glitch::core::aabbox3d<float>* box = car->getBoundingBox();
    otherPlace.Z = physics->GetHeight(otherPlace, box->MaxEdge.Z - box->MinEdge.Z, 0, false);
    car->physics->Init(physicsType, physicsFlags, otherPlace);
    car->node->setRotation(glitch::core::quaternion(otherX, otherY, otherZ));
    car->node->setPosition(otherPlace);
    car->GetMetatype();
    delete[] car->name;
    car->name = 0;
}
