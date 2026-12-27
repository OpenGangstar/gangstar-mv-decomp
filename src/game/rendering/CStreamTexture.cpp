// CStreamTexture.cpp: Miami translation unit (retail file symbol index 5819).
// Reconstructed from the Miami retail assembly; the glitch declarations
// follow GS3DStuffCreateMaterial.cpp. The class views are partial: only the
// fields that the matched functions use. Member names are inferred from use.
// The statements of loadPVRTexture and its helpers that are marked as inferred leave no code; see
// docs/matches/CStreamTexture-loadPVRTexture-research.md.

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
extern "C" {
char* strstr(const char* text, const char* pattern);
int sscanf(const char* text, const char* format, ...);
int sprintf(char* text, const char* format, ...);
unsigned int strlen(const char* text);
void* memmove(void* target, const void* source, unsigned int size);
}

#define STRING_SECTION(mangled) __attribute__((section(".rodata." #mangled), aligned(4)))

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
    T* allocate(unsigned int count, unsigned int& allocated);
    static void deallocate(T* pointer, unsigned int count)
    {
        if (pointer)
            __node_alloc::deallocate(pointer, count * sizeof(T));
    }
};
template <class C, class Traits, class Allocator> class basic_string;
typedef basic_string<char, char_traits<char>, allocator<char> > string;
}

// STLport string storage: a 16-byte static buffer in a union with the heap pointer.
namespace stlp_priv {
template <class C, class A> class _String_base {
public:
    _String_base() : finish(buffers.staticBuffer), endOfStorage(buffers.staticBuffer + 16)
    {
        _M_allocate_block(16);
    }
    ~_String_base()
    {
        if (endOfStorage != buffers.staticBuffer + 16 && buffers.start)
            A::deallocate(buffers.start, endOfStorage - buffers.start);
    }
    const C* c_str() const
    {
        return endOfStorage == buffers.staticBuffer + 16 ? buffers.staticBuffer : buffers.start;
    }
    void _M_allocate_block(unsigned int count);

protected:
    union {
        C* start;
        C staticBuffer[16];
    } buffers;
    C* finish;
    C* endOfStorage;
};
}

namespace std {
template <class C, class T, class A> class basic_string : public stlp_priv::_String_base<C, A> {
public:
    basic_string() { *this->finish = 0; }
    basic_string(const C* source, const A& alloc = A());
    basic_string& operator=(const C* text) { return _M_assign(text, text + strlen(text)); }
    basic_string& _M_assign(const C* first, const C* last);
    bool empty() const { return begin() == this->finish; }
    const C* begin() const { return this->c_str(); }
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
class CMaterialVertexAttributeMap;
}
}

// Retail calls the out-of-line copies kept by other translation units.
namespace boost {
template <>
intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
template <>
intrusive_ptr<glitch::video::CMaterialRenderer>::~intrusive_ptr();
template <>
intrusive_ptr<glitch::video::CMaterialVertexAttributeMap>::~intrusive_ptr();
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

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint>
class SAllocator {};
typedef std::basic_string<char, std::char_traits<char>, SAllocator<char, memory::EMH_DEFAULT> > stringc;

template <class T>
class dimension2d {
public:
    dimension2d(const T& width, const T& height) : Width(width), Height(height) {}
    T Width;
    T Height;
};
}

namespace io {
class IReadFile;
typedef void (*ReadCallback)(int, int, IReadFile*, void*);

class IReadFile;
typedef void (*ReadCallback)(int, int, IReadFile*, void*);

class IReadFile : public IReferenceCounted {
public:
    // Slots 0 and 1 are the destructor's.
    virtual void slot2();
    virtual int read(void* buffer, unsigned int size); // slot 3
    virtual void readAsync(void* buffer, unsigned int size, ReadCallback callback,
                           void* userData);   // slot 4
    virtual void slot5();
    virtual bool seek(long offset, bool relative);     // slot 6
    virtual void slot7();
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
enum E_PIXEL_FORMAT {
    EPF_TGA = 13,
    EPF_ATC_RGB = 21,
    EPF_ATC_RGBA = 22,
    EPF_PVRTC_2BPP = 24, // 25 with alpha
    EPF_PVRTC_4BPP = 26, // 27 with alpha
    EPF_NONE = 39,
    EPF_UNKNOWN = 0x7fffffff
};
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

// Inferred: the label of the inlined constructor starts a block of its own, which retail's registers
// in setDataDirty need. It leaves no code.
struct DirtyBitScope {
    DirtyBitScope() {}
};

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
                const unsigned int levels = mipLevelCount;
                const unsigned int faces = getFaceCount();
                // Inferred: the count is 6 or 1, so GCC removes this test, but the block keeps the lower estimate.
                if (faces) {
                    const DirtyBitScope scope;
                    const unsigned int bits = levels * faces;
                    unsigned int* first = getDirtyBits();
                    unsigned int* last = first + ((bits + 31) >> 5);
                    for (; first != last; ++first)
                        *first = 0xffffffffu;
                }
            }
        }
    }

    unsigned short getId() const { return id; }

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

