// CustomSkinnedMeshSceneNode.cpp: Miami translation unit (retail file symbol index 5672).
// Reconstructed from the Miami retail assembly.
// The static initializer is the only game function that the retail symbol table assigns to this file.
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
