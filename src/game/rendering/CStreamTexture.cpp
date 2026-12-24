// CStreamTexture.cpp: Miami translation unit (retail file symbol index 5819).
// Reconstructed from the Miami retail assembly; the glitch declarations
// follow GS3DStuffCreateMaterial.cpp. The class views are partial: only the
// fields that the matched functions use. Member names are inferred from use.
// The constructors and loadPVRTexture are not matched yet.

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

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
void operator delete(void* pointer);
extern "C" char* strstr(const char* text, const char* pattern);

// The retail allocations record the original source path.
#define STREAM_TEXTURE_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CStreamTexture.cpp"

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

// STLport's node allocator and the allocator<T>::deallocate step above it. Both the string and
// the vector destructor of this unit go through the same non-template function.
namespace std {
class __node_alloc {
public:
    static void deallocate(void* p, unsigned int n)
    {
        if (n > 128)
            ::operator delete(p);
        else
            _M_deallocate(p, n);
    }

private:
    static void _M_deallocate(void* p, unsigned int n);
};

template <class C> struct char_traits;
template <class T> class allocator {
public:
    static void deallocate(T* pointer, unsigned int count)
    {
        if (pointer)
            __node_alloc::deallocate(pointer, count * sizeof(T));
    }
};
template <class C, class Traits, class Allocator> class basic_string;
typedef basic_string<char, char_traits<char>, allocator<char> > string;
}

// STLport short-string layout: a 16-byte static buffer in a union with the
// heap pointer.
struct ShortString {
    ~ShortString()
    {
        if (endOfStorage != staticBuffer + 16 && start)
            std::allocator<char>::deallocate(start, endOfStorage - start);
    }
    const char* c_str() const { return endOfStorage == staticBuffer + 16 ? staticBuffer : start; }
    union {
        char* start;
        char staticBuffer[16];
    };
    bool empty() const { return begin() == finish; }
    const char* begin() const { return c_str(); }
    char* finish;
    char* endOfStorage;
};

namespace std {
template <>
class basic_string<char, char_traits<char>, allocator<char> > : public ShortString {
public:
    basic_string(const char* source, const allocator<char>& alloc = allocator<char>());
};
}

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
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr& operator=(T* other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* old = other.px;
        other.px = px;
        px = old;
    }
    T* operator->() const { return px; }
    T* get() const { return px; }
    operator bool() const { return px != 0; }

private:
    T* px;
};
}

namespace glitch {
namespace video {
class CMaterial;
class CMaterialRenderer;
}
}

// Retail calls the out-of-line copies kept by other translation units.
namespace boost {
template <>
intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
template <>
intrusive_ptr<glitch::video::CMaterialRenderer>::~intrusive_ptr();
}

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    void grab() const { ++referenceCounter; }
    void drop() const;

private:
    mutable int referenceCounter; // +4
};

template <class T>
class ISharedMemoryBlockHeader {};

namespace io {
class IReadFile;
typedef void (*ReadCallback)(int, int, IReadFile*, void*);

class IReadFile {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void readAsync(void* buffer, unsigned int size, ReadCallback callback,
                           void* userData);   // slot 4
    virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual unsigned int getSize();           // slot 8
    virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual bool isOpen();                    // slot 15
};

class CGlfReadFile : public IReadFile {
public:
    CGlfReadFile(const char* fileName);
    unsigned char storage[44 - 4];
};
}

namespace core {
namespace detail {
namespace sidedcollection { struct SValueTraits; }

template <class TValue, class TId, bool B, class TProperties, class TTraits>
class SIDedCollection {
public:
    static const TValue Invalid;
};
}
}

