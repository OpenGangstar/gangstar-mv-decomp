// Nonmatching: full CStreamTexture.cpp with a near match of CStreamTexture::loadPVRTexture; see
// CStreamTextureLoadPVRTexture.md.
// CStreamTexture.cpp: Miami translation unit (retail file symbol index 5819).
// Reconstructed from the Miami retail assembly; the glitch declarations
// follow GS3DStuffCreateMaterial.cpp. The class views are partial: only the
// fields that the matched functions use. Member names are inferred from use.
// The constructors, loadPVRTexture, setPoolMaterial and the static
// initializer are not matched yet; the globals are declared extern so this
// unit emits no static initializer.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
void operator delete(void* pointer);

// The retail allocations record the original source path.
#define STREAM_TEXTURE_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CStreamTexture.cpp"

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace std {
class __node_alloc {
public:
    static void _M_deallocate(void* p, unsigned int n);
};
}

template <typename T>
struct StlAllocator {
    static void deallocate(T* pointer, unsigned int count)
    {
        const unsigned int bytes = count * sizeof(T);
        if (bytes > 128)
            ::operator delete(pointer);
        else
            std::__node_alloc::_M_deallocate(pointer, bytes);
    }
};

// STLport short-string layout: a 16-byte static buffer in a union with the
// heap pointer.
struct ShortString {
    ~ShortString()
    {
        if (endOfStorage != staticBuffer + 16 && start)
            StlAllocator<char>::deallocate(start, endOfStorage - start);
    }
    const char* c_str() const { return endOfStorage == staticBuffer + 16 ? staticBuffer : start; }
    union {
        char* start;
        char staticBuffer[16];
    };
    char* finish;
    char* endOfStorage;
};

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
    T* operator->() const { return px; }
    T* get() const { return px; }

private:
    T* px;
};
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

class IReadFile : public IReferenceCounted {
public:
    // Slots 0 and 1 are the destructor's.
    virtual void slot2(); virtual void slot3();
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
    unsigned char storage[44 - 8];
};
}

namespace core {
template <class T>
class dimension2d {
public:
    dimension2d(const T& width, const T& height) : Width(width), Height(height) {}
    T Width;
    T Height;
};
}

namespace video {
enum E_PIXEL_FORMAT { EPF_13 = 13, EPF_UNKNOWN = 0x7fffffff };
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2, ESPT_COLOR_6 = 6, ESPT_FLOAT_10 = 10 };

class SColor {
public:
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : r(red), g(green), b(blue), a(alpha) {}
    unsigned char r, g, b, a;
};

namespace pixel_format {
unsigned int computeMipmapSizeInBytes(E_PIXEL_FORMAT format, unsigned int width,
                                      unsigned int height, unsigned char level, bool cube);
void convert(E_PIXEL_FORMAT sourceFormat, const void* source, unsigned int sourcePitch,
             E_PIXEL_FORMAT targetFormat, void* target, unsigned int targetPitch,
             unsigned int width, unsigned int height, bool flip);
}

class CImage : public IReferenceCounted {
public:
    CImage(E_PIXEL_FORMAT format, const core::dimension2d<int>& size, void* data,
           unsigned int dataSize, unsigned int mipLevels, bool ownMemory, bool deleteMemory);
    unsigned char unknown8[44 - 8];
};

inline void intrusive_ptr_add_ref(CImage* image)
{
    image->grab();
}

inline void intrusive_ptr_release(CImage* image)
{
    image->drop();
}

class ITexture : public IReferenceCounted {
public:
    void setData(void* data, bool ownMemory, bool deleteMemory);
    void bind(bool force);

    void setLODBias(float bias)
    {
        if (bias != lodBias) {
            lodBias = bias;
            dirtyFlags |= 0x100;
        }
    }

    // Marks level 0 of every face, or every level when the driver does not build the mip levels.
    // Retail keeps an out-of-line copy at 0x453ef0, which shows the parameter and both tests.
    void setDataDirty(bool force) const
    {
        if (stateFlags & 2) {
            if (data || force) {
                dirtyFlags |= 1;
                const int faces = getFaceCount();
                unsigned int bit = 0;
                int face = 0;
                do {
                    unsigned int* bits = getDirtyBits();
                    bits[bit >> 5] |= 1u << (bit & 31);
                    bit += mipLevelCount;
                } while (faces > ++face);
            }
        } else {
            if (data || force) {
                dirtyFlags |= 1;
                const unsigned int bits = mipLevelCount * getFaceCount();
                unsigned int* first = getDirtyBits();
                unsigned int* last = first + ((bits + 31) >> 5);
                for (; first != last; ++first)
                    *first = 0xffffffffu;
            }
        }
    }

