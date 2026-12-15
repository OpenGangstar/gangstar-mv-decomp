// Miami Vehicle::isDoorClear, reconstructed from the pinned Miami listing
// (no WCH counterpart). Observed offsets: door scene nodes +0x150/+0x154.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d& other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
};
}
namespace scene {
class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;
};
}
}

class b2Body;

class b2Shape {
public:
    b2Body* GetBody() { return m_body; }

    unsigned char pad[12];
    b2Body* m_body;
};

#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

class LevelObject {
public:
    VSLOT10(0) VSLOT10(1) VSLOT(20) VSLOT(21) VSLOT(22)
    virtual glitch::core::vector3d<float> getPosition() const; // vtable +0x5c

    bool TestRay(const glitch::core::vector3d<float>& from, const glitch::core::vector3d<float>& to,
        bool a, bool b, bool c, glitch::core::vector3d<float>* hitPoint,
        glitch::core::vector3d<float>* hitNormal, b2Shape** hitShape,
        glitch::core::vector3d<float>* hitOther);
};

class Vehicle : public LevelObject {
public:
    bool isDoorClear(bool leftDoor, b2Body* body);

    unsigned char pad0[0x150 - 4];
    glitch::scene::ISceneNode* m_leftDoorNode;
    glitch::scene::ISceneNode* m_rightDoorNode;
};

bool Vehicle::isDoorClear(bool leftDoor, b2Body* body)
{
    b2Shape* hitShape = 0;
    bool result = TestRay(getPosition() + glitch::core::vector3d<float>(0.0f, 0.0f, 50.0f),
        (leftDoor ? m_leftDoorNode->getAbsolutePosition() : m_rightDoorNode->getAbsolutePosition())
            - getPosition(),
        false, false, false, 0, 0, &hitShape, 0);
    if (hitShape) {
        b2Body* hitBody = hitShape->GetBody();
        if (!hitBody)
            return false;
        return hitBody == body;
    }
    return result;
}