namespace video {
enum E_PIXEL_FORMAT { EPF_UNKNOWN = 0x7fffffff };
enum E_SHADER_PARAMETER_TYPE {
    ESPT_TEXTURE = 2,
    ESPT_COLOR_5 = 5,
    ESPT_COLOR_6 = 6,
    ESPT_FLOAT_10 = 10
};

class SColor {
public:
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : r(red), g(green), b(blue), a(alpha) {}
    unsigned char r, g, b, a;
};

namespace pixel_format {
unsigned int computeMipmapSizeInBytes(E_PIXEL_FORMAT format, unsigned int width,
                                      unsigned int height, unsigned char level, bool cube);
}

class ITexture : public IReferenceCounted {
public:
    unsigned short getId() const { return id; }

private:
    unsigned char unknown8[64 - 8];
    unsigned short id; // +64
};

inline void intrusive_ptr_add_ref(ITexture* texture)
{
    texture->grab();
}

inline void intrusive_ptr_release(ITexture* texture)
{
    texture->drop();
}

struct SRenderPass {
    void setFlag(unsigned int flag)
    {
        const unsigned int old = flags;
        flags = old | flag;
        if (!(old & flag))
            dirty = true;
    }
    unsigned char unknown0[4];
    unsigned int flags; // +4
    unsigned char unknown8[48 - 8];
    bool dirty;         // +48
};

struct STechnique {
    unsigned char unknown0[8];
    SRenderPass* passes; // +8
};

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;
    STechnique& getTechnique(unsigned char index) const { return techniques[index]; }

private:
    friend void intrusive_ptr_add_ref(CMaterialRenderer* renderer);
    int referenceCount;      // +0
    unsigned char unknown4[24 - 4];
    STechnique* techniques;  // +24
};

inline void intrusive_ptr_add_ref(CMaterialRenderer* renderer)
{
    ++renderer->referenceCount;
}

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
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T& value);
};
}

class CMaterial
    : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
    friend void intrusive_ptr_add_ref(CMaterial* material);

public:
    CMaterialRenderer* getMaterialRenderer() const { return renderer.get(); }
    const boost::intrusive_ptr<CMaterialRenderer>& getRendererPtr() const { return renderer; }
    unsigned char getTechnique() const;
    static boost::intrusive_ptr<CMaterial> allocate(const boost::intrusive_ptr<CMaterialRenderer>& renderer,
                                                    const char* name, unsigned char flags);

private:
    int referenceCount;                              // +0
    boost::intrusive_ptr<CMaterialRenderer> renderer; // +4
};

inline void intrusive_ptr_add_ref(CMaterial* material)
{
    ++material->referenceCount;
}

namespace detail {
namespace texturemanager { struct STextureProperties; }
namespace materialrenderermanager { struct SProperties; }
}

struct SMaterialRendererEntry {
    boost::intrusive_ptr<CMaterialRenderer> value;
    int properties;
};

class CMaterialRendererManager {
public:
    typedef core::detail::SIDedCollection<boost::intrusive_ptr<CMaterialRenderer>, unsigned short, false,
                                          detail::materialrenderermanager::SProperties,
                                          core::detail::sidedcollection::SValueTraits>
        Collection;

    boost::intrusive_ptr<CMaterialRenderer> getMaterialRenderer(unsigned short id) const
    {
        return id < static_cast<unsigned int>(entriesEnd - entriesBegin) ? entriesBegin[id].value
                                                                         : Collection::Invalid;
    }

private:
    unsigned char unknown0[0x18];
    SMaterialRendererEntry* entriesBegin; // +0x18
    SMaterialRendererEntry* entriesEnd;   // +0x1c
};

struct STextureRecord {
    unsigned char unknown0[24];
    std::string name; // +24
};

struct STextureEntry {
    boost::intrusive_ptr<ITexture> value;
    STextureRecord* record;
};

class CTextureManager {
public:
    typedef core::detail::SIDedCollection<boost::intrusive_ptr<ITexture>, unsigned short, false,
                                          detail::texturemanager::STextureProperties,
                                          core::detail::sidedcollection::SValueTraits>
        Collection;

    void removeTexture(ITexture* texture);
    const boost::intrusive_ptr<ITexture>& getTexture(unsigned short id) const
    {
        return id < static_cast<unsigned int>(entriesEnd - entriesBegin) ? entriesBegin[id].value
                                                                         : Collection::Invalid;
    }
    const std::string& getTextureName(unsigned short id) const { return entriesBegin[id].record->name; }

private:
    unsigned char unknown0[0x18];
    STextureEntry* entriesBegin; // +0x18
    STextureEntry* entriesEnd;   // +0x1c
};

