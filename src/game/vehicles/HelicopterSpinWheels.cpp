// Reconstructed from Miami retail assembly. No WCH counterpart exists.
// Helicopter::spinWheels spins the rotors. While the engine starts (state 1)
// the rotor speed ramps up to its maximum. At full speed, with a driver and
// the rotor sound enabled, the rotor loop starts and the engine counts as
// running (state 2). While the engine stops (state 3) the rotor speed ramps
// down and the loop stops at zero. The main and tail rotor nodes are then
// turned by the accumulated angle, and the movement statistics are updated.

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d& operator*=(const T v)
    {
        X *= v;
        Y *= v;
        Z *= v;
        return *this;
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X;
    T Y;
    T Z;
};

const float DEGTORAD = 3.14159265359f / 180.0f;

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion(const vector3d<float>& vec) { set(vec.X, vec.Y, vec.Z); }
    quaternion& set(float x, float y, float z);
    quaternion& fromAngleAxis(float angle, const vector3d<float>& axis);
    void toEulerDegree(vector3d<float>& euler) const;

    float X;
    float Y;
    float Z;
    float W;
};
} // namespace core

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
    virtual const core::quaternion& getRotation() const;      // +152
    virtual void setRotation(const core::quaternion& rotation);  // +156
};
} // namespace scene
} // namespace glitch

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int sound, int channel, float fadeTime);
};

// SoundManager::play(int, bool, int, bool) with its last argument fixed to
// true (GCC IPA clone, local in retail).
int SoundManager_play_restricted(SoundManager* manager, int sound, bool loop, int fadeTime)
    __asm__("_ZN12SoundManager4playEibib.clone.1");

enum {
    HELICOPTER_ROTOR_SOUND = 0x6c6,
};

class Helicopter {
public:
    void spinWheels(float dt);

private:
    unsigned char unobserved0[296];
    glitch::core::vector3d<float> previousVelocity;  // +296
    glitch::core::vector3d<float> velocity;          // +308
    unsigned char unobserved320[320];
    void* driver;                                    // +640
    float distanceSQ;                                // +644
    float accelerationSQ;                            // +648
    unsigned char unobserved652[332];
    float rotorAngle;                                // +984
    unsigned char unobserved988[31];
    bool rotorSoundDisabled;                         // +1019
    unsigned char unobserved1020[40];
    glitch::scene::ISceneNode* mainRotor;            // +1060
    glitch::scene::ISceneNode* tailRotorBase;        // +1064
    glitch::scene::ISceneNode* tailRotor;            // +1068
    glitch::scene::ISceneNode* tailRotorBlur;        // +1072
    unsigned char unobserved1076[12];
    int engineState;                                 // +1088
    float rotorSpeed;                                // +1092
    int engineChannel;                               // +1096
    unsigned char unobserved1100[4];
    int rotorChannel;                                // +1104
    float maxRotorSpeed;                             // +1108
};

void Helicopter::spinWheels(float dt)
{
    if (engineState == 0)
        return;

    SoundManager* sound = SoundManager::getInstance();
    switch (engineState) {
    case 1:
            rotorSpeed = dt * maxRotorSpeed / 1000.0f * 0.5f + rotorSpeed;
            if (rotorSpeed >= maxRotorSpeed && driver && !rotorSoundDisabled) {
                engineChannel = -1;
                if (rotorChannel == -1)
                    rotorChannel = SoundManager_play_restricted(sound, HELICOPTER_ROTOR_SOUND, true, 0);
                rotorSpeed = maxRotorSpeed;
                engineState = 2;
            }
        break;
    case 3:
            rotorSpeed = dt / 1000.0f * maxRotorSpeed * -0.5f + rotorSpeed;
            if (rotorSpeed <= 0.0f) {
                sound->stop(HELICOPTER_ROTOR_SOUND, rotorChannel, 0.0f);
                rotorChannel = -1;
                rotorSpeed = 0.0f;
                engineState = 0;
            }
        break;
    }

    distanceSQ += velocity.getLengthSQ();
    accelerationSQ += velocity.getLengthSQ() - previousVelocity.getLengthSQ();

    glitch::core::vector3d<float> euler;
    tailRotorBase->getRotation().toEulerDegree(euler);
    euler *= glitch::core::DEGTORAD;
    tailRotorBase->setRotation(glitch::core::quaternion(euler + glitch::core::vector3d<float>(rotorSpeed * 1.5f * dt, 0.0f, 0.0f)));
    tailRotorBlur->setRotation(glitch::core::quaternion(euler + glitch::core::vector3d<float>(rotorSpeed * 1.5f * dt, 0.0f, 0.0f)));

    rotorAngle += dt * rotorSpeed;
    glitch::core::quaternion rotation;
    rotation.fromAngleAxis(rotorAngle, glitch::core::vector3d<float>(0.0f, 0.0f, 1.0f));
    mainRotor->setRotation(rotation);
    tailRotor->setRotation(rotation);
}
