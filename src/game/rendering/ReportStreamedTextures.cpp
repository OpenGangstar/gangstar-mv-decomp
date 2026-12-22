// Reconstructed from Miami retail assembly; glitch declarations follow
// StreamTextureResetStream.cpp.
// ReportStreamedTextures is a debug report whose output was compiled out.
// For every streamed texture with a loaded texture (+0x48), it looks up the
// texture parameter IDs of the day (+0x50) and night (+0x54) materials and
// reads the bound textures. Retail reads both from the day material with
// the day parameter ID; the night ID is computed but unused. Member names
// are placeholders.

namespace boost {
template <bool B, class T = void>
struct enable_if_c {
    typedef T type;
};
template <class T>
struct enable_if_c<false, T> {};
template <class Cond, class T = void>
struct enable_if : public enable_if_c<Cond::value, T> {};

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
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
class IReferenceCounted {
public:
    void drop() const;
};

template <class T>
class ISharedMemoryBlockHeader {};

namespace video {
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };

class ITexture : public IReferenceCounted {};

inline void intrusive_ptr_release(ITexture* texture)
{
    texture->drop();
}

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;
};

namespace detail {
template <class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <class Material, class Header>
class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    getParameter(unsigned short id, unsigned int index, T& value) const;
};
}

class CMaterial
    : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    CMaterialRenderer* getMaterialRenderer() const { return renderer; }
private:
    int referenceCount;              // +0
    CMaterialRenderer* renderer;     // +4
};
}
}

class CStreamTexture {
public:
    unsigned char unknown0[0x48];
    glitch::video::ITexture* texture;           // +0x48
    unsigned char unknown4c[4];
    glitch::video::CMaterial* material;         // +0x50
    glitch::video::CMaterial* nightMaterial;    // +0x54
};

template <class T>
struct StreamTextureVector {
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
    T* start;
    T* finish;
    T* endOfStorage;
};

extern StreamTextureVector<CStreamTexture*> gStreamedTextures;

void ReportStreamedTextures()
{
    for (unsigned int i = 0; i < gStreamedTextures.size(); ++i) {
        CStreamTexture* streamTexture = gStreamedTextures[i];
        if (streamTexture->texture) {
            unsigned short dayId =
                streamTexture->material->getMaterialRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0);
            unsigned short nightId =
                streamTexture->nightMaterial->getMaterialRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0);
            (void)nightId;
            boost::intrusive_ptr<glitch::video::ITexture> dayTexture;
            streamTexture->material->getParameter(dayId, 0, dayTexture);
            boost::intrusive_ptr<glitch::video::ITexture> nightTexture;
            streamTexture->material->getParameter(dayId, 0, nightTexture);
        }
    }
}
