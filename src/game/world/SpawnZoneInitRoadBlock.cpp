// Reconstructed from Miami retail assembly.
// SpawnZone::_initRoadBlock places the spawn object for `index` as a road
// block at the spawn point:
// - registers one more object of type 17;
// - applies the point's rotation (Euler degrees converted to radians) to
//   the object and its scene node;
// - initialises physics with the zone's two physics ids, then sets the
//   position on the object and its scene node;
// - frees the object's pending name buffer and marks it placed.
// Slot names follow the scene-node dispatch used elsewhere. The other
// slots and fields are placeholders.
// The scalar copies (rotation, placed) and the named result of
// getPosition() reproduce retail's register and stack-slot assignment.

namespace glitch { namespace core {
template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator*=(T value)
    {
        X *= value;
        Y *= value;
        Z *= value;
        return *this;
    }
    T X, Y, Z;
};

class quaternion {
public:
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion& set(float x, float y, float z);
    void toEulerDegree(vector3d<float>& euler) const;
    float X, Y, Z, W;
};
} }

typedef glitch::core::vector3d<float> SpawnVector;

class ISpawnSceneNode {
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
    virtual void setRotation(const glitch::core::quaternion& rotation);
    virtual void slot40();
    virtual void setPosition(const SpawnVector& position);
};

class PhysicAttributes {
public:
    void Init(unsigned short first, unsigned short second, const SpawnVector& position);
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
    virtual void resetState();
    virtual void slot18();
    virtual void setType(int type);
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual SpawnVector getPosition();
    virtual void setPosition(const SpawnVector& position);
    virtual void slot28();
    virtual void setRotation(const glitch::core::quaternion& rotation);

    void GetMetatype();

    unsigned char unknown4[20];
    PhysicAttributes* physics;      // +24
    char* pendingName;              // +28
    unsigned char unknown32[288];
    bool placed;                    // +320
    unsigned char unknown321[303];
    ISpawnSceneNode* sceneNode;     // +624
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    void AddGameObjectOfType(int type);
};

class SpawnPoint {
public:
    static LevelObject* getSpawnObject(int index);
};

struct SpawnPointInfo {
    unsigned char unknown0[8];
    SpawnVector position;                  // +8
    glitch::core::quaternion rotation;     // +20
};

class SpawnZone {
public:
    void _initRoadBlock(const SpawnPointInfo& info, int index);

    unsigned char unknown0[32];
    unsigned short physicsFirst;    // +32
    unsigned short physicsSecond;   // +34
};

void SpawnZone::_initRoadBlock(const SpawnPointInfo& info, int index)
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    SpawnVector euler;
    info.rotation.toEulerDegree(euler);
    euler *= 0.017453292f;
    SpawnVector position(info.position);
    LevelObject* object = SpawnPoint::getSpawnObject(index);
    if (!object)
        return;
    gom->AddGameObjectOfType(17);
    object->setType(17);
    object->resetState();
    SpawnVector rotation(euler);
    object->setRotation(glitch::core::quaternion(rotation.X, rotation.Y, rotation.Z));
    SpawnVector current = object->getPosition();
    SpawnVector placed(position);
    object->physics->Init(physicsFirst, physicsSecond, placed);
    object->setPosition(placed);
    object->sceneNode->setRotation(glitch::core::quaternion(rotation.X, rotation.Y, rotation.Z));
    object->sceneNode->setPosition(placed);
    object->GetMetatype();
    if (object->pendingName)
        delete[] object->pendingName;
    object->pendingName = 0;
    object->placed = true;
}
