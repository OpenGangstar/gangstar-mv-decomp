// Reconstructed from Miami retail assembly; WCH SpawnPoint::Load is the
// counterpart. Miami keeps the per-metatype tables in global arrays,
// selects spawn constants with a wider switch, and drops WCH's
// material-id clamp. Uncalled virtuals are placeholders.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new[](unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace glitch {
namespace core {
template<class T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator*(T scale) const
    {
        return vector3d(X * scale, Y * scale, Z * scale);
    }

    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion() {}
    quaternion(const vector3d<float>& euler)
    {
        set(euler.X, euler.Y, euler.Z);
    }
    quaternion& operator=(const quaternion& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    quaternion& set(float x, float y, float z);

    float X;
    float Y;
    float Z;
    float W;
};
} // namespace core
} // namespace glitch

typedef glitch::core::vector3d<float> vector3df;

namespace Structs {
struct SpawnPoint {
    int unknown0;
    char* name; // +4
    int unknown8[4];
    char* sceneName; // +24
    char* nodeName; // +28
    int unknown32;
    int position[3]; // +36
    int rotation[3]; // +48
    int unknown60;
    int materialId; // +64
    int count; // +68
    int* values; // +72
    int type; // +76
    int triangleId; // +80
};
} // namespace Structs

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    int GetMetatypeFromName(const char* name);
};

class SpawnPoint {
public:
    struct SpawnConstants {
        int type;
        int unknown4;
        int retryMin;
        int retryMax;
        int respawnMin;
        int respawnMax;
        int unknown24[4];
    };

    void Load(const Structs::SpawnPoint& data);
    void resetSpawnTime(int minimum, int maximum);
    static void add(SpawnPoint* point);
    virtual void slot0();

    void SetRotation(const vector3df& degrees)
    {
        rotation = glitch::core::quaternion(degrees * 0.017453292f);
    }

    static const SpawnConstants s_carSpawnCst;
    static const SpawnConstants s_boatSpawnCst;
    static const SpawnConstants s_civSpawnCst;
    static const SpawnConstants s_prisonerSpawnCst;
    static const SpawnConstants s_parkedCarSpawnCst;
    static const SpawnConstants s_roadBlockSpawnCst;

    vector3df position; // +4
    glitch::core::quaternion rotation; // +16
    unsigned short materialId; // +32
    unsigned short triangleId; // +34
    int unknown36;
    int type; // +40
    unsigned char spawnGroup; // +44
};

extern unsigned char s_metatypesCount[256];
extern unsigned char* s_spawnMetatypes[256];
extern const SpawnPoint::SpawnConstants* s_metatypesSpawnCst[256];

void SpawnPoint::Load(const Structs::SpawnPoint& data)
{
    position = vector3df(static_cast<float>(data.position[0]), static_cast<float>(data.position[1]),
                         static_cast<float>(data.position[2]));
    SetRotation(vector3df(static_cast<float>(data.rotation[0]), static_cast<float>(data.rotation[1]),
                          static_cast<float>(data.rotation[2])));
    materialId = data.materialId;
    triangleId = data.triangleId;
    type = data.type;
    const SpawnConstants* constants;
    switch (data.type) {
    case 16:
        constants = &s_roadBlockSpawnCst;
        break;
    case 3:
        constants = &s_carSpawnCst;
        break;
    case 5:
        constants = &s_boatSpawnCst;
        break;
    case 6:
    case 17:
        constants = &s_parkedCarSpawnCst;
        break;
    case 25:
        constants = &s_prisonerSpawnCst;
        break;
    default:
        constants = &s_civSpawnCst;
        break;
    }
    spawnGroup = GameObjectManager::s_gom->GetMetatypeFromName(data.name);
    if (!s_metatypesCount[spawnGroup]) {
        s_metatypesCount[spawnGroup] = data.count;
        s_spawnMetatypes[spawnGroup] =
            new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\SpawnPoint.cpp", 349, 2)
                unsigned char[s_metatypesCount[spawnGroup]];
        s_metatypesSpawnCst[spawnGroup] = constants;
        for (int index = 0; index < s_metatypesCount[spawnGroup]; ++index)
            s_spawnMetatypes[spawnGroup][index] = data.values[index];
    }
    resetSpawnTime(s_metatypesSpawnCst[spawnGroup]->retryMin, s_metatypesSpawnCst[spawnGroup]->retryMax);
    delete[] data.sceneName;
    delete[] data.name;
    delete[] data.nodeName;
    delete[] data.values;
    add(this);
}
