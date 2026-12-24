// Miami Player::InstantLeaveVehicle, reconstructed from the pinned Miami
// listing (no WCH counterpart). Leaves the vehicle without animation, then
// drops the current player onto a random sidewalk destination, upright,
// snapped to the ground. Names describe observed use only.
#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

namespace glitch {
namespace core {
template <class T> struct vector3d {
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
template <class T> struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
class quaternion {
public:
    quaternion() : X(0), Y(0), Z(0), W(1) {}
    quaternion operator*(const quaternion& other) const;
    quaternion& rotationFromTo(const vector3d<float>& from, const vector3d<float>& to);

    float X, Y, Z, W;
};
}
}

typedef glitch::core::vector3d<float> Vec3;

class Vehicle;
class LevelObject;

struct NodeTransform {
    Vec3 getUp() const { return Vec3(M[8], M[9], M[10]); }

    float M[16];
};

class SceneNode {
public:
    VSLOT10(0) VSLOT(10) VSLOT(11) VSLOT(12) VSLOT(13)
    virtual const NodeTransform& getTransform(); // vtable +0x38
};

class PhysicAttributes {
public:
    static unsigned short MATERIAL_TYPE_SIDEWALK;

    static Vec3 GetRandomDestination(unsigned short material, unsigned short& index,
        const Vec3& around, float minDistance, float maxDistance);
    void Init(unsigned short material, unsigned short index, const Vec3& position);
    float GetHeight(const Vec3& position, float height, int layer, bool water);
};

class CControlManager {
public:
    void lock();
};

class Application {
public:
    static Application* GetInstance();

    unsigned char pad[0x179e4];
    CControlManager* m_controlManager;
};

class EnvZoneMgr {
public:
    static EnvZoneMgr* Get();
    void StartAmbientSound();
};

class PlayerBase {
public:
    VSLOT10(0) VSLOT(10) VSLOT(11) VSLOT(12)
    virtual void setDriving(bool driving); // vtable +0x34
    VSLOT(14) VSLOT(15) VSLOT(16) VSLOT(17) VSLOT(18) VSLOT(19) VSLOT(20)
    virtual void onLeaveVehicle(); // vtable +0x54
    VSLOT(22)
    virtual void resetDriving(); // vtable +0x5c
};

class Character {
public:
    VSLOT(0) VSLOT(1) VSLOT(2) VSLOT(3) VSLOT(4) VSLOT(5) VSLOT(6) VSLOT(7) VSLOT(8)
    VSLOT(9) VSLOT(10)
    virtual void leaveVehicle(Vehicle* vehicle); // vtable +0x2c
    VSLOT(12) VSLOT(13) VSLOT(14) VSLOT(15) VSLOT(16) VSLOT(17) VSLOT(18) VSLOT(19)
    VSLOT(20) VSLOT(21) VSLOT(22)
    virtual Vec3 getPosition() const; // vtable +0x5c
    virtual const glitch::core::quaternion& getRotation() const; // vtable +0x60
    VSLOT(25) VSLOT(26)
    virtual void setPosition(const Vec3& position); // vtable +0x6c
    VSLOT(28)
    virtual void setRotation(const glitch::core::quaternion& rotation); // vtable +0x74
    VSLOT(30) VSLOT(31) VSLOT(32) VSLOT(33) VSLOT(34) VSLOT(35) VSLOT(36) VSLOT(37)
    VSLOT(38)
    virtual const glitch::core::aabbox3d<float>& getBoundingBox() const; // vtable +0x9c

    bool isCurrentPlayer() const;
    void goToIdle();

    unsigned char pad0[0x10 - 4];
    SceneNode* m_node;
    unsigned char pad1[0x18 - 0x14];
    PhysicAttributes* m_physics;
    unsigned char pad2[0x558 - 0x1c];
    Vehicle* m_vehicle;
    unsigned char pad3[0x63c - 0x55c];
};

class Player : public PlayerBase, public Character {
public:
    static Player* s_player;

    void InstantLeaveVehicle();
    void _SetTarget(LevelObject* target, bool flag);
};

void Player::InstantLeaveVehicle()
{
    Player* player = s_player;
    resetDriving();
    leaveVehicle(m_vehicle);
    onLeaveVehicle();
    EnvZoneMgr::Get()->StartAmbientSound();
    Application* app = Application::GetInstance();
    if (isCurrentPlayer())
        app->m_controlManager->lock();
    setDriving(false);

    unsigned short index;
    unsigned short material = PhysicAttributes::MATERIAL_TYPE_SIDEWALK;
    Vec3 position = PhysicAttributes::GetRandomDestination(material, index,
        Vec3(0.0f, 0.0f, 0.0f), 0.0f, 0.0f);
    Character* character = &static_cast<Character&>(*player);
    character->setPosition(position);

    glitch::core::quaternion rotation;
    Vec3 up(0.0f, 0.0f, 1.0f);
    const NodeTransform& transform = player->m_node->getTransform();
    rotation.rotationFromTo(up, transform.getUp());
    character->setRotation(rotation * character->getRotation());

    player->m_physics->Init(material, index, character->getPosition());
    PhysicAttributes* physics = player->m_physics;
    const glitch::core::aabbox3d<float>& box = getBoundingBox();
    position.Z = physics->GetHeight(position, box.MaxEdge.Z - box.MinEdge.Z, 0, false);
    character->setPosition(position);
    player->_SetTarget(0, true);
    character->goToIdle();
}
