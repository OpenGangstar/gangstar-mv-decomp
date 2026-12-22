// Reconstructed from Miami retail assembly.
// Car metatypes (kinds 3 and 5) use the car spawn centre.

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
    const glitch::core::vector3d<float>& GetOutterSpawnCenter() const;

    static glitch::core::vector3d<float> s_outterCenterCar;
    static glitch::core::vector3d<float> s_outterCenterParkedCar;

private:
    char unknown0[44];
    unsigned char metatype; // +44
};

const glitch::core::vector3d<float>& SpawnPoint::GetOutterSpawnCenter() const
{
    int kind = s_metatypesSpawnCst[metatype]->kind;
    if (kind == 3 || kind == 5)
        return s_outterCenterCar;
    return s_outterCenterParkedCar;
}
