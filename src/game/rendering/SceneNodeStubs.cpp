// Reconstructed from Miami retail assembly.

namespace glitch {
namespace video { struct SColor { unsigned char r, g, b, a; }; }
namespace scene {
class ISceneNode;
class CSceneManager {
public:
    void update(float time, bool force);
};
}
namespace collada {
class CColladaDatabase;
class CColladaFactory {
public:
    glitch::scene::ISceneNode* createScene(const CColladaDatabase& database);
};
}
}

class CustomSkyBoxSceneNode {
public:
    void setSunColor(glitch::video::SColor color);
};

void CustomSkyBoxSceneNode::setSunColor(glitch::video::SColor) {}

class CCustomSceneManager : public glitch::scene::CSceneManager {
public:
    void update(float time, bool force);
};

void CCustomSceneManager::update(float time, bool force)
{
    glitch::scene::CSceneManager::update(time, force);
}

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    glitch::scene::ISceneNode* createScene(const glitch::collada::CColladaDatabase& database);
};

glitch::scene::ISceneNode* CLightFactory::createScene(const glitch::collada::CColladaDatabase& database)
{
    return glitch::collada::CColladaFactory::createScene(database);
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

void CustomSceneNodeAnimatorFilter::setFilter(int first, int second, bool enabled)
{
    m_first = first;
    m_second = second;
    m_enabled = enabled;
}

class CustomSceneNodeAnimatorSnapShot {
public:
    void GetBufferFrom(CustomSceneNodeAnimatorSnapShot* other);
    void applyAnimationValues(unsigned int time);

    char pad0[104];
    void* m_buffer;                     // +104
};

void CustomSceneNodeAnimatorSnapShot::GetBufferFrom(CustomSceneNodeAnimatorSnapShot* other)
{
    void* mine = m_buffer;
    m_buffer = other->m_buffer;
    other->m_buffer = mine;
}

void CustomSceneNodeAnimatorSnapShot::applyAnimationValues(unsigned int) {}

class CCustomBatchGridSceneNode {
public:
    struct SToProcess { void out(int, int, int, int); };
    struct SToDelete { void out(int, int, int, int); };
};

void CCustomBatchGridSceneNode::SToProcess::out(int, int, int, int) {}

void CCustomBatchGridSceneNode::SToDelete::out(int, int, int, int) {}

namespace Data {
class AnimationDescriptor { public: void finalize(); };
class AnimationSet { public: void finalize(); };
void AnimationDescriptor::finalize() {}
void AnimationSet::finalize() {}
}

class RetroEffect {
public:
    int getDrawingLayer() const;
};

int RetroEffect::getDrawingLayer() const
{
    return 0;
}

namespace ASprite {
class Renderer {
public:
    virtual ~Renderer();
    void Begin();
    void Clear();

    char pad4[20];
    int m_count;                        // +24
};

void Renderer::Begin()
{
    m_count = 0;
}

void Renderer::Clear()
{
    delete this;
}
}
