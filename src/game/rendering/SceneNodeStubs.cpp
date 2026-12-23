// Reconstructed from Miami retail assembly.

namespace glitch {
namespace video { struct SColor { unsigned char r, g, b, a; }; }
namespace scene {
class CSceneManager {
public:
    void update(float time, bool force);
};
}
}

class CCustomSceneManager : public glitch::scene::CSceneManager {
public:
    void update(float time, bool force);
};

void CCustomSceneManager::update(float time, bool force)
{
    glitch::scene::CSceneManager::update(time, force);
}

class CLowResCitySceneManager {
public:
    float getNearPlane();
    void setNearPlane(float nearPlane);

    char pad0[692];
    float m_nearPlane;                  // +692
};

float CLowResCitySceneManager::getNearPlane()
{
    return m_nearPlane;
}

void CLowResCitySceneManager::setNearPlane(float nearPlane)
{
    m_nearPlane = nearPlane;
}

class CustomSceneNodeAnimatorFilter {
public:
    void setFilter(int first, int second, bool enabled);

    void* vtable;
    int m_first;                        // +4
    int m_second;                       // +8
    bool m_enabled;                     // +12
};

class CustomSceneNodeAnimatorSnapShot {
public:
    void GetBufferFrom(CustomSceneNodeAnimatorSnapShot* other);
    void applyAnimationValues(unsigned int time);

    char pad0[104];
    void* m_buffer;                     // +104
};

