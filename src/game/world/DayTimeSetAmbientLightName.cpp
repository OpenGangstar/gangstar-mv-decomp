// Reconstructed from Miami retail assembly.
// Selects the ambient light scene node "<name>-light" (falling back to the
// default ambient light), captures the previous light's colour as the blend
// start and restarts the 1000 ms ambient blend.

extern "C" int sprintf(char* buffer, const char* format, ...);

extern const char* gDefaultAmbientLightName;

namespace glitch {
namespace memory {
extern void* Matrix4Pool;
}

namespace video {
struct SColorf {
    float r, g, b, a;
};

class CLight {
public:
    ~CLight()
    {
        if (__builtin_expect(!ownsMatrix, 1)) {
            void* block = matrix;
            *(void**)block = memory::Matrix4Pool;
            memory::Matrix4Pool = block;
        }
        matrix = 0;
    }

    int referenceCount;
    char unknown4[16];
    SColorf diffuse; // +20
    char unknown36[44];
    void* matrix;    // +80
    bool ownsMatrix; // +84
};

inline void intrusive_ptr_add_ref(CLight* light) { ++light->referenceCount; }
inline void intrusive_ptr_release(CLight* light)
{
    if (__builtin_expect(--light->referenceCount == 0, 1))
        delete light;
}
} // namespace video

namespace scene {
class ISceneNode {
public:
    ISceneNode* getSceneNodeFromUID(const char* uid);
};
} // namespace scene
} // namespace glitch

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    T* operator->() const { return px; }

private:
    T* px;
};
} // namespace boost

class LightSceneNode : public glitch::scene::ISceneNode {
public:
    char unknown0[304];
    glitch::video::CLight* light; // +304
};

class GS3DStuff {
public:
    static glitch::scene::ISceneNode* lightNode;
};

class DayTime {
public:
    void setAmbientLightName(const char* name);

private:
    unsigned char unknown0[272];
    LightSceneNode* ambientNode;          // +272
    int ambientBlendTime;                 // +276
    glitch::video::SColorf previousColor; // +280
};

void DayTime::setAmbientLightName(const char* name)
{
    char uid[64];
    sprintf(uid, "%s-light", name);
    LightSceneNode* node =
        (LightSceneNode*)GS3DStuff::lightNode->getSceneNodeFromUID(uid);
    if (!node)
        node = (LightSceneNode*)GS3DStuff::lightNode->getSceneNodeFromUID(
            gDefaultAmbientLightName);
    if (ambientNode != node) {
        if (ambientNode)
            previousColor =
                boost::intrusive_ptr<glitch::video::CLight>(ambientNode->light)->diffuse;
        ambientBlendTime = 1000;
        ambientNode = node;
    }
}
