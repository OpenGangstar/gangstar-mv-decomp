// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    T X, Y, Z;
};
}
}
typedef glitch::core::vector3d<float> vector3df;

class LevelObject;

// Partial Camera layout from Miami accessors.
class Camera {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8();
    virtual void zoom(float amount);            // 0x24
    void setPosition(const vector3df& value);
    void setLookAt(const vector3df& value);
    const vector3df& getPosition() const;
    const vector3df& getLookAt() const;

    LevelObject* target;    // +0x04
    vector3df position;     // +0x08
    vector3df lookAt;       // +0x14
    bool entered;           // +0x20
};


void Camera::setPosition(const vector3df& value) { position = value; }

void Camera::setLookAt(const vector3df& value) { lookAt = value; }

const vector3df& Camera::getPosition() const { return position; }

const vector3df& Camera::getLookAt() const { return lookAt; }
