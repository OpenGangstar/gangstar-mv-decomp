// Reconstructed from Miami retail assembly.
// Car kinds (3, 5) and parked-car kinds (16, 17) have their own inner centres.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;
};
} // namespace core
} // namespace glitch

struct MetatypeSpawnConstants {
    int kind; // +0
};

extern MetatypeSpawnConstants* s_metatypesSpawnCst[];

class SpawnPoint {
public:
    const glitch::core::vector3d<float>& GetInnerSpawnCenter() const;

    static glitch::core::vector3d<float> s_innerCenterCar;
    static glitch::core::vector3d<float> s_innerCenterParkedCar;
    static glitch::core::vector3d<float> s_innerCenterCiv;

private:
    char unknown0[44];
    unsigned char metatype; // +44
};

const glitch::core::vector3d<float>& SpawnPoint::GetInnerSpawnCenter() const
{
    int kind = s_metatypesSpawnCst[metatype]->kind;
    if (kind == 5 || kind == 3)
        return s_innerCenterCar;
    if (kind == 17)
        return s_innerCenterParkedCar;
    if (kind == 16)
        return s_innerCenterParkedCar;
    return s_innerCenterCiv;
}