class CMaterialVertexAttributeMap;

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
    boost::intrusive_ptr<ITexture> addTexture(const char* name, const boost::intrusive_ptr<CImage>& image,
                                              bool flag);
    void setTextureFileName(unsigned short id, const char* name);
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

namespace glitch {
namespace collada {
class CResFile;

struct SImage {
    unsigned char unknown0[8];
    const char* path; // +8
};
}
}

namespace glf {
void VJoinPath(char* path, unsigned int size, unsigned int count, ...);

template <unsigned int Size>
inline void JoinPath(char (&path)[Size], const char* first, const char* second)
{
    VJoinPath(path, Size, 2, first, second);
}
}

glitch::video::IVideoDriverView* GetVideoDriver();

enum E_CUSTOM_MATERIAL_TYPE {
    CUSTOM_MATERIAL_UNLIT_ALPHATEST = 20,
    CUSTOM_MATERIAL_UNLIT = 25,
    CUSTOM_MATERIAL_FORCE_WORD = 0x7fffffff
};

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


struct PhonePerf {
    unsigned char unknown0[4];
    bool useMipMaps; // +4
};

namespace std {
struct __true_type {};

template <class T>
inline const T& max(const T& a, const T& b)
{
    return a < b ? b : a;
}

template <class T>
inline T* copyTrivial(T* first, T* last, T* target)
{
    const int bytes = reinterpret_cast<char*>(last) - reinterpret_cast<char*>(first);
    return bytes == 0 ? target
                      : reinterpret_cast<T*>(static_cast<char*>(memmove(target, first, bytes)) + bytes);
}

// STLport vector subset. The static initializer takes the destructor's address. The allocator
// shares its address with the end-of-storage pointer.
template <class T, class Allocator> class vector {
public:
    vector() : start(0), finish(0) { endOfStorage.pointer = 0; }
    ~vector()
    {
        if (start)
            Allocator::deallocate(start, endOfStorage.pointer - start);
    }
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
    void _M_insert_overflow(T* position, const T& value, const __true_type& trivial,
                            unsigned int fillLength, bool atEnd);
    void _M_set(T* newStart, T* newFinish, T* newEnd)
    {
        start = newStart;
        finish = newFinish;
        endOfStorage.pointer = newEnd;
    }

    T* start;
    T* finish;
    struct Storage : public Allocator {
        T* pointer;
    } endOfStorage;
};

template <class T, class A>
void vector<T, A>::_M_insert_overflow(T* position, const T& value, const __true_type&,
                                      unsigned int fillLength, bool atEnd)
{
    const unsigned int oldSize = size();
    unsigned int length = oldSize + max(oldSize, fillLength);
    T* newStart = endOfStorage.allocate(length, length);
    T* newFinish = copyTrivial(start, position, newStart);
    for (unsigned int n = fillLength; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = copyTrivial(position, finish, newFinish);
    A::deallocate(start, endOfStorage.pointer - start);
    _M_set(newStart, newFinish, newStart + length);
}

}

class CStreamTexture;

struct PvrHeader {
    unsigned int headerSize;
    unsigned int height;
    unsigned int width;
    unsigned int mipMapCount;
    unsigned int flags; // the low byte is the pixel type, bit 15 the alpha flag
    unsigned int unknown14[8];
};

struct AtcField {
    unsigned short value;
} __attribute__((packed));

struct TgaHeader {
    unsigned char idLength;
    unsigned char colorMapType;
    unsigned char imageType;
    unsigned char colorMapOrigin[2];
    unsigned char colorMapLength[2];
    unsigned char colorMapDepth;
    unsigned short originX;
    unsigned short originY;
    unsigned short width;
    unsigned short height;
    unsigned char bitsPerPixel;
    unsigned char descriptor;
};

// The same header read in place from the file buffer, where it need not be aligned.
struct PackedTgaHeader {
    unsigned char unknown0[12];
    unsigned short width;
    unsigned short height;
    unsigned char bitsPerPixel;
    unsigned char descriptor;
} __attribute__((packed));

extern bool gTextureStreamBusy;
extern bool gCopyDayMaterial;
extern PhonePerf gPhonePerf;

// Name the section that -fdata-sections would use: the rest of this file's data shares one block.
#define DATA_SECTION(symbol) __attribute__((section(".data." #symbol)))

int s_ActiveCount DATA_SECTION(s_ActiveCount) = 20;
bool gLoadMipMaps DATA_SECTION(gLoadMipMaps) = true;
int gStreamedTextureCommitDelay DATA_SECTION(gStreamedTextureCommitDelay) = 4;
bool gUseAtc DATA_SECTION(gUseAtc) = true;

extern unsigned char* s_fileBuffer;
extern unsigned int s_fileBufferSize;
extern unsigned int s_bufferSize;
extern unsigned char* g_buffer;
extern bool gUsePvrtc;
extern bool gUseVRAMPooling;
extern std::vector<CStreamTexture*, std::allocator<CStreamTexture*> > gStreamedTextures;
extern float g_texLODBias;
extern int g_temp;

class CStreamTexture {
public:
    CStreamTexture(glitch::collada::CResFile* resource, const glitch::core::stringc& directory,
                   glitch::io::IReadFile* reader, glitch::video::CTextureManager* textureManager,
                   glitch::collada::SImage* image, const char* name);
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

