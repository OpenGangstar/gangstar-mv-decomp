// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& o) : X(o.X), Y(o.Y), Z(o.Z) {}
    vector3d& operator=(const vector3d& o) { X = o.X; Y = o.Y; Z = o.Z; return *this; }
    vector3d operator-(const vector3d& o) const { return vector3d(X - o.X, Y - o.Y, Z - o.Z); }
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
    virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
    virtual void v24(); virtual void v25();
    virtual vector3df getFacing() const;    // 0x68
};

class Camera {
public:
    const vector3df& getPosition() const;
    const vector3df& getLookAt() const;
    vector3df getFacing() const;
};

class FlyingCamera {
public:
    vector3df getFacing() const;

    void* vtable;
    LevelObject* target;    // +0x04
};

vector3df Camera::getFacing() const
{
    return getPosition() - getLookAt();
}

vector3df FlyingCamera::getFacing() const
{
    vector3df facing(0.0f, 0.0f, 0.0f);
    if (target)
        facing = target->getFacing();
    return facing;
}
