// Reconstructed from Miami retail assembly.

namespace glitch {
namespace scene { class ISceneNode; }
namespace video { struct SColor { unsigned char r, g, b, a; }; }
}

class StateMachine;
class LODSceneNode;
struct WorldDescriptor;

class Application {
public:
    static Application* GetInstance();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stopAllSounds(int);
};

class GS3DStuff {
public:
    enum eColorType { COLOR_DIFFUSE };

    void SetVisibility(glitch::scene::ISceneNode* node, bool visible);
    void SetAlpha(glitch::scene::ISceneNode* node, unsigned char alpha, eColorType type);
    void SetColor(glitch::scene::ISceneNode* node, glitch::video::SColor color, eColorType type);
    void AddXRef(glitch::scene::ISceneNode* node);
    void setSkyColor(bool night);
    bool isDrawable();
    glitch::scene::ISceneNode* parseSceneNodeForLOD(glitch::scene::ISceneNode* node, LODSceneNode* lod);
    void loadCityPart(const WorldDescriptor& world, glitch::scene::ISceneNode*& root);
    void dtor(const StateMachine* machine);
    void unload();
    void tearDown();

    char pad0[17];
    bool m_drawable;
};

void GS3DStuff::SetVisibility(glitch::scene::ISceneNode*, bool) {}

void GS3DStuff::SetAlpha(glitch::scene::ISceneNode*, unsigned char, eColorType) {}

void GS3DStuff::SetColor(glitch::scene::ISceneNode*, glitch::video::SColor, eColorType) {}

void GS3DStuff::AddXRef(glitch::scene::ISceneNode*) {}

void GS3DStuff::setSkyColor(bool) {}

bool GS3DStuff::isDrawable()
{
    return m_drawable;
}

glitch::scene::ISceneNode* GS3DStuff::parseSceneNodeForLOD(glitch::scene::ISceneNode* node, LODSceneNode*)
{
    return node;
}

void GS3DStuff::loadCityPart(const WorldDescriptor&, glitch::scene::ISceneNode*&)
{
    Application::GetInstance();
}

void GS3DStuff::dtor(const StateMachine*)
{
    tearDown();
}

void GS3DStuff::unload()
{
    SoundManager::getInstance()->stopAllSounds(0);
}
