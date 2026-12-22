// Research reconstruction of Miami Metro::turnToward(vector3d). vector3d
// follows WCH core/Vector3.h (altered Irrlicht 1.4.2 excerpt with the fork's
// crossProduct; Irrlicht zlib notice: Copyright (C) 2002-2008 Nikolaus
// Gebhardt, provided 'as-is', altered versions marked as such, notice retained).
extern "C" float atan2f(float, float);

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> operator-(const vector3d<T>& other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d<T> crossProduct(const vector3d<T>& other) const
    {
        return vector3d<T>(-other.Y * Z + other.Z * Y,
                           -other.Z * X + Z * other.X,
                           Y * -other.X + other.Y * X);
    }
    T dotProduct(const vector3d<T>& other) const
    {
        return X * other.X + Y * other.Y + Z * other.Z;
    }
    vector3d<T>& normalize();
};
typedef vector3d<float> vector3df;

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion& operator=(const quaternion& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    quaternion& fromAngleAxis(float angle, const vector3df& axis);
    quaternion operator*(const quaternion& other) const;

    float X;
    float Y;
    float Z;
    float W;
};
}
namespace scene {
class ISceneNode {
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
    virtual void setRotation(const core::quaternion& rotation);
};
}
}

struct b2Vec2 {
    float x;
    float y;
};

class b2Body {
public:
    const b2Vec2& GetPosition() const { return position; }
    void SetXForm(const b2Vec2& position, float angle);

private:
    int unknown0;
    b2Vec2 position;
};

class Metro {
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
    virtual glitch::core::vector3df GetPosition() const;

    bool turnToward(glitch::core::vector3df target);

private:
    unsigned char before10[0x10 - 4];
    glitch::scene::ISceneNode* sceneNode;
    unsigned char before2c[0x2c - 0x14];
    b2Body* body;
};

bool Metro::turnToward(glitch::core::vector3df target)
{
    glitch::core::vector3df direction = (target - GetPosition()).normalize();
    float angle = atan2f(-direction.X, direction.Y);
    body->SetXForm(body->GetPosition(), angle);

    glitch::core::quaternion yaw;
    glitch::core::quaternion pitch;
    glitch::core::quaternion rotation;
    yaw.fromAngleAxis(-angle, glitch::core::vector3df(0.0f, 0.0f, 1.0f));
    glitch::core::vector3df side = glitch::core::vector3df(0.0f, 0.0f, 1.0f).crossProduct(direction);
    side.normalize();
    glitch::core::vector3df flat(direction.X, direction.Y, 0.0f);
    flat.normalize();
    pitch.fromAngleAxis(atan2f(direction.Z, direction.dotProduct(flat)), side);
    rotation = pitch * yaw;
    sceneNode->setRotation(rotation);
    return false;
}
