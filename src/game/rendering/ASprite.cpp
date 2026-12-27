// ASprite.cpp: one source for the retail translation unit ASprite.cpp (STT_FILE #15833),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the bodies of the
// former per-function units ASpriteAFrameRecords.cpp ... ASpriteStubs.cpp (ASprite
// functions only), the ASprite::Renderer parts of SceneNodeStubs.cpp and
// BatchGridRegisterAndSpriteRenderer.cpp, plus unintegrated exact work from the Claude
// pool worker legacy-c (ASpriteConstructors.cpp, ASpriteCreateRenderer.cpp), on one
// class view. Functions appear in retail address order.
//
// Reconstructed from Miami retail assembly. Where an operation matches, names and
// shapes follow gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984
// (src/game/rendering/ASprite.cpp, src/game/rendering/ASpriteData.cpp and
// src/game/core/ASprite{,Data}.h); the WCH MIT notice is retained at
// src/game/world/WCH-LICENSE.txt.
//
// Class view: ASprite (52 bytes; vtable holds only the destructor) and
// ASprite::Renderer (28 bytes; vtable holds only the destructor). Both destructors are
// defined here, so _ZTV7ASprite and _ZTVN7ASprite8RendererE are emitted (uncredited
// extras). Offsets are those of the retail loads and stores; gaps are unobserved.
// Miami reads every 16-bit serialized record field with byte loads, so the record
// views are packed. Section offsets of the ASpriteData blob: +32 modules,
// +36 rectangles, +40 frames, +44 frame modules, +48 animations, +52 animation frames.

extern "C" void* memcpy(void* destination, const void* source, unsigned int size);
extern "C" void* memset(void* destination, int value, unsigned int size);
extern "C" int strcmp(const char* left, const char* right);
extern "C" char* strstr(const char* haystack, const char* needle);
extern "C" char* strncpy(char* destination, const char* source, unsigned int size);
extern "C" char* strcat(char* destination, const char* source);
extern "C" unsigned int strcspn(const char* string, const char* reject);

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

void operator delete(void*) throw();

namespace boost {
template<bool B, class T = void>
struct enable_if_c {
    typedef T type;
};
template<class T>
struct enable_if_c<false, T> {};
template<class Cond, class T = void>
struct enable_if : public enable_if_c<Cond::value, T> {};

template<class T> class intrusive_ptr;
} // namespace boost

// ---------------------------------------------------------------------------
// glitch and boost views

namespace glitch {

class IReferenceCounted {
public:
    void grab() const { ++ReferenceCounter; }
    bool drop() const;

private:
    void* vtable;
    mutable int ReferenceCounter;           // +4
};

inline void intrusive_ptr_add_ref(const IReferenceCounted* object) { object->grab(); }
inline void intrusive_ptr_release(const IReferenceCounted* object) { object->drop(); }

template<class T>
class ISharedMemoryBlockHeader {};

namespace scene {
class CMeshBuffer : public IReferenceCounted {
};
} // namespace scene

namespace core {
template<class T> struct position2d {
    position2d(T x, T y) : X(x), Y(y) {}
    T X, Y;
};
template<class T> struct dimension2d {
    dimension2d(T width, T height) : Width(width), Height(height) {}
    T Width, Height;
};
template<class T> struct rect {
    rect(T x, T y, T x2, T y2) : UpperLeftCorner(x, y), LowerRightCorner(x2, y2) {}
    rect(const position2d<T>& pos, const dimension2d<T>& size)
        : UpperLeftCorner(pos.X, pos.Y), LowerRightCorner(pos.X + size.Width, pos.Y + size.Height)
    {
    }
    T getWidth() const { return LowerRightCorner.X - UpperLeftCorner.X; }
    T getHeight() const { return LowerRightCorner.Y - UpperLeftCorner.Y; }
    position2d<T> UpperLeftCorner;
    position2d<T> LowerRightCorner;
};
template<class T> struct vector2d {
    vector2d& operator=(const vector2d& other) { X = other.X; Y = other.Y; return *this; }
    void set(T nx, T ny) { X = nx; Y = ny; }
    T X, Y;
};
template<class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    void set(T nx, T ny, T nz) { X = nx; Y = ny; Z = nz; }
    T X, Y, Z;
};
// Column-major 4x4 matrix; it is constructed as the identity.
template<class T> class CMatrix4 {
public:
    // The engine's own copies of the constructors (0x48375c, 0x4f86a4) clear the flag first.
    CMatrix4() : definitelyIdentityMatrix(false) { makeIdentity(); }
    void makeIdentity()
    {
        memset(M, 0, sizeof(M));
        M[15] = M[10] = M[5] = M[0] = T(1);
        definitelyIdentityMatrix = true;
    }
    T& operator[](unsigned int index)
    {
        definitelyIdentityMatrix = false;
        return M[index];
    }
    // The two products below have the shape of the engine's own out-of-line copies,
    // CMatrix4Base<float>::setbyproduct_nocheck (0x3e02d4) and multEq (0x3e0760).
    CMatrix4& setbyproduct_nocheck(const CMatrix4& first, const CMatrix4& second);
    CMatrix4& multEq(const CMatrix4& other)
    {
        if (other.definitelyIdentityMatrix)
            return *this;
        if (definitelyIdentityMatrix)
            return *this = other;
        CMatrix4 temp(*this);
        return setbyproduct_nocheck(temp, other);
    }
    CMatrix4& operator*=(const CMatrix4& other) { return multEq(other); }

private:
    T M[16];
    bool definitelyIdentityMatrix;          // +64
};

template<class T>
inline CMatrix4<T>& CMatrix4<T>::setbyproduct_nocheck(const CMatrix4<T>& first, const CMatrix4<T>& second)
{
    M[0] = first.M[0] * second.M[0] + first.M[4] * second.M[1] + first.M[8] * second.M[2] + first.M[12] * second.M[3];
    M[1] = first.M[1] * second.M[0] + first.M[5] * second.M[1] + first.M[9] * second.M[2] + first.M[13] * second.M[3];
    M[2] = first.M[2] * second.M[0] + first.M[6] * second.M[1] + first.M[10] * second.M[2] + first.M[14] * second.M[3];
    M[3] = first.M[3] * second.M[0] + first.M[7] * second.M[1] + first.M[11] * second.M[2] + first.M[15] * second.M[3];

    M[4] = first.M[0] * second.M[4] + first.M[4] * second.M[5] + first.M[8] * second.M[6] + first.M[12] * second.M[7];
    M[5] = first.M[1] * second.M[4] + first.M[5] * second.M[5] + first.M[9] * second.M[6] + first.M[13] * second.M[7];
    M[6] = first.M[2] * second.M[4] + first.M[6] * second.M[5] + first.M[10] * second.M[6] + first.M[14] * second.M[7];
    M[7] = first.M[3] * second.M[4] + first.M[7] * second.M[5] + first.M[11] * second.M[6] + first.M[15] * second.M[7];

    M[8] = first.M[0] * second.M[8] + first.M[4] * second.M[9] + first.M[8] * second.M[10] + first.M[12] * second.M[11];
    M[9] = first.M[1] * second.M[8] + first.M[5] * second.M[9] + first.M[9] * second.M[10] + first.M[13] * second.M[11];
    M[10] = first.M[2] * second.M[8] + first.M[6] * second.M[9] + first.M[10] * second.M[10] + first.M[14] * second.M[11];
    M[11] = first.M[3] * second.M[8] + first.M[7] * second.M[9] + first.M[11] * second.M[10] + first.M[15] * second.M[11];

    M[12] = first.M[0] * second.M[12] + first.M[4] * second.M[13] + first.M[8] * second.M[14] + first.M[12] * second.M[15];
    M[13] = first.M[1] * second.M[12] + first.M[5] * second.M[13] + first.M[9] * second.M[14] + first.M[13] * second.M[15];
    M[14] = first.M[2] * second.M[12] + first.M[6] * second.M[13] + first.M[10] * second.M[14] + first.M[14] * second.M[15];
    M[15] = first.M[3] * second.M[12] + first.M[7] * second.M[13] + first.M[11] * second.M[14] + first.M[15] * second.M[15];
    definitelyIdentityMatrix = false;
    return *this;
}

// Inferred: another file holds the instantiation, so GCC inlines the product only after the
// estimates of the caller, as retail's stack slots show.
extern template CMatrix4<float>& CMatrix4<float>::setbyproduct_nocheck(
    const CMatrix4<float>& first, const CMatrix4<float>& second);
} // namespace core

