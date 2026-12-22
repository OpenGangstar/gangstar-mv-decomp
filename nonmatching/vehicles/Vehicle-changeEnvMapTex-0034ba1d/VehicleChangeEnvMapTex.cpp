// Vehicle::changeEnvMapTex(bool), Miami reconstruction from retail assembly.
// Swaps the reflection texture bound to the "reflexion-sampler" parameter of the vehicle's
// "car_texture" material between the day and night environment maps.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

extern "C" int strcmp(const char* a, const char* b);

namespace boost {
template<bool B, class T = void> struct enable_if_c { typedef T type; };
template<class T> struct enable_if_c<false, T> {};
template<class Cond, class T = void> struct enable_if : public enable_if_c<Cond::value, T> {};

template<class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr() { if (px) intrusive_ptr_release(px); }
    T* get() const { return px; }
    T* operator->() const { return px; }

private:
    T* px;
};
}

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};

template<class T> class ISharedMemoryBlockHeader;

namespace core {
struct SSharedStringData {
    int referenceCount;
    char text[1];
};
inline const char* c_str(const SSharedStringData* data) { return data ? data->text : 0; }
}

namespace video {
class ITexture : public IReferenceCounted {};
class CMaterial;

namespace detail {
template<class T> struct SIsValidSetMaterialParamaterOverload { static const bool value = true; };

template<class TMaterial, class THeader> class IMaterialParameters {
public:
    template<class TValue>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<TValue>, bool>::type
    setParameter(unsigned short parameter, unsigned int index, const TValue& value);
};
}

struct SShaderParameterDef {
    core::SSharedStringData* name;
    unsigned char unobserved4[12];
};

class CMaterialRenderer {
public:
    unsigned char unobserved0[14];
    unsigned short parameterCount;             // +14
    unsigned char unobserved10[16];
    SShaderParameterDef* parameterDefs;        // +32

    const SShaderParameterDef* getParameterDef(unsigned short index) const
    {
        return index < parameterCount ? &parameterDefs[index] : 0;
    }
};

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    unsigned char unobserved0[4];
    CMaterialRenderer* renderer;               // +4
    unsigned char unobserved8[8];
    core::SSharedStringData* name;             // +16
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char* name, const char* group);
};

class IVideoDriver {
public:
    unsigned char unobserved0[224];
    CTextureManager* textureManager;           // +224
};
}

namespace scene {
class ISceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index); // slot 33 (+132)
    virtual unsigned int getMaterialCount() const; // slot 34 (+136)
};
}
}

inline void intrusive_ptr_release(glitch::video::ITexture* texture) { texture->drop(); }
void intrusive_ptr_release(glitch::video::CMaterial* material);

namespace boost {
template<> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
}

glitch::video::IVideoDriver* GetVideoDriver();

class Vehicle {
public:
    void changeEnvMapTex(bool day);

    unsigned char unobserved0[16];
    glitch::scene::ISceneNode* sceneNode;     // +16
    unsigned char unobserved14[0x3ec - 0x14];
    bool dayEnvMap;                            // 0x3ec
};

void Vehicle::changeEnvMapTex(bool day)
{
    if (dayEnvMap == day)
        return;
    const char* textureName = day ? "car_body_reflection.tga" : "car_body_reflection_night.tga";
    glitch::scene::ISceneNode* node = sceneNode;
    if (!node)
        return;
    for (unsigned int i = 0; i < node->getMaterialCount(); ++i) {
        boost::intrusive_ptr<glitch::video::CMaterial> material = node->getMaterial(i);
        if (strcmp(glitch::core::c_str(material->name), "car_texture") == 0) {
            for (unsigned short j = 0; j < material->renderer->parameterCount; ++j) {
                const glitch::video::SShaderParameterDef* def = material->renderer->getParameterDef(j);
                if (strcmp(glitch::core::c_str(def->name), "reflexion-sampler") == 0) {
                    boost::intrusive_ptr<glitch::video::ITexture> texture =
                        GetVideoDriver()->textureManager->getTexture(textureName, 0);
                    material->setParameter(j, 0, texture);
                    dayEnvMap = day;
                    return;
                }
            }
        }
    }
    dayEnvMap = day;
}