    unsigned char unknown8[0x30 - 0x8];
    void* data;                  // +0x30
    unsigned int* offsets;       // +0x34, mip offsets followed by the dirty bits
    unsigned char unknown38[0x3c - 0x38];
    unsigned int desc;           // +0x3c, bits 0-1 = texture type
    unsigned short id;           // +0x40
    unsigned char mipLevelCount; // +0x42
    unsigned char stateFlags;    // +0x43
    mutable unsigned short dirtyFlags; // +0x44
    unsigned char unknown46[0x4c - 0x46];
    float lodBias;               // +0x4c

private:
    unsigned int* getDirtyBits() const { return offsets + (mipLevelCount + 1); }
    unsigned int getFaceCount() const { return (desc & 3) == 2 ? 6 : 1; }

};

inline void intrusive_ptr_add_ref(ITexture* texture)
{
    texture->grab();
}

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
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T& value);
};
}

class CMaterial
    : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
    friend void intrusive_ptr_add_ref(CMaterial* material);

public:
    CMaterialRenderer* getMaterialRenderer() const { return renderer; }

private:
    int referenceCount;          // +0
    CMaterialRenderer* renderer; // +4
};

inline void intrusive_ptr_add_ref(CMaterial* material)
{
    ++material->referenceCount;
}

class CMaterialVertexAttributeMap;

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> addTexture(const char* name, const boost::intrusive_ptr<CImage>& image,
                                              bool flag);
    void removeTexture(ITexture* texture);
};

struct IVideoDriverView {
    unsigned char unknown0[0xe0];
    CTextureManager* textureManager; // +0xe0
};
}
}

// Retail calls the out-of-line copy kept by another translation unit.
namespace boost {
template <>
intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
template <>
intrusive_ptr<glitch::video::CMaterialVertexAttributeMap>::~intrusive_ptr();
}

// The mesh that batches the streamed geometry (partial view of its virtual interface).
class CBatchMesh {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void setMaterial(
        unsigned int index, const boost::intrusive_ptr<glitch::video::CMaterial>& material,
        const boost::intrusive_ptr<glitch::video::CMaterialVertexAttributeMap>& attributeMap); // +0x20
};

