// Research adaptation of WCH Vehicle::ResetBodyPosition at commit
// 69988911f45f44aa0abe5305ed57be7161e1d984 for Miami's Helicopter override.
// See ../world/WCH-LICENSE.txt.
namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X;
    T Y;
    T Z;

    vector3d() : X(0), Y(0), Z(0) {}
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
    vector3d& operator+=(const vector3d& other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d operator/(const T v) const
    {
        T i = (T)1.0 / v;
        return vector3d(X * i, Y * i, Z * i);
    }
};
typedef vector3d<float> vector3df;

class quaternion {
public:
    void toEulerDegree(vector3df& euler) const;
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
    virtual void slot39();
    virtual const core::vector3df& getPosition() const;
};
}
}

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x_, float y_) : x(x_), y(y_) {}
    float x;
    float y;
};

class b2Body {
public:
    void SetXForm(const b2Vec2& position, float angle);
};

struct HelicopterWheel {
    glitch::scene::ISceneNode* node;
    unsigned char beforeBaseHeight[20 - 4];
    float baseHeight;
    glitch::core::vector3df offset;
    unsigned char afterOffset[72 - 36];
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
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual glitch::core::vector3df GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;

    bool isEnabled() const;
};

class Vehicle : public LevelObject {
public:
    void resetPreviousPos();
};

class Helicopter : public Vehicle {
public:
    void ResetBodyPosition();

private:
    unsigned char before084[0x84 - 4];
    int wheelCount;
    HelicopterWheel* wheels;
    unsigned char before238[0x238 - 0x8c];
    glitch::core::vector3df bodyOffset;
    unsigned char before250[0x250 - 0x244];
    b2Body* collisionBody;
    unsigned char before3fc[0x3fc - 0x254];
    float resetDistance;
};

void Helicopter::ResetBodyPosition()
{
    if (!isEnabled())
        return;
    glitch::core::vector3df rotation;
    GetRotation().toEulerDegree(rotation);
    collisionBody->SetXForm(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f),
        rotation.Z * -0.017453292f);
    resetPreviousPos();
    float height = GetPosition().Z;
    glitch::core::vector3df sum;
    for (int i = 0; i < wheelCount; ++i) {
        HelicopterWheel& wheel = wheels[i];
        wheel.offset = glitch::core::vector3df(wheel.node->getPosition());
        wheel.offset.Z = 0.0f;
        wheel.baseHeight = height;
        sum += wheel.offset;
    }
    bodyOffset = sum / static_cast<float>(wheelCount);
    resetDistance = 1000.0f;
}