namespace video {

struct SColor {
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : r(red), g(green), b(blue), a(alpha)
    {
    }
    unsigned char r, g, b, a;
};

enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 4 };
enum E_MATERIAL_TYPE { EMT_SPRITE = 7 };
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };
enum E_INDEX_TYPE { EIT_NONE = 0xff };
enum E_TRANSFORMATION_STATE { ETS_WORLD = 1 };
enum E_PRIMITIVE_TYPE { EPT_TRIANGLES = 6 };

class IBuffer : public IReferenceCounted {
public:
    void* map(E_BUFFER_MAP_ACCESS access);
    void reset(unsigned int size, void* data, bool own);
};

class ITexture : public IReferenceCounted {
public:
    int getWidth() const { return width; }
    int getHeight() const { return height; }

private:
    unsigned char unknown8[0x24 - 8];
    int width;                              // +0x24
    int height;                             // +0x28
};

class CMaterial;
class CVertexAttributeMap;
class CDriverBinding;
class CVertexStreams;

void intrusive_ptr_release(CMaterial* material);
void intrusive_ptr_add_ref(const CVertexStreams* streams);
void intrusive_ptr_release(const CVertexStreams* streams);

} // namespace video
} // namespace glitch

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

namespace boost {

template<class T>
class intrusive_ptr {
    typedef intrusive_ptr this_type;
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
    template<class U>
    intrusive_ptr(const intrusive_ptr<U>& other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    intrusive_ptr& operator=(T* rhs)
    {
        T* old = px;
        px = rhs;
        if (old != 0)
            intrusive_ptr_release(old);
        return *this;
    }

    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        this_type(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* temporary = px;
        px = other.px;
        other.px = temporary;
    }

    operator bool() const { return px != 0; }
    T* operator->() const { return px; }
    T* get() const { return px; }

private:
    T* px;
};

template<class T>
inline bool operator==(const intrusive_ptr<T>& a, const intrusive_ptr<T>& b)
{
    return a.get() == b.get();
}

// Out of line in retail (another TU).
template<> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();

// Out of line in retail (weak copy at 0x363e24).
template<> intrusive_ptr<glitch::video::ITexture>&
intrusive_ptr<glitch::video::ITexture>::operator=(const intrusive_ptr& other);

} // namespace boost

namespace glitch {
namespace video {

namespace detail {
template<class AccessType, AccessType Access>
class SMapBufferBase {
public:
    explicit SMapBufferBase(const boost::intrusive_ptr<IBuffer>& buffer)
        : Buffer(buffer), Data(buffer->map(Access))
    {
    }
    ~SMapBufferBase();
    void* get() const { return Data; }

private:
    boost::intrusive_ptr<IBuffer> Buffer;
    void* Data;
};
} // namespace detail

template<class AccessType, AccessType Access>
class SMapBuffer : public detail::SMapBufferBase<AccessType, Access> {
public:
    explicit SMapBuffer(const boost::intrusive_ptr<IBuffer>& buffer)
        : detail::SMapBufferBase<AccessType, Access>(buffer)
    {
    }
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char* name, const char* alias = 0);
    void removeTexture(boost::intrusive_ptr<ITexture>& texture);
};

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;
};

namespace detail {
template<class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};
template<class Material, class Header>
class IMaterialParameters {
public:
    template<class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T& value);
};
} // namespace detail

class CMaterial
    : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    CMaterialRenderer* getMaterialRenderer() const { return renderer; }
    unsigned char getTechnique() const;

    int referenceCount;                     // +0

private:
    CMaterialRenderer* renderer;            // +4
};

inline void intrusive_ptr_add_ref(CMaterial* material)
{
    ++material->referenceCount;
}

class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type);
};

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer;   // +0
    unsigned int offset;                    // +4
    unsigned short unknown8;
    unsigned short valueType;               // +10
    unsigned short componentCount;          // +12
    unsigned short stride;                  // +14
};

struct SVertexStreamData {
    SVertexStreamData(const boost::intrusive_ptr<IBuffer>& buffer, unsigned int offset,
                      unsigned int valueType, unsigned short componentCount,
                      unsigned short stride)
        : buffer(buffer), offset(offset), valueType(valueType),
          componentCount(componentCount), stride(stride)
    {
    }

    boost::intrusive_ptr<IBuffer> buffer;   // +0
    unsigned int offset;                    // +4
    unsigned int valueType;                 // +8
    unsigned short componentCount;          // +12
    unsigned short stride;                  // +14
};

// Stands in for the retail clone of CVertexStreams::setStream (its bool folded to false).
void CVertexStreams_setStream(CVertexStreams* streams, SVertexStream* stream,
                              const SVertexStreamData& data);

class CVertexStreams {
public:
    ~CVertexStreams();
    void updateHomogeneityInternal(bool force);
    void setStream(unsigned int index, const SVertexStreamData& data)
    {
        CVertexStreams_setStream(this, streams + index, data);
    }
    static boost::intrusive_ptr<CVertexStreams> allocate(unsigned char streamCount,
                                                         unsigned int attributes);

    int referenceCounter;                   // +0
    unsigned int unknown4;
    unsigned int vertexCount;               // +8
    unsigned int unknown12;
    unsigned int unknown16;
    SVertexStream streams[3];               // +20
};

