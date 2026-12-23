// RenderObject.cpp: one source for the retail translation unit RenderObject.cpp
// (STT_FILE #13049, Game/Gangstar), verified in per-TU mode (miami_tu_v1). It merges the
// RenderObject bodies of the former units RenderObjectDestructors.cpp and
// PhysicAttributesTrivial.cpp on one class view. Not reconstructed here yet: the static
// initializer.
//
// Reconstructed from Miami retail assembly; WCH has the same class in
// src/game/characters/RenderObject.cpp. Render is class-inline (retail WEAK), so the
// destructor is the key function: this file emits _ZTV12RenderObject, an uncredited data
// extra that justifies the Render selection (comdat_referrers).

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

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
    virtual ~RenderObject();
    virtual void Render() const {}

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
