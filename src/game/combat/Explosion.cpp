// Explosion.cpp: one source for the retail translation unit Explosion.cpp
// (STT_FILE #4235), verified in miami_tu_v1. It merges the bodies of the former
// per-function units ExplosionAnimCallback.cpp and CombatExplosionLoad.cpp on one
// ISceneNode view. Functions appear in retail address order. Not defined here yet:
// updateShakeFx, applyExplosionDamage and drawExplosion. FactionsManager::getInstance
// is header-inline (WEAK in retail) and called only by applyExplosionDamage, so `used`
// emits it (kept_weak). Retail builds this file with -fstack-protector.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/Explosion.cpp:28. See src/game/world/WCH-LICENSE.txt.
// loadExplosion is reconstructed from Miami retail assembly; its field names are
// provisional. setVisible is ISceneNode slot 18 (+72), matching the slot order in
// WeaponDestructors.cpp, and addChild is slot 23 (+92).

extern "C" int sprintf(char* buffer, const char* format, ...);

namespace glitch {
namespace core { template<class T> class CMatrix4; }
namespace io { class IAttributes; class SAttributeReadWriteOptions; }
namespace video { class IVideoDriver; }
namespace scene {

class ITimelineController;

class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned);
    virtual void onUpdateTime(unsigned);
    virtual void render(void*);
    virtual unsigned getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool); // +72
    virtual void slot19(); virtual void slot20(); virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child); // +92
};

}

namespace collada {
class CColladaFactory;
class CColladaDatabase {
public:
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file,
        bool shared, CColladaFactory* factory);
    static CColladaFactory DefaultFactory;
};
}
}

using glitch::scene::ISceneNode;

void ExplosionAnimCallback(glitch::scene::ITimelineController*, void* data)
{
    static_cast<glitch::scene::ISceneNode*>(data)->setVisible(false);
}

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

class FactionsManager {
public:
    FactionsManager();
    void init();

    // Created on first use through the tagged allocator and initialised once.
    __attribute__((used)) static FactionsManager* getInstance()
    {
        if (!s_factionsManager) {
            s_factionsManager = new ("..\\..\\..\\project_vs2008/..\\sources/Game/Gangstar/FactionsManager.h",
                                     49, 1) FactionsManager();
            s_factionsManager->init();
        }
        return s_factionsManager;
    }

    static FactionsManager* s_factionsManager;
};

struct SceneContext {
    void* unknown0;
    ISceneNode* root;               // +4
};

struct DeviceContext {
    unsigned char unknown0[0x10];
    glitch::video::IVideoDriver* driver; // +16
    unsigned char unknown20[0x1c - 0x14];
    SceneContext* scene;            // +28
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    DeviceContext* device;          // +0x179bc
};

class Explosion {
public:
    static void loadExplosion(int type);

    static ISceneNode* s_explosion[][3];
    static int s_curExplosion[];
};

void Explosion::loadExplosion(int type)
{
    s_curExplosion[type] = (s_curExplosion[type] + 1) % 3;
    if (s_explosion[type][s_curExplosion[type]])
        return;
    char path[64];
    sprintf(path, "./p_explosion_0%i.bdae", type);
    s_explosion[type][s_curExplosion[type]] = glitch::collada::CColladaDatabase::constructScene(
        Application::GetInstance()->device->driver, path, true,
        &glitch::collada::CColladaDatabase::DefaultFactory);
    s_explosion[type][s_curExplosion[type]]->setVisible(false);
    Application::GetInstance()->device->scene->root->addChild(
        s_explosion[type][s_curExplosion[type]]);
}