inline void intrusive_ptr_add_ref(const CVertexStreams* streams)
{
    ++const_cast<CVertexStreams*>(streams)->referenceCounter;
}

// Shared by the const and the non-const holders. The storage comes from allocate(), so the
// last release destroys the object and frees it itself.
inline void intrusive_ptr_release(const CVertexStreams* streams)
{
    if (--const_cast<CVertexStreams*>(streams)->referenceCounter == 0) {
        streams->~CVertexStreams();
        ::operator delete(const_cast<CVertexStreams*>(streams));
    }
}

struct CPrimitiveStream {
    CPrimitiveStream(const boost::intrusive_ptr<IBuffer>& indexBuffer, unsigned int indexOffset,
                     unsigned int indexCount, unsigned int vertexStart, unsigned int vertexEnd,
                     E_INDEX_TYPE indexType, E_PRIMITIVE_TYPE primitiveType)
        : IndexBuffer(indexBuffer), IndexOffset(indexOffset), IndexCount(indexCount),
          VertexStart(vertexStart), VertexEnd(vertexEnd), IndexType(indexType),
          PrimitiveType(primitiveType) {}

    boost::intrusive_ptr<IBuffer> IndexBuffer;  // +0
    unsigned int IndexOffset;                   // +4
    unsigned int IndexCount;                    // +8
    unsigned int VertexStart;                   // +12
    unsigned int VertexEnd;                     // +16
    unsigned short IndexType;                   // +20
    unsigned short PrimitiveType;               // +22
};

// Slot names are inferred from use; the unnamed ones are placeholders. The inline
// three-argument draw is the overload whose out-of-line copies retail keeps in other
// units (IVideoDriver::draw(...).clone.1, .2 and .5): it adds the null mesh buffer.
class IVideoDriver {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13();
    virtual void draw(const boost::intrusive_ptr<const CVertexStreams>& streams,
                      const CPrimitiveStream& primitives, CDriverBinding** binding,
                      const boost::intrusive_ptr<const scene::CMeshBuffer>& meshBuffer);   // slot 14
    virtual void slot15(); virtual void slot16(); virtual void slot17(); virtual void slot18();
    virtual void setTransform(E_TRANSFORMATION_STATE state,
                              const core::CMatrix4<float>& transform);              // slot 19
    virtual void slot20(); virtual void slot21();
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int type, int usage, unsigned int size,
                                                       void* data, bool own);   // slot 22
    virtual void slot23(); virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31();
    virtual void setOption(unsigned int option, bool enabled);                  // slot 32
    virtual void slot33(); virtual void slot34(); virtual void slot35(); virtual void slot36();
    virtual void slot37(); virtual void slot38(); virtual void slot39(); virtual void slot40();
    virtual void slot41(); virtual void slot42(); virtual void slot43(); virtual void slot44();
    virtual void slot45(); virtual void slot46(); virtual void slot47(); virtual void slot48();
    virtual void slot49(); virtual void slot50(); virtual void slot51(); virtual void slot52();
    virtual void slot53(); virtual void slot54();
    virtual void setStateA(int value);                                          // slot 55
    virtual void slot56(); virtual void slot57(); virtual void slot58();
    virtual void setStateB(int value);                                          // slot 59

    bool getOption(unsigned int option) const { return (options & option) != 0; }
    void setMaterial(const boost::intrusive_ptr<CMaterial>& material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap>* attributeMap);
    void setMaterial(const boost::intrusive_ptr<CMaterial>& material)
    {
        setMaterial(material, material ? material->getTechnique() : 0xff, 0);
    }
    void draw(const boost::intrusive_ptr<const CVertexStreams>& streams,
              const CPrimitiveStream& primitives, CDriverBinding** binding = 0)
    {
        draw(streams, primitives, binding, boost::intrusive_ptr<const scene::CMeshBuffer>());
    }

    unsigned char unknown4[0x88 - 4];
    unsigned int options;                                   // +0x88
    unsigned char unknown8c[0xdc - 0x8c];
    CMaterialRendererManager* materialRendererManager;      // +0xdc
    CTextureManager* textureManager;                        // +0xe0
};

} // namespace video
} // namespace glitch

namespace glitch {
namespace video {
class C2DDriver {
public:
    void draw2DImage(const boost::intrusive_ptr<ITexture>& texture,
                     const core::rect<int>& destination, const core::rect<int>& source,
                     const core::rect<int>* clip, const SColor* colors, bool useAlphaChannel);
};
} // namespace video
} // namespace glitch

// File opened through the device file system; the slots are those of the retail calls.
// It is reference counted through its first two words, like IReferenceCounted.
class IReadFile {
public:
    virtual ~IReadFile();
    virtual void slot2();
    virtual int read(void* buffer, int size);   // +12
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual int size();                         // +32
};

class IFileSystem {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual IReadFile* open(const char* name);  // +12
};

class GlitchDevice {
public:
    unsigned char unknown0[16];
    glitch::video::IVideoDriver* driver;        // +16
    glitch::video::C2DDriver* driver2d;         // +20
    unsigned char unknown24[28];
    IFileSystem* fileSystem;                    // +52
};

class Application {
public:
    static Application* GetInstance();
    GlitchDevice* GetDevice() const { return device; }
    glitch::video::IVideoDriver* GetVideoDriver() const { return device->driver; }

    void GetScreenScaleFactors(float& x, float& y) const;

    unsigned char unknown0[0x179bc];
    GlitchDevice* device;                       // +0x179bc
};

extern bool gUseDraw2dOptim;
bool bNoScale;   // draws sprites at their own size, without s_global_scale

glitch::video::CTextureManager* GetTextureManager();

// ---------------------------------------------------------------------------
// Serialized sprite data

struct SpriteBounds { int left, right, top, bottom; };

class ASpriteData {
public:
    // 28-byte frame record; firstModule at +20, first rectangle at +22.
    struct __attribute__((packed)) Frame {
        short moduleCount, unknown2;
        SpriteBounds bounds;                // +4
        short firstModule, firstRect;       // +20
        unsigned int nameOffset;            // +24
    };
    // Aligned view of a frame record's head; the bounding rectangle is returned by
    // reference, which a packed field cannot bind.
    struct FrameHead {
        short moduleCount, unknown2;
        SpriteBounds bounds;                // +4
    };
    // 12-byte animation record; firstFrame at +2.
    struct __attribute__((packed)) Anim {
        short count, firstFrame;
        unsigned int unknown4, nameOffset;
    };
    // 10-byte module record; kind at +0.
    struct __attribute__((packed)) Module {
        unsigned char kind, image;          // +0, +1
        short x, y, width, height;          // +2, +4, +6, +8 (source rectangle)
    };
    // Byte-loaded view of the same record.
    struct __attribute__((packed)) PackedModule {
        unsigned char kind, unknown1;
        short x, y, width, height;
    };
    // 8-byte frame-module record; module index at +0.
    struct __attribute__((packed)) FModule {
        unsigned short module;
        short x, y;
        unsigned char unknown6, flags;
    };
    // 20-byte image record: row stride, palette offset and pixel offset.
    struct __attribute__((packed)) Image {
        unsigned int stride;                // +0
        unsigned int unknown4, unknown8;
        unsigned int palette;               // +12
        unsigned int pixels;                // +16
    };
    // 9-byte animation-frame record: frame at +0, time at +2, flags at +8.
    struct __attribute__((packed)) AFrame {
        unsigned short frame, time, unknown4, unknown6;
        unsigned char flags;
    };