struct IVideoDriverView {
    unsigned char unknown0[0xdc];
    CMaterialRendererManager* materialRendererManager; // +0xdc
    CTextureManager* textureManager;                   // +0xe0
};
}
}

glitch::video::IVideoDriverView* GetVideoDriver();

enum E_CUSTOM_MATERIAL_TYPE {
    CUSTOM_MATERIAL_UNLIT_ALPHATEST = 20,
    CUSTOM_MATERIAL_UNLIT = 25,
    CUSTOM_MATERIAL_FORCE_WORD = 0x7fffffff
};

class GS3DStuff {
public:
    static int CreateMaterialRenderer(const char* name, E_CUSTOM_MATERIAL_TYPE type);
};

struct DeviceView {
    unsigned char unknown0[0x10];
    glitch::video::IVideoDriverView* driver; // +0x10
};

class Application {
public:
    static Application* GetInstance();
    DeviceView* GetDevice() const { return device; }

private:
    unsigned char unknown0[0x179bc];
    DeviceView* device; // +0x179bc
};

class CStreamTextureManager {
public:
    static CStreamTextureManager* Get();
    void SetFreeTexture(int index);
};

struct SPoolSlot {
    int unknown0;
    int index; // +4
};

struct PhonePerf {
    unsigned char unknown0[4];
    bool useMipMaps; // +4
};

namespace std {
// STLport vector subset. The static initializer takes the destructor's address.
template <class T, class Allocator> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            Allocator::deallocate(start, endOfStorage - start);
    }
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

class CStreamTexture;

extern bool gTextureStreamBusy;
extern bool gLoadMipMaps;
extern bool gCopyDayMaterial;
extern PhonePerf gPhonePerf;
extern int s_ActiveCount;
extern unsigned char* s_fileBuffer;
extern unsigned int s_fileBufferSize;
extern unsigned char* g_buffer;
extern bool gUsePvrtc;
extern bool gUseAtc;
extern bool gUseVRAMPooling;
extern std::vector<CStreamTexture*, std::allocator<CStreamTexture*> > gStreamedTextures;

class CStreamTexture {
public:
    ~CStreamTexture();

    bool isStreaming();
    bool isStreamed();
    bool isFree();
    void setFreeState(bool free);
    glitch::video::ITexture* getPoolTexture();
    boost::intrusive_ptr<glitch::video::CMaterial> getPoolMaterial();
    int getPoolMaterialID();
    void setPoolMaterial(glitch::video::CMaterial* value);
    void setPoolTexture(glitch::video::ITexture* texture);
    void setPoolMaterialID(int id);
    bool isNightActive();
    bool Start();
    void resetStream(bool release);
    void setNightActive(bool active);
    int loadPVRTexture(int& budget);
    bool stream(int& budget);
    void loadAll();

    glitch::io::IReadFile* file;                                 // +0
    std::string names[2];                                        // +4 (day), +0x1c (night)
    unsigned char unknown34[0x38 - 0x34];
    unsigned int streamSize;                                     // +0x38
    int state;                                                   // +0x3c; 0 streaming, 1 streamed, -1 reset
    bool m_free;                                                 // +0x40
    glitch::video::ITexture* poolTexture;                        // +0x44
    glitch::video::ITexture* texture;                            // +0x48
    glitch::video::ITexture* previousTexture;                    // +0x4c
    boost::intrusive_ptr<glitch::video::CMaterial> material;      // +0x50
    boost::intrusive_ptr<glitch::video::CMaterial> nightMaterial; // +0x54
    int poolMaterialID;                                          // +0x58
    unsigned char unknown5c[4];
    bool nightActive;                                            // +0x60
    bool inUse;                                                  // +0x61
    unsigned char unknown62[2];
    glitch::video::E_PIXEL_FORMAT format;                        // +0x64
    unsigned char unknown68[0x70 - 0x68];
    SPoolSlot* poolSlot;                                         // +0x70
    int readPosition;                                            // +0x74
};

bool UseMipMaps()
{
    if (gLoadMipMaps)
        return gPhonePerf.useMipMaps;
    return false;
}

