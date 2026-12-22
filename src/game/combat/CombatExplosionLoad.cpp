// Explosion::loadExplosion.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional. Retail builds
// this file with -fstack-protector (the unit flags add it).

extern "C" int sprintf(char* buffer, const char* format, ...);

namespace glitch {
namespace video { class IVideoDriver; }
namespace scene {
class ISceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16(); virtual void slot17();
    virtual void setVisible(bool visible);                  // +72
    virtual void slot19(); virtual void slot20(); virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child);               // +92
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