    void Swap();

    int imageCount, moduleCount, rectangleCount, frameCount;       // +0..+12
    int frameModuleCount, animationCount, animationFrameCount;     // +16..+24
    unsigned int images, modules, rectangles, frames;              // +28..+40
    unsigned int frameModules, animations, animationFrames;        // +44..+52

    // Record access through a table pointer. The result is a reference: GCC then keeps the
    // table base and steps a byte offset in the name lookups, as retail does.
    const Frame& frame(int index) const
    {
        const Frame* table = reinterpret_cast<const Frame*>(reinterpret_cast<const char*>(this) + frames);
        return table[index];
    }
    const Anim& animation(int index) const
    {
        const Anim* table = reinterpret_cast<const Anim*>(reinterpret_cast<const char*>(this) + animations);
        return table[index];
    }
};

namespace {
// Serialized record address: the element offset is applied to the blob
// base first and the section offset second, as in every Miami record read.
template<class T>
inline const T* sectionRecord(const ASpriteData* blob, unsigned int section, int index)
{
    const char* element = reinterpret_cast<const char*>(blob) + index * static_cast<int>(sizeof(T));
    return reinterpret_cast<const T*>(element + section);
}
} // namespace

// IFileStream slot numbers come from the retail call offsets; the 64-bit size, seek and
// tell match the register pairs in retail. Unused slots are placeholders.
class IFileStream {
public:
    virtual ~IFileStream();
    virtual unsigned long long size();
    virtual void slot3();
    virtual void slot4();
    virtual int read(void* buffer, unsigned long long count);
    virtual void slot6();
    virtual void seek(unsigned long long position);
    virtual unsigned long long tell();
};

// ---------------------------------------------------------------------------
// ASprite

class ASprite {
public:
    class Renderer {
    public:
        Renderer(boost::intrusive_ptr<glitch::video::ITexture> texture);
        virtual ~Renderer();
        void Begin();
        void Clear();
        void End();
        boost::intrusive_ptr<glitch::video::ITexture> GetTexture() const { return m_texture; }
        void AppendQuad(const glitch::core::rect<int>& destination,
                        const glitch::core::rect<int>& source,
                        const glitch::video::SColor& color);

    private:
        boost::intrusive_ptr<glitch::video::ITexture> m_texture;        // +4
        boost::intrusive_ptr<glitch::video::CMaterial> m_material;      // +8
        float m_inverseWidth;                                                 // +12
        float m_inverseHeight;                                                 // +16
        boost::intrusive_ptr<glitch::video::CVertexStreams> m_streams;  // +20
        int m_vertexCount;                                              // +24
    };

    ASprite();
    ASprite(const ASprite& other);
    ASprite(unsigned char* bytes);
    ASprite(IFileStream* stream);
    ASprite(const char* name);
    virtual ~ASprite();

    static void DestroyRenderer();
    static void CreateRenderer(boost::intrusive_ptr<glitch::video::ITexture> texture);
    static int GetTransformFromFlags(unsigned int flags);

    void _trace(const char* text) const;
    const ASpriteData::Anim* GetAnim(int index) const;
    const unsigned char* GetAFrame(int index) const;
    const ASpriteData::Frame* GetFrame(int index) const;
    const ASpriteData::FModule* GetFModule(int index) const;
    const ASpriteData::Module* GetModule(int index) const;
    const SpriteBounds* GetFrameRect(int frame, int rectangle) const;
    int GetNumberOfFrameMarkers(int frame) const;
    void GetFrameMarkers(int frame, int* output) const;
    int GetModuleFromAFrame(int frame, int module) const;
    int GetFrameFromAFrame(int animation, int frame) const;
    const SpriteBounds& GetFrameBoundingRect(int frame) const;
    const SpriteBounds& GetAnimFrameBoundingRect(int animation, int frame) const;
    int GetAFrameTime(int animation, int frame) const;
    bool GetPixelInfoInFrame(int frame, int x, int y, int& moduleIndex, int& color);
    int GetAnimDuration(int animation);
    int GetAFrame(int animation, int time);
    int GetAnimIdx(const char* name);
    int GetFrameIdx(const char* name);
    int GetModuleIdx(const char* name);
    void PaintModule(int module, int x, int y, int flags) const;
    // Inferred from code generation only. The bool result gives PaintModule's body the estimate
    // that retail's layout needs. The second comparison is always true and leaves no code, but
    // its released SSA name settles the operand order of the matrix product.
    bool hasTexture() const
    {
        if (texture.get() == 0)
            return false;
        return texture.get() != 0;
    }
    void PaintFModule(int frame, int module, int x, int y, int flags) const;
    void PaintFrame(int frame, int x, int y, int flags) const;
    void PaintAFrame(int animation, int frame, int x, int y, int flags) const;
    void MakeImage(int image, unsigned int flags);
    void _setPtr(unsigned char* bytes);
    void _erasePtr();

    static Renderer* s_renderer;
    static glitch::core::CMatrix4<float> s_global_transform;
    static float s_global_scale;
    static glitch::video::SColor* s_global_color;
    static glitch::video::SColor* GetGlobalColor() { return s_global_color; }

private:
    ASpriteData* data;                                          // +4
    bool ownsData;                                              // +8
    boost::intrusive_ptr<glitch::video::ITexture> texture;      // +12
    mutable SpriteBounds bounds;                                // +16
    bool unknown32;                                             // +32: only measure
    bool unknown33;                                             // +33
    int unknown36;                                              // +36
    int unknown40;                                              // +40
    int unknown44;                                              // +44
    int unknown48;                                              // +48
};

ASprite::Renderer* ASprite::s_renderer;
float ASprite::s_global_scale = 1.0f;
glitch::video::SColor* ASprite::s_global_color;

void ASprite::DestroyRenderer()
{
    if (s_renderer)
        delete s_renderer;
    s_renderer = 0;
}

void ASprite::Renderer::Begin()
{
    m_vertexCount = 0;
}

void ASprite::Renderer::Clear()
{
    delete this;
}

int ASprite::GetTransformFromFlags(unsigned int flags)
{
    if (flags & 16) {
        if (flags & 32)
            return 2;
        return 1;
    }
    if (flags & 32)
        return 3;
    return 0;
}

ASprite::ASprite()
    : data(0), ownsData(false), texture(0), unknown32(false), unknown33(true),
      unknown36(0), unknown40(0), unknown44(-1), unknown48(-1)
{
}

