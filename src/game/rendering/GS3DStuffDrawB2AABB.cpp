// Reconstructed from Miami retail assembly.
// GS3DStuff::drawAABB: draw a Box2D bounding box as four buffered debug
// lines in world space (Box2D units scaled by 100). The lines sit at a
// fixed height of 200 above the player, or above the player's vehicle when
// there is one. Retail fetches Application::GetInstance() and leaves the
// result unused. Vtable slot names are inferred from use.

namespace glitch {
namespace core {
template <typename T>
struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X;
    T Y;
    T Z;
};
}
namespace video {
struct SColor {
    unsigned char c0;
    unsigned char c1;
    unsigned char c2;
    unsigned char alpha;
};
}
}

struct b2Vec2 {
    float x;
    float y;
};

struct b2AABB {
    b2Vec2 lowerBound;
    b2Vec2 upperBound;
};

class Application {
public:
    static Application* GetInstance();
};

class Positioned {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual glitch::core::vector3d<float> getPosition();   // slot 23
};

class Vehicle : public Positioned {
};

class PlayerPrimary {
public:
    virtual void p0();  virtual void p1();  virtual void p2();  virtual void p3();
    virtual void p4();  virtual void p5();  virtual void p6();  virtual void p7();
    virtual void p8();  virtual void p9();  virtual void p10(); virtual void p11();
    virtual void p12(); virtual void p13(); virtual void p14(); virtual void p15();
    virtual void p16();
    virtual Vehicle* getVehicle();   // slot 17
};

class Player : public PlayerPrimary, public Positioned {
public:
    static Player* s_player;
};

class GS3DStuff {
public:
    static void drawAABB(const b2AABB& aabb, glitch::video::SColor color);
    static void draw3DLineBuffered(const glitch::core::vector3d<float>& start,
                                   const glitch::core::vector3d<float>& end,
                                   glitch::video::SColor color);
};

void GS3DStuff::drawAABB(const b2AABB& aabb, glitch::video::SColor color)
{
    float z = Player::s_player->getPosition().Z;
    if (Player::s_player->getVehicle())
        z = Player::s_player->getVehicle()->getPosition().Z + 200.0f;
    else
        z = z + 200.0f;
    Application::GetInstance();

    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.lowerBound.x * 100.0f,
                                                     aabb.lowerBound.y * 100.0f, z),
                       glitch::core::vector3d<float>(aabb.lowerBound.x * 100.0f,
                                                     aabb.upperBound.y * 100.0f, z),
                       color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.lowerBound.x * 100.0f,
                                                     aabb.lowerBound.y * 100.0f, z),
                       glitch::core::vector3d<float>(aabb.upperBound.x * 100.0f,
                                                     aabb.lowerBound.y * 100.0f, z),
                       color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.upperBound.x * 100.0f,
                                                     aabb.upperBound.y * 100.0f, z),
                       glitch::core::vector3d<float>(aabb.upperBound.x * 100.0f,
                                                     aabb.lowerBound.y * 100.0f, z),
                       color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.upperBound.x * 100.0f,
                                                     aabb.upperBound.y * 100.0f, z),
                       glitch::core::vector3d<float>(aabb.lowerBound.x * 100.0f,
                                                     aabb.upperBound.y * 100.0f, z),
                       color);
}
