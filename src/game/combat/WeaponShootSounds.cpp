// Reconstructed from Miami retail assembly (no WCH counterpart).
// Weapon type 10 owns a looping shoot sound whose handle lives at +0x88.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
} }

typedef glitch::core::vector3d<float> Vector3;

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const Vector3* position, bool loop, int flags);
    void stop(int sound, int handle, float fade);
};

class Weapon {
public:
    int getWeaponType() const;
    void playStartShootSound(Vector3 position) const;
    void stopShootSound();

private:
    unsigned char unknown00[0x88];
    int shootSoundHandle;       // +0x88
};

void Weapon::playStartShootSound(Vector3 position) const
{
    switch (getWeaponType()) {
    case 10:
        SoundManager::getInstance()->fireAndForget(229, &position, false, 0);
        break;
    }
}

void Weapon::stopShootSound()
{
    switch (getWeaponType()) {
    case 10:
        SoundManager::getInstance()->stop(227, shootSoundHandle, 1000.0f);
        shootSoundHandle = -2;
        break;
    }
}