ASprite::ASprite(const ASprite& other)
    : data(0), ownsData(false), texture(0), unknown32(false), unknown33(true),
      unknown36(0), unknown40(0), unknown44(-1), unknown48(-1)
{
    data = other.data;
}

void ASprite::_trace(const char*) const {}

const ASpriteData::Anim* ASprite::GetAnim(int index) const
{
    const ASpriteData::Anim* animations = reinterpret_cast<const ASpriteData::Anim*>(
        reinterpret_cast<const unsigned char*>(data) + data->animations);
    return animations + index;
}

const unsigned char* ASprite::GetAFrame(int index) const
{
    // Opaque array view records the actual nine-byte serialized stride.
    typedef unsigned char FrameBytes[9];
    const FrameBytes* frames = reinterpret_cast<const FrameBytes*>(
        reinterpret_cast<const unsigned char*>(data) + data->animationFrames);
    return reinterpret_cast<const unsigned char*>(frames + index);
}

const ASpriteData::Frame* ASprite::GetFrame(int index) const
{
    const ASpriteData::Frame* frames = reinterpret_cast<const ASpriteData::Frame*>(
        reinterpret_cast<const char*>(data) + data->frames);
    return frames + index;
}

const ASpriteData::FModule* ASprite::GetFModule(int index) const
{
    const ASpriteData::FModule* modules = reinterpret_cast<const ASpriteData::FModule*>(
        reinterpret_cast<const unsigned char*>(data) + data->frameModules);
    return modules + index;
}

const ASpriteData::Module* ASprite::GetModule(int index) const
{
    const ASpriteData::Module* modules = reinterpret_cast<const ASpriteData::Module*>(
        reinterpret_cast<const unsigned char*>(data) + data->modules);
    return modules + index;
}

const SpriteBounds* ASprite::GetFrameRect(int frameIndex, int rectangle) const
{
    const ASpriteData::Frame* frame = GetFrame(frameIndex);
    int index = frame->firstRect + rectangle;
    const SpriteBounds* rectangles = reinterpret_cast<const SpriteBounds*>(
        reinterpret_cast<const unsigned char*>(data) + data->rectangles);
    return rectangles + index;
}

// A frame module whose flags carry bit 3 references a nested frame; module kind 5
// marks a marker module.
int ASprite::GetNumberOfFrameMarkers(int frame) const
{
    const ASpriteData::Frame* entry = GetFrame(frame);
    int count = 0;
    for (int i = 0; i < entry->moduleCount; ++i) {
        const ASpriteData::FModule* record = GetFModule(entry->firstModule + i);
        if (!(((record->flags & 15) << 4) & 0x80) && GetModule(record->module)->kind == 5)
            ++count;
    }
    return count;
}

void ASprite::GetFrameMarkers(int frame, int* output) const
{
    const ASpriteData::Frame* entry = GetFrame(frame);
    if (entry->moduleCount <= 0)
        return;
    int* cursor = output;
    for (int i = 0; i < entry->moduleCount; ++i) {
        const ASpriteData::FModule* record = GetFModule(entry->firstModule + i);
        if (!(((record->flags & 15) << 4) & 0x80) && GetModule(record->module)->kind == 5) {
            *cursor++ = record->x;
            *cursor++ = record->y;
        }
    }
}

int ASprite::GetModuleFromAFrame(int frame, int module) const
{
    const ASpriteData::Frame* entry = sectionRecord<ASpriteData::Frame>(data, data->frames, frame);
    int index = entry->firstModule + module;
    return sectionRecord<ASpriteData::FModule>(data, data->frameModules, index)->module;
}

int ASprite::GetFrameFromAFrame(int animation, int frame) const
{
    const ASpriteData::Anim* entry = sectionRecord<ASpriteData::Anim>(data, data->animations, animation);
    int index = entry->firstFrame + frame;
    return sectionRecord<ASpriteData::AFrame>(data, data->animationFrames, index)->frame;
}

const SpriteBounds& ASprite::GetFrameBoundingRect(int frame) const
{
    return reinterpret_cast<const ASpriteData::FrameHead*>(GetFrame(frame))->bounds;
}

const SpriteBounds& ASprite::GetAnimFrameBoundingRect(int animation, int frame) const
{
    return GetFrameBoundingRect(GetFrameFromAFrame(animation, frame));
}

int ASprite::GetAFrameTime(int animation, int frame) const
{
    const ASpriteData::Anim* entry = sectionRecord<ASpriteData::Anim>(data, data->animations, animation);
    int index = entry->firstFrame + frame;
    return sectionRecord<ASpriteData::AFrame>(data, data->animationFrames, index)->time;
}

int ASprite::GetModuleIdx(const char*) { return -1; }

void ASprite::MakeImage(int, unsigned int) {}

namespace {
inline const int& minimum(const int& first, const int& second)
{
    return second < first ? second : first;
}
inline const int& maximum(const int& first, const int& second)
{
    return first < second ? second : first;
}

} // namespace

// As in WCH core/Rct.h, with _validate and isIntersecting inlined. The retail copies of
// Rct<int>'s vtable and destructors are those of Mission.cpp.
template<class T>
struct Rct {
    Rct(T left, T top, T right, T bottom)
        : left(left), top(top), right(right), bottom(bottom)
    {
        _validate();
    }
    virtual ~Rct() {}
    void _validate()
    {
        const T orderedLeft = minimum(left, right);
        const T orderedRight = maximum(left, right);
        const T orderedTop = minimum(top, bottom);
        const T orderedBottom = maximum(top, bottom);
        left = orderedLeft;
        top = orderedTop;
        right = orderedRight;
        bottom = orderedBottom;
    }
    bool isIntersecting(T x, T y) const
    {
        return left <= x && x <= right && top <= y && y <= bottom;
    }
    T left, top, right, bottom;
};

bool ASprite::GetPixelInfoInFrame(int frame, int x, int y, int& moduleIndex, int& color)
{
    const ASpriteData* blob = data;
    const char* frames = reinterpret_cast<const char*>(blob);
    frames += blob->frames;
    const ASpriteData::Frame* entry = reinterpret_cast<const ASpriteData::Frame*>(frames) + frame;
    for (int i = 0; i < entry->moduleCount; ++i) {
        const ASpriteData* recordBlob = data;
        const char* records = reinterpret_cast<const char*>(recordBlob);
        records += recordBlob->frameModules;
        const int index = entry->firstModule + i;
        const ASpriteData::FModule* record = reinterpret_cast<const ASpriteData::FModule*>(records) + index;
        const char* modules = reinterpret_cast<const char*>(recordBlob);
        modules += recordBlob->modules;
        const ASpriteData::Module* module = reinterpret_cast<const ASpriteData::Module*>(modules) + record->module;
        if (module->kind == 0) {
            Rct<int> rect(record->x, record->y, record->x + module->width, record->y + module->height);
            if (rect.isIntersecting(x, y)) {
                const ASpriteData* imageBlob = data;
                const char* images = reinterpret_cast<const char*>(imageBlob);
                images += imageBlob->images;
                const ASpriteData::Image* image = reinterpret_cast<const ASpriteData::Image*>(images) + module->image;
                const unsigned char* line = reinterpret_cast<const unsigned char*>(imageBlob) + x
                    + image->pixels + image->stride * (module->y - record->y + y);
                const unsigned char pixel = line[module->x - record->x];
                moduleIndex = index;
                const char* bytes = reinterpret_cast<const char*>(data);
                unsigned int paletteOffset =
                    reinterpret_cast<const ASpriteData::Image*>(bytes + image->palette)->unknown4;
                const char* entry = bytes + pixel * 4u;
                color = *reinterpret_cast<const unsigned int*>(entry + paletteOffset) & 0x00ffffffu;
                return true;
            }
        }
    }
    return false;
}