void ReadAsyncCallback(int, int, glitch::io::IReadFile*, void*)
{
    gTextureStreamBusy = false;
}

bool CStreamTexture::isStreaming()
{
    return state == 0;
}

bool CStreamTexture::isStreamed()
{
    return state == 1;
}

bool CStreamTexture::isFree()
{
    return m_free;
}

void CStreamTexture::setFreeState(bool free)
{
    m_free = free;
    s_ActiveCount += free ? -1 : 1;
}

glitch::video::ITexture* CStreamTexture::getPoolTexture()
{
    return poolTexture;
}

boost::intrusive_ptr<glitch::video::CMaterial> CStreamTexture::getPoolMaterial()
{
    return material;
}

int CStreamTexture::getPoolMaterialID()
{
    return poolMaterialID;
}

void CStreamTexture::setPoolTexture(glitch::video::ITexture* value)
{
    poolTexture = value;
}

void CStreamTexture::setPoolMaterialID(int id)
{
    poolMaterialID = id;
}

bool CStreamTexture::isNightActive()
{
    return nightActive;
}

// Opens the texture file (the night name when the night variant is active),
// grows the shared file buffer when needed and computes how many bytes the
// stream will produce. Compressed formats produce a header (52 bytes for
// PVRTC, 12 for ATC) plus the 11 mip levels of a 1024x1024 texture;
// otherwise the file is read as is. Then it starts an asynchronous read of
// the whole file into the shared buffer.
bool CStreamTexture::Start()
{
    const char* path = (nightActive ? names[1] : names[0]).c_str();
    file = new (STREAM_TEXTURE_SOURCE, 114, 1) glitch::io::CGlfReadFile(path);
    if (!file->isOpen())
        return false;

    const unsigned int size = file->getSize();
    if (!s_fileBuffer || size > s_fileBufferSize) {
        delete[] s_fileBuffer;
        s_fileBuffer = 0;
        s_fileBuffer = static_cast<unsigned char*>(CustomAlloc(size, STREAM_TEXTURE_SOURCE, 127, 2));
        s_fileBufferSize = size;
    }

    if (gUsePvrtc) {
        streamSize = 52;
        for (int level = 0; level < 11; ++level) {
            const unsigned int levelSize = glitch::video::pixel_format::computeMipmapSizeInBytes(
                format, 1024, 1024, level, false);
            streamSize += levelSize;
        }
    } else if (gUseAtc) {
        streamSize = 12;
        for (int level = 0; level < 11; ++level) {
            const unsigned int levelSize = glitch::video::pixel_format::computeMipmapSizeInBytes(
                format, 1024, 1024, level, false);
            streamSize += levelSize;
        }
    } else {
        streamSize = size;
    }

    gTextureStreamBusy = true;
    file->readAsync(s_fileBuffer, size, ReadAsyncCallback, file);
    readPosition = 0;
    return true;
}

// A debug report whose output was compiled out. For every streamed texture
// with a loaded texture, it looks up the texture parameter IDs of the day and
// night materials and reads the bound textures. Retail reads both from the
// day material with the day parameter ID; the night ID is computed but
// unused.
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

// When releasing, binds the pool texture to the texture parameter of both
// materials, then returns the streamed texture: to the stream texture manager
// pool when gUseVRAMPooling is set, otherwise removes it from the video
// driver's texture manager. Every reset then records whether the texture is
// still in use, moves the current texture to the previous slot and clears the
// stream state. __builtin_expect on gUseVRAMPooling reproduces the retail
// block layout (pool path inline).
void CStreamTexture::resetStream(bool release)
{
    if (release) {
        boost::intrusive_ptr<glitch::video::ITexture> pool = poolTexture;
        material->setParameter(
            material->getMaterialRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0), 0, pool);
        nightMaterial->setParameter(
            nightMaterial->getMaterialRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0), 0, pool);
        if (__builtin_expect(gUseVRAMPooling, 1))
            CStreamTextureManager::Get()->SetFreeTexture(poolSlot->index);
        else
            Application::GetInstance()->GetDevice()->driver->textureManager->removeTexture(texture);
    }
    inUse = !release;
    previousTexture = texture;
    texture = 0;
    state = -1;
}

