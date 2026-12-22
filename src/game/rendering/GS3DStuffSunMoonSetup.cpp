// Reconstructed from Miami retail assembly.
// SunMoonSetup places a 2048x2048 billboard 1000 units along the direction
// of a sky node, gives it the named texture (material type 8) and attaches
// it under the scene manager's root node.

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

inline void* operator new(unsigned int size, const char* source, int line, int category)
{
    return CustomAlloc(size, source, line, category);
}

namespace boost {
template<class T> class intrusive_ptr {
public:
    ~intrusive_ptr();
private:
    T* px;
};
}

namespace glitch {
namespace core {

template<class T> class vector3d {
public:
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& normalize();
    vector3d<T>& operator*=(const T v)
    {
        X *= v;
        Y *= v;
        Z *= v;
        return *this;
    }
    T X;
    T Y;
    T Z;
};
typedef vector3d<float> vector3df;

template<class T> class dimension2d {
public:
    dimension2d(const T& width, const T& height) : Width(width), Height(height) {}
    T Width;
    T Height;
};
typedef dimension2d<float> dimension2df;

}

namespace video {
class IVideoDriver;
class CMaterial;
enum E_MATERIAL_TYPE { EMT_TYPE_8 = 8 };

class SColor {
public:
    SColor(unsigned char a, unsigned char r, unsigned char g, unsigned char b)
    {
        c[0] = r;
        c[1] = g;
        c[2] = b;
        c[3] = a;
    }
    unsigned char c[4];
};
}

namespace scene {

class ISceneNode {
public:
    virtual void method0();
    virtual void method4();
    virtual void method8();
    virtual void method12();
    virtual void method16();
    virtual void method20();
    virtual void method24();
    virtual void method28();
    virtual void method32();
    virtual void method36();
    virtual void method40();
    virtual void method44();
    virtual void method48();
    virtual void method52();
    virtual void method56();
    virtual void method60();
    virtual void method64();
    virtual void method68();
    virtual void setVisible(bool visible);                    // +72
    virtual void method76();
    virtual void method80();
    virtual void method84();
    virtual void method88();
    virtual void method92();
    virtual void method96();
    virtual void method100();
    virtual void method104();
    virtual void method108();
    virtual void method112();
    virtual void method116();
    virtual void method120();
    virtual void method124();
    virtual void method128();
    virtual void method132();
    virtual void method136();
    virtual void method140();
    virtual void method144();
    virtual void method148();
    virtual void method152();
    virtual void method156();
    virtual const core::vector3df& getAbsolutePosition() const; // +160
    virtual void method164();
    virtual void method168();
    virtual void method172();
    virtual void method176();
    virtual void method180();
    virtual void method184();
    virtual void method188();
    virtual void method192();
    virtual void method196();
    virtual void method200();
    virtual void method204();
    virtual void method208();
    virtual void setAutomaticCulling(int state);              // +212
};

// Polymorphic primary base; places the ISceneNode subobject at +4.
class CBillboardSceneNodeBase {
public:
    virtual void method0();
};

class CBillboardSceneNode : public CBillboardSceneNodeBase, public ISceneNode {
public:
    CBillboardSceneNode(video::IVideoDriver* driver, int id, const core::vector3df& position,
                        const core::dimension2df& size, video::SColor colorTop, video::SColor colorBottom);
    void setMaterial(const boost::intrusive_ptr<video::CMaterial>& material);

private:
    unsigned char storage[488];
};

class RootSceneNode {
public:
    virtual void method0();
    virtual void method4();
    virtual void method8();
    virtual void method12();
    virtual void method16();
    virtual void method20();
    virtual void method24();
    virtual void method28();
    virtual void method32();
    virtual void method36();
    virtual void method40();
    virtual void method44();
    virtual void method48();
    virtual void method52();
    virtual void method56();
    virtual void method60();
    virtual void method64();
    virtual void method68();
    virtual void method72();
    virtual void method76();
    virtual void method80();
    virtual void method84();
    virtual void method88();
    virtual void addChild(ISceneNode* child);                 // +92
};

class CSceneManager {
public:
    unsigned char unknown0[228];
    RootSceneNode* root;                 // +228
};

}
}

class GS3DStuff {
public:
    static boost::intrusive_ptr<glitch::video::CMaterial> CreateMaterial(const char* texture,
                                                                         glitch::video::E_MATERIAL_TYPE type);
};

glitch::video::IVideoDriver* GetVideoDriver();

static const char gs3dStuffSource[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\States\\GS3DStuff.cpp";

glitch::scene::CBillboardSceneNode* SunMoonSetup(glitch::scene::CSceneManager* sceneManager,
                                                 glitch::scene::ISceneNode* skyNode,
                                                 const char* texture)
{
    using namespace glitch;
    core::vector3df position = skyNode->getAbsolutePosition();
    position.normalize();
    position *= 1000.0f;
    video::IVideoDriver* driver = GetVideoDriver();
    scene::CBillboardSceneNode* billboard = new(gs3dStuffSource, 1296, 1) scene::CBillboardSceneNode(
        driver, 0, position, core::dimension2df(2048.0f, 2048.0f),
        video::SColor(255, 255, 255, 255), video::SColor(255, 255, 255, 255));
    billboard->setAutomaticCulling(-1);
    billboard->setVisible(true);
    billboard->setMaterial(GS3DStuff::CreateMaterial(texture, video::EMT_TYPE_8));
    sceneManager->root->addChild(billboard);
    return billboard;
}