typedef ASpriteData SpriteData;

// Serialized 9-byte animation frame record.
struct __attribute__((packed)) SpriteAnimationFrame {
    unsigned short frame;
    unsigned short time;
    unsigned char unknown4[4];
    unsigned char flags;
};

// Aligned record views whose halfword fields are read through unaligned overlays.
struct UnalignedShort { short value; } __attribute__((packed));
struct UnalignedUShort { unsigned short value; } __attribute__((packed));

struct AnimRecord {
    short count;
    short firstFrame;
    unsigned int unknown4, nameOffset;
};

static inline short readShort(const short& field)
{
    return reinterpret_cast<const UnalignedShort*>(&field)->value;
}

// The table pointer stays in its own variable and the record is returned by reference: GCC 4.4 does not
// treat a reference as an induction variable, so it hoists the table and steps the byte offset.
static inline const SpriteAnimationFrame& animationFrame(const SpriteData* blob, int index)
{
    const SpriteAnimationFrame* table = reinterpret_cast<const SpriteAnimationFrame*>(
        reinterpret_cast<const char*>(blob) + blob->animationFrames);
    return table[index];
}

int ASprite::GetAnimDuration(int animation)
{
    const SpriteData* blob = data;
    const AnimRecord* animations = reinterpret_cast<const AnimRecord*>(
        reinterpret_cast<const char*>(blob) + blob->animations);
    const AnimRecord* entry = animations + animation;
    Application::GetInstance();
    int total = 0;
    for (int i = 0; i < readShort(entry->count); ++i)
        total += animationFrame(data, readShort(entry->firstFrame) + i).time;
    return total;
}

// Returns the frame shown at the given time, the last one when past the end.
int ASprite::GetAFrame(int animation, int time)
{
    const SpriteData* blob = data;
    const AnimRecord* animations = reinterpret_cast<const AnimRecord*>(
        reinterpret_cast<const char*>(blob) + blob->animations);
    const AnimRecord* entry = animations + animation;
    Application::GetInstance();
    short count = readShort(entry->count);
    if (count > 0) {
        int total = 0;
        for (int i = 0; i < count; ++i) {
            total += animationFrame(data, readShort(entry->firstFrame) + i).time;
            if (time < total)
                return i;
        }
    }
    return count - 1;
}

int ASprite::GetAnimIdx(const char* name)
{
    for (int i = 0; i < data->animationCount; ++i) {
        const ASpriteData::Anim& entry = data->animation(i);
        if (strcmp(name, reinterpret_cast<const char*>(data) + entry.nameOffset) == 0)
            return i;
    }
    return -1;
}

int ASprite::GetFrameIdx(const char* name)
{
    for (int i = 0; i < data->frameCount; ++i) {
        const ASpriteData::Frame& entry = data->frame(i);
        if (strcmp(name, reinterpret_cast<const char*>(data) + entry.nameOffset) == 0)
            return i;
    }
    return -1;
}

// Miami additionally byte-swaps the attached data in place.
void ASprite::_setPtr(unsigned char* bytes)
{
    data = reinterpret_cast<ASpriteData*>(bytes);
    if (data)
        data->Swap();
}

ASprite::ASprite(unsigned char* bytes)
    : data(0), ownsData(false), texture(0), unknown32(false), unknown33(true),
      unknown36(0), unknown40(0), unknown44(-1), unknown48(-1)
{
    _setPtr(bytes);
}

void ASprite::_erasePtr()
{
    if (ownsData) {
        delete[] reinterpret_cast<unsigned char*>(data);
        data = 0;
        ownsData = false;
    }
    data = 0;
}

// The constructor saves the stream position, rewinds, reads the whole stream into a
// CustomAlloc buffer (source line 347), restores the position and attaches the buffer.
ASprite::ASprite(IFileStream* stream)
    : data(0), ownsData(true), texture(0), unknown32(false), unknown33(true),
      unknown36(0), unknown40(0), unknown44(-1), unknown48(-1)
{
    unsigned long long savedPosition = stream->tell();
    stream->seek(0);
    unsigned char* bytes = static_cast<unsigned char*>(CustomAlloc(
        static_cast<unsigned int>(stream->size()),
        "..\\..\\..\\project_vs2008/..\\sources\\Data\\ASprite\\ASprite.cpp", 347, 2));
    stream->read(bytes, stream->size());
    stream->seek(savedPosition);
    _setPtr(bytes);
}

// Maps the renderer's vertex buffer for writing and appends two triangles (six 24-byte
// vertices) for a destination rectangle, with texture coordinates scaled from the
// source rectangle. Vertex 3 repeats vertex 2 field by field, reusing the converted
// left edge.
namespace {
struct QuadVertex {
    glitch::core::vector3d<float> Pos;
    glitch::core::vector2d<float> TCoords;
    unsigned int Color;
};
} // namespace

void ASprite::Renderer::AppendQuad(const glitch::core::rect<int>& destination,
                                   const glitch::core::rect<int>& source,
                                   const glitch::video::SColor& color)
{
    const float u0 = source.UpperLeftCorner.X * m_inverseWidth;
    const float v0 = source.UpperLeftCorner.Y * m_inverseHeight;
    const float u1 = source.LowerRightCorner.X * m_inverseWidth;
    const float v1 = source.LowerRightCorner.Y * m_inverseHeight;

    boost::intrusive_ptr<glitch::video::IBuffer> buffer(m_streams->streams[0].buffer);
    glitch::video::SMapBuffer<glitch::video::E_BUFFER_MAP_ACCESS,
                              glitch::video::EBMA_WRITE> map(buffer);
    QuadVertex* vertices = static_cast<QuadVertex*>(map.get()) + m_vertexCount;
    m_vertexCount += 6;

    vertices[0].Pos.set(destination.LowerRightCorner.X, destination.LowerRightCorner.Y, 0);
    vertices[0].TCoords.set(u1, v1);
    memcpy(&vertices[0].Color, &color, sizeof(color));
    vertices[1].Pos.set(destination.LowerRightCorner.X, destination.UpperLeftCorner.Y, 0);
    vertices[1].TCoords.set(u1, v0);
    memcpy(&vertices[1].Color, &color, sizeof(color));
    const float left = destination.UpperLeftCorner.X;
    vertices[2].Pos.set(left, destination.LowerRightCorner.Y, 0);
    vertices[2].TCoords.set(u0, v1);
    memcpy(&vertices[2].Color, &color, sizeof(color));
    vertices[3].Pos.X = left;
    vertices[3].Pos.Y = vertices[2].Pos.Y;
    vertices[3].Pos.Z = vertices[2].Pos.Z;
    vertices[3].TCoords = vertices[2].TCoords;
    vertices[3].Color = vertices[2].Color;
    vertices[4] = vertices[1];
    vertices[5].Pos.set(destination.UpperLeftCorner.X, destination.UpperLeftCorner.Y, 0);
    vertices[5].TCoords.set(u0, v0);
    memcpy(&vertices[5].Color, &color, sizeof(color));
}

