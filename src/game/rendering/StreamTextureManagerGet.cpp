// Reconstructed from Miami retail assembly.
// CStreamTextureManager::Get: the manager singleton, a function-local
// static constructed on first use and destroyed at exit. The translation
// unit also carries glitch::ps::vHalf from the particle headers, which
// leads the unit's .bss block before the singleton's guard. The manager
// holds three texture vectors and one more word (40 bytes).

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X;
    T Y;
    T Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

class CStreamTextureManager {
public:
    CStreamTextureManager();
    ~CStreamTextureManager();

    static CStreamTextureManager* Get();

    unsigned char storage[40];
};

CStreamTextureManager* CStreamTextureManager::Get()
{
    static CStreamTextureManager s_Inst;
    return &s_Inst;
}