class GS3DStuff {
public:
    static CBatchMesh* s_batchMesh;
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

struct SPoolSlot {
    glitch::video::ITexture* texture; // +0
    int index;                        // +4
};

class CStreamTextureManager {
public:
    static CStreamTextureManager* Get();
    SPoolSlot* GetFreeTexture();
    void SetFreeTexture(int index);
};

struct PvrHeader {
    unsigned int headerSize;
    unsigned int height;
    unsigned int width;
};

struct AtcHeader {
    unsigned short width;
    unsigned short height;
} __attribute__((packed));

struct TgaHeader {
    unsigned char unknown0[12];
    unsigned short width;
    unsigned short height;
    unsigned char bitsPerPixel;
    unsigned char descriptor;
} __attribute__((packed));

struct PhonePerf {
    unsigned char unknown0[4];
    bool useMipMaps; // +4
};

template <class T>
struct StreamTextureVector {
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
    T* start;
    T* finish;
    T* endOfStorage;
};

class CStreamTexture;

extern bool gTextureStreamBusy;
extern bool gLoadMipMaps;
extern PhonePerf gPhonePerf;
extern int s_ActiveCount;
extern unsigned char* s_fileBuffer;
extern unsigned int s_fileBufferSize;
extern unsigned char* g_buffer;
extern bool gUsePvrtc;
extern bool gUseAtc;
extern bool gUseVRAMPooling;
extern bool gCopyDayMaterial;
extern int gStreamedTextureCommitDelay;
extern float g_texLODBias;
extern StreamTextureVector<CStreamTexture*> gStreamedTextures;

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
    ShortString names[2];                                        // +4 (day), +0x1c (night)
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

// Inferred from the branch estimates that retail's block order and registers need. GCC inlines
// both functions after it has estimated the branches.
template <typename T>
struct StreamTextureOptions {
    static void started() {}
    static void convertBuffer()
    {
        if (gUsePvrtc)
            return;
        glitch::video::pixel_format::convert(glitch::video::EPF_13, s_fileBuffer + 18, 0,
                                             glitch::video::EPF_13, s_fileBuffer + 18, 0, 1024, 1024, true);
    }
};
extern template struct StreamTextureOptions<int>;

static inline void startImage(void (*start)())
{
    start();
}

// Turns the file that Start read into a texture, once the asynchronous read has finished and a few more
// calls have passed. Without pooling it builds an image and adds a texture to the texture manager; with
// pooling it writes the data into a free pool texture. Then it puts the texture in the day or the night
// material of the batch mesh.
int CStreamTexture::loadPVRTexture(int& budget)
{
    if (gTextureStreamBusy || readPosition++ < gStreamedTextureCommitDelay) {
        budget = 0;
        return 0;
    }
    file->drop();
    file = 0;

    if (!gUseVRAMPooling) {
        startImage(StreamTextureOptions<int>::started);
        glitch::video::CImage* image;
        if (gUsePvrtc) {
            const PvrHeader* header = reinterpret_cast<const PvrHeader*>(s_fileBuffer);
            const unsigned int mipLevels = UseMipMaps() ? 10 : 0;
            const glitch::core::dimension2d<int>& size = glitch::core::dimension2d<int>(header->width, header->height);
            image = new (STREAM_TEXTURE_SOURCE, 252, 1) glitch::video::CImage(
                format, size, s_fileBuffer + 52, streamSize - 52, mipLevels, true, false);
        } else if (gUseAtc) {
            const unsigned char* header = s_fileBuffer;
            const int width = (header[1] << 8) | header[0];
            const int height = (header[3] << 8) | header[2];
            const unsigned int mipLevels = UseMipMaps() ? 10 : 0;
            const glitch::core::dimension2d<int>& size = glitch::core::dimension2d<int>(width, height);
            image = new (STREAM_TEXTURE_SOURCE, 272, 1) glitch::video::CImage(
                format, size, s_fileBuffer + 12, streamSize - 12, mipLevels, true, false);
        } else {
            const TgaHeader* header = reinterpret_cast<const TgaHeader*>(s_fileBuffer);
            const int dataSize = header->height * header->width * header->bitsPerPixel / 8;
            // Always true here; the pooled path below has the same test.
            if (!gUsePvrtc)
                glitch::video::pixel_format::convert(glitch::video::EPF_13, s_fileBuffer + 18, 0,
                                                     glitch::video::EPF_13, s_fileBuffer + 18, 0, 1024, 1024, true);
            const glitch::core::dimension2d<int>& size = glitch::core::dimension2d<int>(header->width, header->height);
            image = new (STREAM_TEXTURE_SOURCE, 303, 1) glitch::video::CImage(
                format, size, s_fileBuffer + 18, dataSize, 0, true, false);
        }
        if (inUse && previousTexture) {
            boost::intrusive_ptr<glitch::video::ITexture> pool = poolTexture;
            nightMaterial->setParameter(
                nightMaterial->getMaterialRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0), 0, pool);
            material->setParameter(
                material->getMaterialRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0), 0, pool);
            Application::GetInstance()->GetDevice()->driver->textureManager->removeTexture(previousTexture);
        }
        const ShortString& name = nightActive ? names[1] : names[0];
        texture = Application::GetInstance()->GetDevice()->driver->textureManager->addTexture(
            name.c_str(), image, true).get();
        texture->setLODBias(g_texLODBias);
    } else {
        startImage(StreamTextureOptions<int>::convertBuffer);
        if (inUse && previousTexture) {
            boost::intrusive_ptr<glitch::video::ITexture> pool = poolTexture;
            nightMaterial->setParameter(
                nightMaterial->getMaterialRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0), 0, pool);
            material->setParameter(
                material->getMaterialRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0), 0, pool);
            CStreamTextureManager::Get()->SetFreeTexture(poolSlot->index);
        }
        SPoolSlot* slot = CStreamTextureManager::Get()->GetFreeTexture();
        slot->texture->setData(s_fileBuffer + (gUsePvrtc ? 52 : 18), false, gUsePvrtc);
        slot->texture->setDataDirty(false);
        slot->texture->bind(false);
        texture = slot->texture;
        poolSlot = slot;
        getPoolMaterialID();
    }

    boost::intrusive_ptr<glitch::video::ITexture> streamed = texture;
    if (nightActive) {
        GS3DStuff::s_batchMesh->setMaterial(poolMaterialID, nightMaterial,
            boost::intrusive_ptr<glitch::video::CMaterialVertexAttributeMap>());
        nightMaterial->setParameter(
            nightMaterial->getMaterialRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0), 0, streamed);
        if (!gCopyDayMaterial) {
            nightMaterial->setParameter(
                nightMaterial->getMaterialRenderer()->getParameterID(glitch::video::ESPT_COLOR_6, 0), 0,
                glitch::video::SColor(255, 255, 255, 255));
            nightMaterial->setParameter(
                nightMaterial->getMaterialRenderer()->getParameterID(glitch::video::ESPT_FLOAT_10, 0), 0, 0.5f);
        }
    } else {
        GS3DStuff::s_batchMesh->setMaterial(poolMaterialID, material,
            boost::intrusive_ptr<glitch::video::CMaterialVertexAttributeMap>());
        material->setParameter(
            material->getMaterialRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0), 0, streamed);
    }
    inUse = false;
    return 1;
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

void CStreamTexture::loadAll()
{
    int budget = 0x100000;
    while (!loadPVRTexture(budget)) {
    }
}