// Stands in for the retail clone of CVertexStreams::setStream (its bool folded to false).
void glitch::video::CVertexStreams_setStream(CVertexStreams* streams, SVertexStream* stream,
                                             const SVertexStreamData& data)
{
    stream->buffer = data.buffer;
    stream->offset = data.offset;
    stream->valueType = data.valueType;
    stream->componentCount = data.componentCount;
    stream->stride = data.stride;
    streams->updateHomogeneityInternal(false);
}

ASprite::~ASprite()
{
    if (texture) {
        GetTextureManager()->removeTexture(texture);
        texture = 0;
    }
    _erasePtr();
}

// Draws one module, or only extends the measured bounds. Modules of the batch texture
// go to the sprite renderer; others are drawn through the 2D driver under the sprite
// transform.
namespace {
template<class T> inline const T& smaller(const T& a, const T& b) { return b < a ? b : a; }
template<class T> inline const T& larger(const T& a, const T& b) { return a < b ? b : a; }
inline int magnitude(int value) { return value < 0 ? -value : value; }
} // namespace

void ASprite::PaintModule(int module, int x, int y, int flags) const
{
    if (hasTexture()) {
        // Inferred: an object built here ends the block, so the call below does not lower the
        // estimate of the test above. Retail only shows the 120.
        const glitch::core::position2d<int> margin(120, 0);
        Application* application = Application::GetInstance();
        const ASpriteData::PackedModule* modules =
            reinterpret_cast<const ASpriteData::PackedModule*>(
                reinterpret_cast<const char*>(data) + data->modules);
        const ASpriteData::PackedModule* entry = modules + module;
        const int sourceX = entry->x;
        const int sourceY = entry->y;
        const int width = entry->width;
        const int height = entry->height;
        if (unknown32) {
            bounds.left = smaller(x, bounds.left);
            bounds.top = smaller(y, bounds.top);
            bounds.right = larger(x + width, bounds.right);
            bounds.bottom = larger(y + height, bounds.bottom);
        } else if (entry->kind != 5) {
            if (unknown33) {
                x += margin.X;
                y += margin.Y;
            }
            int clipWidth = unknown44;
            if (clipWidth < 0)
                clipWidth = width;
            int clipHeight = unknown48;
            if (clipHeight < 0)
                clipHeight = height;
            glitch::core::rect<int> clip(x + unknown36, y + unknown40,
                                         x + clipWidth, y + clipHeight);
            glitch::core::rect<int> source(sourceX, sourceY, sourceX + width, sourceY + height);
            if (flags & 16) {
                const int right = source.LowerRightCorner.X;
                source.LowerRightCorner.X = source.UpperLeftCorner.X;
                source.UpperLeftCorner.X = right;
            }
            if (flags & 32) {
                const int bottom = source.LowerRightCorner.Y;
                source.LowerRightCorner.Y = source.UpperLeftCorner.Y;
                source.UpperLeftCorner.Y = bottom;
            }

            if (gUseDraw2dOptim && s_renderer && s_renderer->GetTexture() == texture) {
                glitch::video::SColor color(255, 255, 255, 255);
                if (GetGlobalColor())
                    memcpy(&color, GetGlobalColor(), sizeof(color));
                s_renderer->AppendQuad(clip, source, color);
                return;
            }

            float scaleX = 0.0f;
            float scaleY = 0.0f;
            glitch::core::CMatrix4<float> transform;
            application->GetScreenScaleFactors(scaleX, scaleY);
            if (bNoScale) {
                scaleX = 1.0f;
                scaleY = 1.0f;
            } else {
                scaleX *= s_global_scale;
                scaleY *= s_global_scale;
            }
            transform[0] = scaleX;
            transform[5] = scaleY;
            transform[10] = 1.0f;
            transform *= s_global_transform;
            application->device->driver->setTransform(glitch::video::ETS_WORLD, transform);
            glitch::video::C2DDriver* driver2d = application->device->driver2d;
            const boost::intrusive_ptr<glitch::video::ITexture>& image = texture;
            const glitch::core::rect<int> destination(
                glitch::core::position2d<int>(x, y),
                glitch::core::dimension2d<int>(magnitude(source.getWidth()), magnitude(source.getHeight())));
            driver2d->draw2DImage(image, destination, source, &clip, s_global_color, false);
        }
    }
}

// Paints one module of a frame. Bit 3 of the record's flags marks a nested frame.
void ASprite::PaintFModule(int frame, int module, int x, int y, int flags) const
{
    const ASpriteData* blob = data;
    const ASpriteData::Frame* entry = sectionRecord<ASpriteData::Frame>(blob, blob->frames, frame);
    int index = entry->firstModule + module;
    const ASpriteData::FModule* frameModules = reinterpret_cast<const ASpriteData::FModule*>(
        reinterpret_cast<const unsigned char*>(blob) + blob->frameModules);
    const ASpriteData::FModule* record = frameModules + index;
    int moduleIndex = record->module;
    int transform = record->flags << 4;
    if (transform & 0x80) {
        PaintFrame(moduleIndex, x + record->x, y + record->y, flags ^ (transform & 0xff));
    } else {
        int flipX = flags & 16;
        int px = flipX ? x - record->x : x + record->x;
        int flipY = flags & 32;
        int py = flipY ? y - record->y : y + record->y;
        if (flipX)
            px -= sectionRecord<ASpriteData::Module>(blob, blob->modules, moduleIndex)->width;
        if (flipY)
            py -= sectionRecord<ASpriteData::Module>(blob, blob->modules, moduleIndex)->height;
        PaintModule(moduleIndex, px, py, flags ^ (transform & 0xff));
    }
}

void ASprite::PaintFrame(int frame, int x, int y, int flags) const
{
    const int count = sectionRecord<ASpriteData::Frame>(data, data->frames, frame)->moduleCount;
    for (int i = 0; i < count; ++i)
        PaintFModule(frame, i, x, y, flags);
}

