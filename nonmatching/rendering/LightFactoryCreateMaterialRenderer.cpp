// Reconstructed from Miami retail assembly.
// CLightFactory::createMaterialRenderer: on phones that are not in
// low-performance mode, effects for car textures and Johnny's character
// that bind two or three parameters of type 2 get the "CarEnvMap" effect
// from ./car_env_mat_iphone3g.bdae instead. Every other effect is built by
// glitch's collada factory. Field names are inferred from use.

extern "C" char* strstr(const char* haystack, const char* needle);

namespace glitch { namespace video { class CMaterialRenderer; } }

namespace boost {
inline void intrusive_ptr_add_ref(glitch::video::CMaterialRenderer* renderer);

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr();
private:
    T* px;
};
}

namespace glitch {
namespace video {
class IVideoDriver;
class CMaterialRenderer {
public:
    int referenceCount;   // +0
};
}

namespace collada {
class CRootSceneNode;
class CColladaFactory;

struct SEffectParameter {
    unsigned char unknown0[8];
    int type;             // +0x08
    unsigned char unknownC[0x18 - 0xc];
};

struct SEffect {
    unsigned char unknown0[4];
    const char* name;               // +0x04
    unsigned char unknown8[0x10 - 8];
    int parameterCount;             // +0x10
    SEffectParameter* parameters;   // +0x14
};

class CColladaDatabase {
public:
    static CColladaFactory DefaultFactory;

    CColladaDatabase(const char* file, CColladaFactory* factory);
    ~CColladaDatabase();
    boost::intrusive_ptr<video::CMaterialRenderer> constructEffect(video::IVideoDriver* driver,
                                                                   const char* name,
                                                                   CRootSceneNode* root) const;
private:
    void* unknown0;
    void* unknown4;
};

class CColladaFactory {
public:
    virtual ~CColladaFactory();
    boost::intrusive_ptr<video::CMaterialRenderer> createMaterialRenderer(
        const CColladaDatabase& database, video::IVideoDriver* driver, SEffect* effect,
        const char* technique, const char* profile, CRootSceneNode* root);
};
}
}

namespace boost {
inline void intrusive_ptr_add_ref(glitch::video::CMaterialRenderer* renderer)
{
    ++renderer->referenceCount;
}
}

struct SPhonePerf {
    bool unknown0;
    bool lowPerformance;   // +1
};

extern SPhonePerf gPhonePerf;

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    boost::intrusive_ptr<glitch::video::CMaterialRenderer> createMaterialRenderer(
        const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
        glitch::collada::SEffect* effect, const char* technique, const char* profile,
        glitch::collada::CRootSceneNode* root);
};

enum { EPT_SAMPLER = 2 };

boost::intrusive_ptr<glitch::video::CMaterialRenderer> CLightFactory::createMaterialRenderer(
    const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
    glitch::collada::SEffect* effect, const char* technique, const char* profile,
    glitch::collada::CRootSceneNode* root)
{
    if (!gPhonePerf.lowPerformance) {
        const bool isCar = strstr(effect->name, "car_texture") || strstr(technique, "car_texture")
                           || strstr(effect->name, "char_johnny")
                           || strstr(technique, "char_johnny");
        int samplers = 0;
        for (int i = 0; i < effect->parameterCount; ++i) {
            if (effect->parameters[i].type == EPT_SAMPLER)
                ++samplers;
        }
        if ((samplers == 2 || samplers == 3) && isCar) {
            glitch::collada::CColladaDatabase environment(
                "./car_env_mat_iphone3g.bdae", &glitch::collada::CColladaDatabase::DefaultFactory);
            boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer =
                environment.constructEffect(driver, "CarEnvMap", 0);
            return renderer;
        }
    }
    return glitch::collada::CColladaFactory::createMaterialRenderer(database, driver, effect,
                                                                    technique, profile, root);
}
