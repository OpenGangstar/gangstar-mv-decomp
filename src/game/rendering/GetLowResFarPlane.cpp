// Reconstructed from Miami retail assembly.
// GetLowResFarPlane returns the far plane for the low-resolution city. It
// starts from the phone performance setting (+16). Below 60000 it rises
// linearly with the camera target's height: +0 at 1000 units, with the
// full gap to 60000 covered per 4000 units. The result never drops below
// the setting and is capped at 60000. The height comes from the player's
// vehicle (vtable slot 17) when there is one, otherwise from the player's
// entity base (+4). The bounds use the Irrlicht/glitch core::clamp helpers
// (min_/max_ by reference); the retail tail duplication depends on them.
// Class views and slot names are placeholders.

namespace glitch { namespace core {
template <class T>
inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template <class T>
inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
template <class T>
inline const T clamp(const T& value, const T& low, const T& high) { return min_(max_(value, low), high); }

template <class T>
class vector3d {
public:
    T X;
    T Y;
    T Z;
};
} }

class PlayerBase {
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
    virtual class Entity* getVehicle();
};

class Entity {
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
    virtual glitch::core::vector3d<float> getPosition();
};

class Player : public PlayerBase, public Entity {
public:
    static Player* s_player;
};

struct PhonePerformance {
    unsigned char unknown0[16];
    int lowResFarPlane;   // +16
};

extern PhonePerformance gPhonePerf;

float GetLowResFarPlane()
{
    float farPlane = gPhonePerf.lowResFarPlane;
    if (farPlane < 60000.0f) {
        float height = 0.0f;
        Player* player = Player::s_player;
        if (player) {
            Entity* vehicle = player->getVehicle();
            Entity* entity = vehicle ? vehicle : player;
            glitch::core::vector3d<float> position = entity->getPosition();
            height = position.Z;
        }
        float scaled = farPlane + ((height - 1000.0f) / 4000.0f) * (60000.0f - farPlane);
        farPlane = glitch::core::clamp(scaled, farPlane, 60000.0f);
    }
    return farPlane;
}
