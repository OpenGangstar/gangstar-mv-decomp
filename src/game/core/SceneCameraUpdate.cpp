// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.
// Miami's SceneCamera follows its target with fixed position and look-at
// offsets stored at +0x84 and +0x90.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator+(const vector3d& o) const { return vector3d(X + o.X, Y + o.Y, Z + o.Z); }
    T X, Y, Z;
};
}
}
typedef glitch::core::vector3d<float> vector3df;

class LevelObject {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22();
    virtual vector3df GetPosition() const;  // +0x5c
};

class Camera {
public:
    void setPosition(const vector3df& position);
    void setLookAt(const vector3df& lookAt);

    void* vtable;
    LevelObject* target;            // +0x04
};

class SceneCamera : public Camera {
public:
    void update(float dt);

    unsigned char unknown8[0x84 - 0x08];
    vector3df positionOffset;       // +0x84
    vector3df lookAtOffset;         // +0x90
};

void SceneCamera::update(float)
{
    if (target) {
        setPosition(target->GetPosition() + positionOffset);
        setLookAt(target->GetPosition() + lookAtOffset);
    }
}