    glitch::io::CGlfReadFile* file;                              // +0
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
    int atlasIndex;                                              // +0x5c
    bool nightActive;                                            // +0x60
    bool inUse;                                                  // +0x61
    unsigned char unknown62[2];
    glitch::video::E_PIXEL_FORMAT format;                        // +0x64
    int width;                                                   // +0x68
    int height;                                                  // +0x6c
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

// Inferred from the branch estimates that retail's block order and registers need: the template, the
// call through a function pointer and the empty started(). GCC inlines both functions after it has
// estimated the branches, so the calls leave no code.
template <typename T>
struct StreamTextureOptions {
    static void started() {}
    static void convertBuffer()
    {
        if (gUsePvrtc)
            return;
        glitch::video::pixel_format::convert(glitch::video::EPF_TGA, s_fileBuffer + 18, 0,
                                             glitch::video::EPF_TGA, s_fileBuffer + 18, 0, 1024, 1024, true);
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
            const PackedTgaHeader* header = reinterpret_cast<const PackedTgaHeader*>(s_fileBuffer);
            const int dataSize = header->height * header->width * header->bitsPerPixel / 8;
            // Always true here; the pooled path below has the same test. Retail passes the constant true as the
            // last argument. That it was written as !gUsePvrtc is inferred: GCC finds the constant late, and the
            // name that this frees gives retail's operand order in the loop of setDataDirty.
            if (!gUsePvrtc)
                glitch::video::pixel_format::convert(glitch::video::EPF_TGA, s_fileBuffer + 18, 0,
                                                     glitch::video::EPF_TGA, s_fileBuffer + 18, 0, 1024, 1024, !gUsePvrtc);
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
        const std::string& name = nightActive ? names[1] : names[0];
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

// Named arrays rather than literals, each in its own section as -fdata-sections would name it: retail's order of these strings in the merged string section
// differs from the order in which GCC writes them for this source, and the last one is shared with
// an earlier unit.
static const char kAlphaTestRendererName[] STRING_SECTION(_ZL22kAlphaTestRendererName) = "UNLIT_TEXTURED_ALPHATEST_BACKFACE_CULLING";
static const char kUnlitRendererName[] STRING_SECTION(_ZL18kUnlitRendererName) = "UNLIT_TEXTURED_BACKFACE_CULLING";
static const char kAlphaTextureMark[] STRING_SECTION(_ZL17kAlphaTextureMark) = "alpha_atlas";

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

// Appends one element to the full gStreamedTextures vector. Retail reaches
// _M_insert_overflow as a local IPA clone with these two parameters
// (0x2e0458); the wrapper keeps the call out of line.
static void __attribute__((noinline)) growStreamedTextures(CStreamTexture** position,
                                                           CStreamTexture* const& value)
{
    gStreamedTextures._M_insert_overflow(position, value, std::__true_type(), 1, true);
}

// vector::push_back for gStreamedTextures.
inline void addStreamedTexture(CStreamTexture* const& value)
{
    if (gStreamedTextures.finish != gStreamedTextures.endOfStorage.pointer) {
        *gStreamedTextures.finish = value;
        ++gStreamedTextures.finish;
    } else {
        growStreamedTextures(gStreamedTextures.finish, value);
    }
}

static const char atlasPrefix[] STRING_SECTION(_ZL11atlasPrefix) = "atlas";
static const char alphaPrefix[] STRING_SECTION(_ZL11alphaPrefix) = "alpha_";
static const char atlasFormat[] STRING_SECTION(_ZL11atlasFormat) = "atlas%d%s.tga";
static const char dayPathFormat[] STRING_SECTION(_ZL13dayPathFormat) = "%s/%s";
static const char alphaNightPathFormat[] STRING_SECTION(_ZL20alphaNightPathFormat) = "%s/alpha_night%d%s";
static const char nightPathFormat[] STRING_SECTION(_ZL15nightPathFormat) = "%s/night%d%s";
static const char rawDirectory[] STRING_SECTION(_ZL12rawDirectory) = "..\\..\\raw";

// Registers the texture for streaming, builds the day and night file names
// from the atlas name, then loads a small version of the texture: level 2 and
// below (256x256) of a PVRTC or ATC file, or an empty image with the size of
// the TGA file. That texture stays in use until the full one is streamed.
CStreamTexture::CStreamTexture(glitch::collada::CResFile*, const glitch::core::stringc& directory,
                               glitch::io::IReadFile*, glitch::video::CTextureManager* textureManager,
                               glitch::collada::SImage* image, const char* name)
    : file(0), state(-1), poolTexture(0), texture(0), previousTexture(0), poolMaterialID(-1),
      nightActive(false), inUse(false), poolSlot(0), readPosition(0)
{
    addStreamedTexture(this);

    const char* atlas = strstr(name, atlasPrefix);
    const char* alpha = strstr(name, alphaPrefix);
    char suffix[16] = { 0 };
    sscanf(atlas, atlasFormat, &atlasIndex, suffix);

    char path[1024] = { 0 };
    sprintf(path, dayPathFormat, directory.c_str(), name);
    names[0] = path;
    if (alpha)
        sprintf(path, alphaNightPathFormat, directory.c_str(), atlasIndex, suffix);
    else
        sprintf(path, nightPathFormat, directory.c_str(), atlasIndex, suffix);
    names[1] = path;

    file = new (STREAM_TEXTURE_SOURCE, 500, 1) glitch::io::CGlfReadFile(names[0].c_str());
    if (!file->isOpen()) {
        file->drop();
        file = new (STREAM_TEXTURE_SOURCE, 506, 1) glitch::io::CGlfReadFile(image->path);
        if (!file->isOpen()) {
            file->drop();
            char rawPath[1024];
            glf::JoinPath(rawPath, rawDirectory, image->path);
            file = new (STREAM_TEXTURE_SOURCE, 512, 1) glitch::io::CGlfReadFile(rawPath);
        }
    }

    glitch::video::CImage* small;
    if (gUsePvrtc) {
        PvrHeader header;
        file->read(&header, sizeof(header));
        width = header.width;
        height = header.height;
        glitch::video::E_PIXEL_FORMAT pixelFormat;
        switch (header.flags & 0xff) {
        case 24:
            pixelFormat = static_cast<glitch::video::E_PIXEL_FORMAT>(
                glitch::video::EPF_PVRTC_2BPP + ((header.flags >> 15) & 1));
            break;
        case 25:
            pixelFormat = static_cast<glitch::video::E_PIXEL_FORMAT>(
                glitch::video::EPF_PVRTC_4BPP + ((header.flags >> 15) & 1));
            break;
        default:
            pixelFormat = glitch::video::EPF_NONE;
            break;
        }
        format = pixelFormat;

        unsigned int skipped = 0;
        unsigned int size = 0;
        for (int level = 0; level < 11; ++level) {
            const unsigned int levelSize = glitch::video::pixel_format::computeMipmapSizeInBytes(
                format, 1024, 1024, level, false);
            if (level > 1) {
                size += levelSize;
                if (!UseMipMaps())
                    break;
            } else {
                skipped += levelSize;
            }
        }
        if (!g_buffer || size > s_bufferSize) {
            delete[] g_buffer;
            g_buffer = 0;
            g_buffer = static_cast<unsigned char*>(CustomAlloc(size, STREAM_TEXTURE_SOURCE, 586, 2));
            s_bufferSize = size;
        }
        file->seek(skipped, true);
        file->read(g_buffer, size);
        const unsigned int mipLevels = UseMipMaps() ? 8 : 0;
        const glitch::core::dimension2d<int>& dimension = glitch::core::dimension2d<int>(256, 256);
        small = new (STREAM_TEXTURE_SOURCE, 595, 1) glitch::video::CImage(
            format, dimension, g_buffer, size, mipLevels, true, false);
    } else if (gUseAtc) {
        unsigned char field[4];
        file->read(field, 2);
        file->read(field, 2);
        file->read(field, 2);
        const unsigned short type = reinterpret_cast<const AtcField*>(field)->value;
        file->read(field, 2);
        file->read(field, 4);
        glitch::video::E_PIXEL_FORMAT pixelFormat;
        switch (type) {
        case 0x8c92: // GL_ATC_RGB_AMD
            pixelFormat = glitch::video::EPF_ATC_RGB;
            break;
        case 0x8c93: // GL_ATC_RGBA_EXPLICIT_ALPHA_AMD
            pixelFormat = glitch::video::EPF_ATC_RGBA;
            break;
        default:
            pixelFormat = glitch::video::EPF_NONE;
            break;
        }
        format = pixelFormat;

        unsigned int skipped = 0;
        unsigned int size = 0;
        for (int level = 0; level < 11; ++level) {
            const unsigned int levelSize = glitch::video::pixel_format::computeMipmapSizeInBytes(
                format, 1024, 1024, level, false);
            if (level > 1) {
                size += levelSize;
                if (!UseMipMaps())
                    break;
            } else {
                skipped += levelSize;
            }
        }
        if (!g_buffer || size > s_bufferSize) {
            delete[] g_buffer;
            g_buffer = 0;
            g_buffer = static_cast<unsigned char*>(CustomAlloc(size, STREAM_TEXTURE_SOURCE, 686, 2));
            s_bufferSize = size;
        }
        file->seek(skipped, true);
        file->read(g_buffer, size);
        const unsigned int mipLevels = UseMipMaps() ? 8 : 0;
        const glitch::core::dimension2d<int>& dimension = glitch::core::dimension2d<int>(256, 256);
        small = new (STREAM_TEXTURE_SOURCE, 695, 1) glitch::video::CImage(
            format, dimension, g_buffer, size, mipLevels, true, false);
    } else {
        TgaHeader header;
        if (file->isOpen())
            file->read(&header, sizeof(header));
        else
            header.width = 1024;
        width = header.width;
        height = header.height;
        format = glitch::video::EPF_TGA;
        const glitch::core::dimension2d<int>& dimension =
            glitch::core::dimension2d<int>(header.width, header.height);
        small = new (STREAM_TEXTURE_SOURCE, 725, 1) glitch::video::CImage(format, dimension, 0, 0, 0, true, false);
    }

    poolTexture = textureManager->addTexture(name, small, true).get();
    poolTexture->setLODBias(g_texLODBias);
    textureManager->setTextureFileName(poolTexture->id, name);
    file->drop();
    file = 0;
}

// The file's own variables, in the order of retail's .bss section.
unsigned int s_bufferSize;
unsigned char* g_buffer;
int g_temp;
unsigned int s_fileBufferSize;
unsigned char* s_fileBuffer;
bool gUsePvrtc;
bool gUseVRAMPooling;
bool gCopyDayMaterial;
bool gTextureStreamBusy;
std::vector<CStreamTexture*, std::allocator<CStreamTexture*> > gStreamedTextures;