// Serialized 12-byte animation record.
struct __attribute__((packed)) SpriteAnimation {
    short count;
    short firstFrame;
    unsigned char unknown4[8];
};

void ASprite::PaintAFrame(int animation, int frame, int x, int y, int flags) const
{
    const SpriteData* blob = data;
    const char* bytes = reinterpret_cast<const char*>(blob);
    unsigned int frameOffset = blob->animationFrames;
    unsigned int animationOffset = blob->animations;
    const SpriteAnimationFrame* frames = reinterpret_cast<const SpriteAnimationFrame*>(bytes + frameOffset);
    const char* animationBase = bytes + animation * 12;
    const SpriteAnimation* entry = reinterpret_cast<const SpriteAnimation*>(animationBase + animationOffset);
    const SpriteAnimationFrame* record = frames + (entry->firstFrame + frame);
    PaintFrame(record->frame, x, y, flags ^ ((record->flags << 4) & 0xff));
}

ASprite::Renderer::~Renderer()
{
    s_renderer = 0;
}

// The retail linker merged these two strings into longer strings of other translation
// units, so they are named arrays with merged_foreign entries.
static const char spriteExtension[] = ".bsprite";
static const char extensionSeparator[] = ".";

// Loads "<name>", or "<base>_hi.bsprite" when that file is empty, and the texture with
// the same base name: bmp, then png, tga and psd.
ASprite::ASprite(const char* name)
    : data(0), ownsData(true), texture(0), unknown32(false), unknown33(true),
      unknown36(0), unknown40(0), unknown44(-1), unknown48(-1)
{
    char path[256];
    const char* suffix = strstr(name, spriteExtension);
    if (suffix) {
        const int length = suffix - name;
        strncpy(path, name, length);
        path[length] = 0;
        strcat(path, "_hi.bsprite");
    }

    Application* app = Application::GetInstance();
    IReadFile* stream = app->device->fileSystem->open(name);
    if (!stream->size())
        stream = Application::GetInstance()->device->fileSystem->open(path);

    if (stream) {
        unsigned char* bytes = static_cast<unsigned char*>(CustomAlloc(
            stream->size(),
            "..\\..\\..\\project_vs2008/..\\sources\\Data\\ASprite\\ASprite.cpp", 274, 2));
        stream->read(bytes, stream->size());
        reinterpret_cast<glitch::IReferenceCounted*>(stream)->drop();
        _setPtr(bytes);

        if (texture) {
            app->device->driver->textureManager->removeTexture(texture);
            texture = 0;
        }

        char textureName[80];
        const int extension = strcspn(name + 1, extensionSeparator) + 1;
        for (int i = 0; i <= extension; ++i)
            textureName[i] = name[i];
        textureName[extension + 1] = 'b';
        textureName[extension + 2] = 'm';
        textureName[extension + 3] = 'p';
        textureName[extension + 4] = 0;
        {
            boost::intrusive_ptr<glitch::video::ITexture> loaded =
                app->device->driver->textureManager->getTexture(textureName);
            boost::intrusive_ptr<glitch::video::ITexture>(loaded).swap(texture);
        }
        if (!texture) {
            textureName[extension + 1] = 'p';
            textureName[extension + 2] = 'n';
            textureName[extension + 3] = 'g';
            textureName[extension + 4] = 0;
            texture = app->device->driver->textureManager->getTexture(textureName);
            if (!texture) {
                textureName[extension + 1] = 't';
                textureName[extension + 2] = 'g';
                textureName[extension + 3] = 'a';
                textureName[extension + 4] = 0;
                texture = app->device->driver->textureManager->getTexture(textureName);
                if (!texture) {
                    textureName[extension + 1] = 'p';
                    textureName[extension + 2] = 's';
                    textureName[extension + 3] = 'd';
                    textureName[extension + 4] = 0;
                    texture = app->device->driver->textureManager->getTexture(textureName);
                }
            }
        }
    }
}

// Binds the batch material (its own technique, or 0xff without a material) and resets two
// driver states, then draws the batched vertices as one non-indexed triangle list.
void ASprite::Renderer::End()
{
    glitch::video::IVideoDriver* driver = Application::GetInstance()->GetVideoDriver();
    driver->setMaterial(m_material);
    driver->setStateA(0);
    driver->setStateB(0);
    driver->draw(m_streams, glitch::video::CPrimitiveStream(
        boost::intrusive_ptr<glitch::video::IBuffer>(), 0, m_vertexCount, 0, m_vertexCount,
        glitch::video::EIT_NONE, glitch::video::EPT_TRIANGLES));
}

#define ASPRITE_FILE "..\\..\\..\\project_vs2008/..\\sources\\Data\\ASprite\\ASprite.cpp"

// Registers the instance as s_renderer, binds the texture to a new sprite material and creates
// one vertex stream set for 1024 vertices of 24 bytes: position, texture coordinates and color.
// Driver option 16 is cleared while the texture handle is copied.
ASprite::Renderer::Renderer(boost::intrusive_ptr<glitch::video::ITexture> texture)
    : m_texture(texture), m_vertexCount(0)
{
    using namespace glitch::video;
    s_renderer = this;
    IVideoDriver* driver = Application::GetInstance()->GetDevice()->driver;
    m_material = driver->materialRendererManager->createMaterialInstance(EMT_SPRITE);

    const bool option = driver->getOption(16);
    driver->setOption(16, false);
    boost::intrusive_ptr<ITexture> spriteTexture = m_texture;
    driver->setOption(16, option);

    const unsigned short id = m_material->getMaterialRenderer()->getParameterID(ESPT_TEXTURE, 0);
    if (spriteTexture) {
        m_material->setParameter(id, 0, spriteTexture);
        m_inverseWidth = 1.0f / spriteTexture->getWidth();
        m_inverseHeight = 1.0f / spriteTexture->getHeight();
    }

    m_streams = CVertexStreams::allocate(1, 0x40000);
    boost::intrusive_ptr<IBuffer> buffer = driver->createBuffer(0, 1, 0, 0, true);
    m_streams->setStream(0, SVertexStreamData(buffer, 0, 6, 3, 24));
    m_streams->setStream(1, SVertexStreamData(buffer, 12, 6, 2, 24));
    m_streams->setStream(2, SVertexStreamData(buffer, 20, 1, 4, 24));
    m_streams->vertexCount = 1024;
    buffer->reset(0x6000, CustomAlloc(0x6000, ASPRITE_FILE, 101, 2), true);
}

void ASprite::CreateRenderer(boost::intrusive_ptr<glitch::video::ITexture> texture)
{
    s_renderer = new ("..\\..\\..\\project_vs2008/..\\sources\\Data\\ASprite\\ASprite.cpp", 27, 1) Renderer(texture);
}

glitch::core::CMatrix4<float> ASprite::s_global_transform;
