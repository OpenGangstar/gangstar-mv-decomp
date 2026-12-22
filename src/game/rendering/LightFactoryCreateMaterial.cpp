// Reconstructed from Miami retail assembly.
// CLightFactory::createMaterial: build the material with glitch's collada
// factory. With dynamic lights enabled, switch it to the "fog+lighting"
// technique when the renderer has one and, when the factory asks for it
// and the phone is not in low-performance mode, set four colour
// parameters (shader parameter types 6, 5, 8 and 7). Finally it takes and
// releases a reference to each texture parameter's texture (sampler type
// 11), which has no other effect. The loop bound is read through an inline
// accessor; that gives retail's compare operand order. Field names are
// inferred from use.

namespace glitch { namespace video { class CMaterial; class ITexture; } }

namespace boost {
void intrusive_ptr_add_ref(glitch::video::CMaterial* material);
void intrusive_ptr_release(glitch::video::CMaterial* material);
inline void intrusive_ptr_add_ref(glitch::video::ITexture* texture);
inline void intrusive_ptr_release(glitch::video::ITexture* texture);

template <bool B, class T = void>
struct enable_if_c {
    typedef T type;
};
template <class Cond, class T = void>
struct enable_if : public enable_if_c<Cond::value, T> {
};

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T* operator->() const { return px; }
private:
    T* px;
};
}

namespace glitch {
template <class T> class ISharedMemoryBlockHeader;

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    void grab() const { ++referenceCount; }
    bool drop() const;
    mutable int referenceCount;
};

namespace video {
class IVideoDriver;
class ITexture : public IReferenceCounted {
};

enum E_SHADER_PARAMETER_TYPE {
    ESPT_COLOR_5 = 5,
    ESPT_COLOR_6 = 6,
    ESPT_COLOR_7 = 7,
    ESPT_COLOR_8 = 8
};

struct SColor {
    SColor(unsigned char a, unsigned char r, unsigned char g, unsigned char b)
        : A(a), R(r), G(g), B(b) {}
    unsigned char A;
    unsigned char R;
    unsigned char G;
    unsigned char B;
};

class CMaterialRenderer {
public:
    unsigned char getTechniqueID(const char* name) const;
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;
};

class CMaterial;

namespace detail {
template <class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <class TMaterial, class THeader>
class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T& value);
};
}

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    int referenceCount;              // +0
    CMaterialRenderer* renderer;     // +4
    unsigned char technique;         // +8
};
}

namespace collada { class CRootSceneNode; }

namespace collada {
class CColladaDatabase;

struct STextureSource {
    unsigned char unknown0[0x10];
    video::ITexture* texture;        // +0x10
};

struct SImageRef {
    STextureSource* source;          // +0
};

struct SEffectParameter {
    unsigned char unknown0[8];
    int type;                        // +0x08
    unsigned char unknownC[0x14 - 0xc];
    SImageRef** image;               // +0x14
};

struct SMaterial {
    unsigned char unknown0[0x10];
    int parameterCount;              // +0x10
    SEffectParameter* parameters;    // +0x14

    int getParameterCount() const { return parameterCount; }
};

class CColladaFactory {
public:
    virtual ~CColladaFactory();
    boost::intrusive_ptr<video::CMaterial> createMaterial(const CColladaDatabase& database,
                                                          video::IVideoDriver* driver,
                                                          SMaterial* material,
                                                          collada::CRootSceneNode* root);
};
}
}

namespace boost {
inline void intrusive_ptr_add_ref(glitch::video::ITexture* texture) { texture->grab(); }
inline void intrusive_ptr_release(glitch::video::ITexture* texture) { texture->drop(); }
}

struct SPhonePerf {
    bool unknown0;
    bool lowPerformance;   // +1
};

extern bool gUseDynamicLights;
extern SPhonePerf gPhonePerf;

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    boost::intrusive_ptr<glitch::video::CMaterial> createMaterial(
        const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
        glitch::collada::SMaterial* material, glitch::collada::CRootSceneNode* root);

    bool unknown4;
    bool useLightColors;   // +5
};

enum { ESAMPLER_TEXTURE = 11 };

boost::intrusive_ptr<glitch::video::CMaterial> CLightFactory::createMaterial(
    const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
    glitch::collada::SMaterial* material, glitch::collada::CRootSceneNode* root)
{
    boost::intrusive_ptr<glitch::video::CMaterial> result =
        glitch::collada::CColladaFactory::createMaterial(database, driver, material, root);
    if (gUseDynamicLights) {
        const unsigned char technique = result->renderer->getTechniqueID("fog+lighting");
        if (technique != 0xff)
            result->technique = technique;

        if (useLightColors && !gPhonePerf.lowPerformance) {
            result->setParameter(result->renderer->getParameterID(glitch::video::ESPT_COLOR_6, 0), 0,
                                 glitch::video::SColor(150, 150, 150, 150));
            result->setParameter(result->renderer->getParameterID(glitch::video::ESPT_COLOR_5, 0), 0,
                                 glitch::video::SColor(150, 150, 150, 150));
            result->setParameter(result->renderer->getParameterID(glitch::video::ESPT_COLOR_8, 0), 0,
                                 glitch::video::SColor(50, 50, 50, 50));
            result->setParameter(result->renderer->getParameterID(glitch::video::ESPT_COLOR_7, 0), 0,
                                 glitch::video::SColor(255, 255, 255, 255));
        }

        for (int i = 0; i < material->getParameterCount(); ++i) {
            glitch::collada::SEffectParameter& parameter = material->parameters[i];
            if (parameter.type == ESAMPLER_TEXTURE && *parameter.image) {
                glitch::video::ITexture* texture = (*parameter.image)->source->texture;
                if (texture)
                    boost::intrusive_ptr<glitch::video::ITexture> reference(texture);
            }
        }
    }
    return result;
}