void CStreamTexture::setNightActive(bool active)
{
    if (nightActive != active) {
        nightActive = active;
        resetStream(false);
    }
}

// D1 and D2 share one body (no vtable). It frees the shared load buffers,
// then the members are destroyed: the two materials and the two texture
// names.
CStreamTexture::~CStreamTexture()
{
    delete[] g_buffer;
    g_buffer = 0;
    delete[] s_fileBuffer;
    s_fileBuffer = 0;
}

bool CStreamTexture::stream(int& budget)
{
    state = 0;
    if (loadPVRTexture(budget) == 1) {
        state = 1;
        return true;
    }
    return false;
}

// Named arrays rather than literals: retail's order of these strings in the merged string section
// differs from the order in which GCC writes them for this source, and the last one is shared with
// an earlier unit.
static const char kAlphaTestRendererName[] = "UNLIT_TEXTURED_ALPHATEST_BACKFACE_CULLING";
static const char kUnlitRendererName[] = "UNLIT_TEXTURED_BACKFACE_CULLING";
static const char kAlphaTextureMark[] = "alpha_atlas";

// Keeps the day material and builds the night one: a copy of the day material when
// gCopyDayMaterial is set, otherwise an unlit material chosen by the texture's name (alpha
// atlases use the alpha-tested one).
void CStreamTexture::setPoolMaterial(glitch::video::CMaterial* value)
{
    using namespace glitch::video;
    material = value;
    if (gCopyDayMaterial) {
        Application::GetInstance();
        nightMaterial = CMaterial::allocate(material->getRendererPtr(), 0, 0);
        return;
    }

    boost::intrusive_ptr<ITexture> dayTexture;
    value->getParameter(value->getMaterialRenderer()->getParameterID(ESPT_TEXTURE, 0), 0, dayTexture);
    if (dayTexture) {
        const CTextureManager* textureManager = GetVideoDriver()->textureManager;
        const unsigned short textureId = dayTexture->getId();
        std::string name(textureManager->getTexture(textureId) && !textureManager->getTextureName(textureId).empty()
                             ? textureManager->getTextureName(textureId).c_str()
                             : 0);
        if (strstr(name.c_str(), kAlphaTextureMark)) {
            const int id = GS3DStuff::CreateMaterialRenderer(kAlphaTestRendererName,
                                                                  CUSTOM_MATERIAL_UNLIT_ALPHATEST);
            nightMaterial = CMaterial::allocate(
                Application::GetInstance()->GetDevice()->driver->materialRendererManager->getMaterialRenderer(id),
                0, 0);
            nightMaterial->setParameter(nightMaterial->getMaterialRenderer()->getParameterID(ESPT_COLOR_6, 0), 0,
                                        SColor(255, 255, 255, 255));
            nightMaterial->setParameter(nightMaterial->getMaterialRenderer()->getParameterID(ESPT_FLOAT_10, 0), 0,
                                        0.5f);
        } else {
            const int id =
                GS3DStuff::CreateMaterialRenderer(kUnlitRendererName, CUSTOM_MATERIAL_UNLIT);
            nightMaterial = CMaterial::allocate(
                Application::GetInstance()->GetDevice()->driver->materialRendererManager->getMaterialRenderer(id),
                0, 0);
            nightMaterial->setParameter(nightMaterial->getMaterialRenderer()->getParameterID(ESPT_COLOR_6, 0), 0,
                                        SColor(255, 255, 255, 255));
            nightMaterial->setParameter(nightMaterial->getMaterialRenderer()->getParameterID(ESPT_COLOR_5, 0), 0,
                                        SColor(255, 255, 255, 255));
        }
        const unsigned char technique = nightMaterial->getTechnique();
        nightMaterial->getMaterialRenderer()->getTechnique(technique).passes->setFlag(0x200000);
    }
}

void CStreamTexture::loadAll()
{
    int budget = 0x100000;
    while (!loadPVRTexture(budget)) {
    }
}

std::vector<CStreamTexture*, std::allocator<CStreamTexture*> > gStreamedTextures;
