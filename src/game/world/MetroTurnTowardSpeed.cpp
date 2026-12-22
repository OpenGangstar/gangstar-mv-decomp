// Research reconstruction of Miami Metro::turnToward(vector3d, float).
// quaternion::set follows Irrlicht 1.4.2 quaternion.h (altered excerpt;
// Irrlicht zlib notice: Copyright (C) 2002-2008 Nikolaus Gebhardt, provided
// 'as-is', altered versions marked as such, notice retained).
extern "C" double sin(double);
extern "C" double cos(double);

namespace glitch {
namespace core {
const float DEGTORAD = 3.1415926535897932384626433832795f / 180.0f;

template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T dotProduct(const vector3d<T>& other) const
    {
        return X * other.X + Y * other.Y + Z * other.Z;
    }
};
typedef vector3d<float> vector3df;

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    void set(float x, float y, float z)
    {
        double angle;

        angle = x * 0.5;
        const double sr = sin(angle);
        const double cr = cos(angle);

        angle = y * 0.5;
        const double sp = sin(angle);
        const double cp = cos(angle);

        angle = z * 0.5;
        const double sy = sin(angle);
        const double cy = cos(angle);

        const double cpcy = cp * cy;
        const double spcy = sp * cy;
        const double cpsy = cp * sy;
        const double spsy = sp * sy;

        X = (float)(sr * cpcy - cr * spsy);
        Y = (float)(cr * spcy + sr * cpsy);
        Z = (float)(cr * cpsy - sr * spcy);
        W = (float)(cr * cpcy + sr * spsy);

        normalize();
    }
    quaternion& normalize();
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
    virtual const core::quaternion& getRotation();
    virtual void setRotation(const core::quaternion& rotation);
};
}
}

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
    virtual void slot23();
    virtual void slot24();
    virtual glitch::core::vector3df getDirection() const;
    virtual glitch::core::vector3df getForward() const;

    bool turnToward(glitch::core::vector3df target, float speed);

private:
    unsigned char before10[0x10 - 4];
    glitch::scene::ISceneNode* sceneNode;
};

bool Metro::turnToward(glitch::core::vector3df target, float speed)
{
    float sign = getDirection().dotProduct(target) > 0.0f ? 1.0f : -1.0f;
    sceneNode->setRotation(sceneNode->getRotation()
        * glitch::core::quaternion(0.0f, 0.0f, sign * speed * -glitch::core::DEGTORAD));
    return getForward().dotProduct(target) < -0.99f;
}
