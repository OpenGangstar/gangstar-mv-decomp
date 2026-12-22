// Research reconstruction of Miami Boat::spinWheels (propeller spin-up and
// spin-down). WCH Vehicle::spinWheels was used as the naming reference;
// see ../world/WCH-LICENSE.txt.
namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X;
    T Y;
    T Z;

    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
};
typedef vector3d<float> vector3df;

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion& fromAngleAxis(float angle, const vector3df& axis);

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

class SoundManager {
public:
    static SoundManager* getInstance();
};

class Boat {
public:
    void spinWheels(float dt);

private:
    unsigned char before3d8[0x3d8];
    float propellerAngle;
    unsigned char before424[0x424 - 0x3dc];
    glitch::scene::ISceneNode* propellerNode;
    unsigned char before444[0x444 - 0x428];
    float propellerMaxSpeed;
    int propellerState;
    float propellerSpeed;
};

void Boat::spinWheels(float dt)
{
    if (!propellerNode || !propellerState)
        return;
    SoundManager::getInstance();
    switch (propellerState) {
    case 1:
        propellerSpeed += dt * propellerMaxSpeed / 1000.0f * 0.5f;
        if (propellerSpeed >= propellerMaxSpeed) {
            propellerSpeed = propellerMaxSpeed;
            propellerState = 2;
        }
        break;
    case 3:
        propellerSpeed -= dt / 1000.0f * propellerMaxSpeed * 0.5f;
        if (propellerSpeed <= 0.0f) {
            propellerSpeed = 0.0f;
            propellerState = 0;
        }
        break;
    }
    propellerAngle += dt * propellerSpeed;
    glitch::core::quaternion rotation;
    rotation.fromAngleAxis(propellerAngle, glitch::core::vector3df(0.0f, 1.0f, 0.0f));
    propellerNode->setRotation(rotation);
}
