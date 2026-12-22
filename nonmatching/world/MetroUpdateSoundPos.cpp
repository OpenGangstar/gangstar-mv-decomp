// Reconstructed from Miami retail assembly.
// Keeps the metro's rolling loop (sound 124) attached to the train while it
// moves faster than sqrt(10) and the player is within 4500 units; otherwise
// fades it out over one second. Uncalled virtuals are placeholders.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T X, Y, Z;
};
} // namespace core
} // namespace glitch

class SoundManager {
public:
    static SoundManager* getInstance();
    int playEx(int sound, const glitch::core::vector3d<float>* position, bool loop, float volume,
               int channel, bool ambient, float pitch, void (*callback)());
    void stop(int sound, int handle, float fadeTime);
    void setSourcePos(int sound, int handle, const glitch::core::vector3d<float>& position);

    char unknown0[636];
    bool forceAmbient; // +636
};

struct PhonePerf {
    bool unknown0[5];
    bool trainSounds; // +5
};

extern PhonePerf gPhonePerf;

struct b2Vec2 {
    float LengthSquared() const { return x * x + y * y; }
    float x, y;
};

struct PhysicsBody {
    char unknown0[64];
    b2Vec2 linearVelocity; // +64
};

class PlayerBase {
public:
    virtual void slot0();
};

class PlayerState {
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
    virtual glitch::core::vector3d<float> getPosition() const; // +92
};

class Player : public PlayerBase, public PlayerState {
public:
    static Player* s_player;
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
    virtual glitch::core::vector3d<float> getPosition() const; // +92
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual PhysicsBody* getBody(); // +124
    void updateSoundPos();

    char unknown4[104];
    int soundHandle; // +108
};

void Metro::updateSoundPos()
{
    PhysicsBody* body = getBody();
    if (!gPhonePerf.trainSounds || !body)
        return;
    SoundManager* soundManager = SoundManager::getInstance();
    glitch::core::vector3d<float> position = getPosition();
    if (body->linearVelocity.LengthSquared() > 10.0f) {
        glitch::core::vector3d<float> playerPosition = Player::s_player->getPosition();
        if ((playerPosition - position).getLengthSQ() < 20250000.0f) {
            if (__builtin_expect(soundHandle != -1, 0)) {
                soundManager->setSourcePos(124, soundHandle, position);
            } else {
                soundManager->forceAmbient = true;
                int handle = soundManager->playEx(124, &position, true, 1.0f, 1000, true, 1.0f, 0);
                soundManager->forceAmbient = false;
                soundHandle = handle;
            }
            return;
        }
    }
    if (soundHandle != -1) {
        soundManager->stop(124, soundHandle, 1000.0f);
        soundHandle = -1;
    }
}
