// RenderObject constructors (C1, C2) and destructors (D2, D1 and the deleting D0).
// Reconstructed from Miami retail assembly; WCH has the same class in
// src/game/characters/RenderObject.cpp. Render is declared before the destructor
// so it is the key function: the vtable is not emitted here and is referenced
// through the GOT, as in retail.

class GameObject;

namespace glitch {
namespace video { class IVideoDriver; }
namespace scene { class ISceneManager; }
}

struct Device {
    unsigned char unobserved0[0x10];
    glitch::video::IVideoDriver* videoDriver;       // +0x10
    unsigned char unobserved14[8];
    glitch::scene::ISceneManager* sceneManager;     // +0x1c
};

class Application {
public:
    static Application* GetInstance();
    Device* GetDevice() const { return device; }

private:
    unsigned char unobserved0[0x179bc];
    Device* device;                                 // +0x179bc
};

class RenderObject {
public:
    explicit RenderObject(GameObject* owner);
    virtual void Render() const;
    virtual ~RenderObject();

private:
    GameObject* owner;                              // +4
    glitch::scene::ISceneManager* sceneManager;     // +8
    glitch::video::IVideoDriver* videoDriver;       // +0xc
};

RenderObject::RenderObject(GameObject* object)
    : owner(object)
{
    Application* app = Application::GetInstance();
    sceneManager = app->GetDevice()->sceneManager;
    videoDriver = app->GetDevice()->videoDriver;
}

void operator delete(void*) throw();

RenderObject::~RenderObject()
{
}
