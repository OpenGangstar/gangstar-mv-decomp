// Float.cpp: Miami translation unit (retail file symbol index 93).
// Reconstructed from the Miami retail assembly.
// The static initializer is the only game function that the retail symbol table assigns to this file.
// The rest of the file is the constants of class Float.
// It sets glitch::ps::vHalf, a static of a shared engine header.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Angle constants. The factors convert between radians and degrees.
class Float {
public:
    static const float PI;
    static const float HALF_PI;
    static const float EPSILON;
    static const float TO_DEGREE_FACTOR;
    static const float TO_RADIAN_FACTOR;
};

const float Float::PI = 3.14159265f;
const float Float::HALF_PI = PI / 2.0f;
const float Float::EPSILON = 0.001f;
const float Float::TO_DEGREE_FACTOR = 180.0f / PI;
const float Float::TO_RADIAN_FACTOR = PI / 180.0f;
