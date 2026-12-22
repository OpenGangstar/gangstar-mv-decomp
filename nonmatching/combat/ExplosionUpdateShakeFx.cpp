// Explosion::updateShakeFx (nonmatching).
// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only.

extern "C" long lrand48();

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T> operator*(const T v) const { return vector3d<T>(X * v, Y * v, Z * v); }
    vector3d<T>& operator*=(const T v) { X *= v; Y *= v; Z *= v; return *this; }
    T X, Y, Z;
};
}
}

class Explosion {
public:
    static glitch::core::vector3d<float> updateShakeFx(int dt);
    static float s_cameraShakeTimer;
};

glitch::core::vector3d<float> Explosion::updateShakeFx(int dt)
{
    glitch::core::vector3d<float> shake;
    if (s_cameraShakeTimer > 0) {
        s_cameraShakeTimer = s_cameraShakeTimer - (float)dt;
        if (s_cameraShakeTimer < 0)
            s_cameraShakeTimer = 0;
        float x = (float)(lrand48() % 201 - 100) * 0.01f;
        float y = (float)(lrand48() % 201 - 100) * 0.01f;
        float z = (float)(lrand48() % 201 - 100) * 0.01f;
        float scale = s_cameraShakeTimer * 0.1f;
        shake.X = x * scale;
        shake.Y = y * scale;
        shake.Z = z * scale;
    }
    return shake;
}
