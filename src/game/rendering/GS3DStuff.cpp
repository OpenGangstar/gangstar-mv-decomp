// GS3DStuff.cpp: one source for the retail translation unit
// ../sources/Game/States/GS3DStuff.cpp (STT_FILE #1076), verified in got-tools
// per-TU mode (miami_tu_v1). It merges the bodies of the former per-function
// units (GS3DStuff*.cpp, StateBase*.cpp, IEventReceiverDestructor.cpp,
// SSegmentExt*.cpp, Box2DUserInfo.cpp, CollisionBodyDef*.cpp, FileStream*.cpp,
// CustomBatch*.cpp, DropZTemplates.cpp, MakeMaterialSolid.cpp and the
// SunMoonSetup, AddTarget and draw fragments) on one class view, built with
// -fno-data-sections: retail reaches the updateStreaming statics through one
// .bss anchor.
// CHudManager::isAnyMessageDisplayed and pushState<GSBustedMenu> are retail-WEAK
// copies that only GS3DStuff::update uses here; other units own them.
//
// Reconstructed from Miami retail assembly. Several fragments were adapted from
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984 (see
// src/game/rendering/WCH-LICENSE.txt for the WCH MIT notice).
//
// Box2D 2.0: GS3DStuff::TestSegment is an altered copy of
// b2PolygonShape::TestSegment, and b2Vec2, b2Mat22, b2XForm, b2Segment, b2AABB,
// b2ShapeDef, b2CircleDef, b2PolygonDef and b2BodyDef are altered partial
// declarations.
// Copyright (c) 2006-2007 Erin Catto http://www.gphysics.com
// Irrlicht 1.4.2: altered excerpts of the vector3d, aabbox3d, dimension2d and
// SColor interfaces, partial value interfaces only, in the Miami glitch
// namespace.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Both are distributed under the zlib licence:
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be clearly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.

extern "C" {
char* strstr(const char*, const char*);
char* strchr(const char*, int);
unsigned int strlen(const char*);
void* memcpy(void*, const void*, unsigned int);
void* memset(void*, int, unsigned int);
void* memmove(void*, const void*, unsigned int);
void appDebugLog(const char* tag, const char* message);
double sin(double);
double cos(double);
int nativeGetDeviceType();
}
extern "C" float sinf(float value);
extern "C" float cosf(float value);

namespace glf { int Stricmp(const char* a, const char* b); }
void* CustomAlloc(unsigned int size, const char* source, int line, int category);
void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int flags);
void GlitchFree(void* pointer);
inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}
void operator delete(void*) throw();
inline void* operator new(__SIZE_TYPE__, void* place) { return place; }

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
    intrusive_ptr(T* pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template <class U> intrusive_ptr(const intrusive_ptr<U>& other) : px(other.get())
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
    intrusive_ptr& operator=(T* pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    T* detach()
    {
        T* pointer = px;
        px = 0;
        return pointer;
    }
    void swap(intrusive_ptr& other)
    {
        T* pointer = px;
        px = other.px;
        other.px = pointer;
    }
    T* operator->() const { return px; }
    T* get() const { return px; }
    operator bool() const { return px != 0; }
    // boost's own conversion, where a null member pointer stands for false. Only
    // CTextureManager::getName uses it; the other tests match with operator bool.
    typedef T* intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
private:
    T* px;
};
template <class T, class U>
inline intrusive_ptr<T> static_pointer_cast(const intrusive_ptr<U>& pointer)
{
    return intrusive_ptr<T>(static_cast<T*>(pointer.get()));
}
}  // namespace boost

template <class T> class GameAllocator {
public:
    T* allocate(unsigned int count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T* pointer, unsigned int) { CustomFree(pointer, 0); }
};

namespace std { template <class T, class A> class vector; }
namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
    void grab() const { ++ReferenceCounter; }
    bool drop() const;
    mutable int ReferenceCounter;  // +4
};
inline void intrusive_ptr_add_ref(const IReferenceCounted* object) { object->grab(); }
inline void intrusive_ptr_release(const IReferenceCounted* object) { object->drop(); }
template <class T> class ISharedMemoryBlockHeader;

namespace io {
class IReadFile {
public:
    virtual ~IReadFile();
    virtual void slot2();
    virtual int read(void* buffer, unsigned int size);         // slot 3 (+0x0c)
};
class IWriteFile {
public:
    virtual ~IWriteFile();
    virtual void slot2();
    virtual int write(const void* buffer, unsigned int size);  // slot 3 (+0x0c)
};
class IFileSystem {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual IReadFile* createAndOpenFile(const char* name);    // slot 3 (+0x0c)
};
}  // namespace io
namespace os { enum E_ENDIAN { EEN_LITTLE, EEN_BIG }; }

namespace memory { enum E_MEMORY_HINT { EMH_DEFAULT }; }
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {
public:
    SAllocator() {}
    SAllocator(const SAllocator&) {}
    ~SAllocator() {}
};
template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d<T>& operator*=(const T v)
    {
        X *= v;
        Y *= v;
        Z *= v;
        return *this;
    }
    vector3d<T> operator*(T scale) const { return vector3d<T>(X * scale, Y * scale, Z * scale); }
    T getLength() const;
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
    vector3d<T>& normalize();
    T X, Y, Z;
};
template <class T>
class aabbox3d {
public:
    aabbox3d() : MinEdge(-1, -1, -1), MaxEdge(1, 1, 1) {}
    aabbox3d(const vector3d<T>& minEdge, const vector3d<T>& maxEdge)
        : MinEdge(minEdge), MaxEdge(maxEdge) {}
    void getEdges(vector3d<T>* edges) const;
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
const float DEGTORAD = 0.017453292519943295f;
template <class T> class CMatrix4 {
public:
    CMatrix4()
    {
        memset(M, 0, sizeof(M));
        M[0] = static_cast<T>(1);
        M[5] = static_cast<T>(1);
        M[10] = static_cast<T>(1);
        M[15] = static_cast<T>(1);
        definitelyIdentity = true;
    }
    vector3d<T> getRotationDegrees() const;
    void rotateVect(vector3d<T>& out, const vector3d<T>& in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10];
    }
    T M[16];
    bool definitelyIdentity;          // +0x40
};
class quaternion {
public:
    quaternion(float x, float y, float z) { set(x, y, z); }
    // Irrlicht's Euler conversion.
    void set(float x, float y, float z)
    {
        double angle;

        angle = x * 0.5;
        const double sr = sin(angle);
        const double cr = cos(angle);

        angle = y * 0.5;
        const double sp = sin(angle);
        const double cp = cos(angle);

        angle = z * 0.5;
        const double sy = sin(angle);
        const double cy = cos(angle);

        const double cpcy = cp * cy;
        const double spcy = sp * cy;
        const double cpsy = cp * sy;
        const double spsy = sp * sy;

        X = static_cast<float>(sr * cpcy - cr * spsy);
        Y = static_cast<float>(cr * spcy + sr * cpsy);
        Z = static_cast<float>(cr * cpsy - sr * spcy);
        W = static_cast<float>(cr * cpcy + sr * spsy);

        normalize();
    }
    quaternion& normalize();
    vector3d<float> operator*(const vector3d<float>& v) const;
    float X, Y, Z, W;
};
template <class T> class dimension2d {
public:
    dimension2d(const T& width, const T& height) : Width(width), Height(height) {}
    T Width;
    T Height;
};
template <class T> class position2d {
public:
    position2d(T x, T y) : X(x), Y(y) {}
    T X, Y;
};
template <class T> class rect {
public:
    rect(T left, T top, T right, T bottom)
        : UpperLeftCorner(left, top), LowerRightCorner(right, bottom) {}
    position2d<T> UpperLeftCorner;
    position2d<T> LowerRightCorner;
};
}  // namespace core

namespace video {
enum E_ORIENTATION { EOO_0, EOO_1, EOO_2, EOO_3 };
enum E_MATERIAL_TYPE { EMT_SOLID = 0, EMT_TYPE_8 = 8 };
enum E_TRANSFORMATION_STATE { ETS_VIEW, ETS_WORLD };
class CFixedGLShaderManager;
class CMaterialRendererManager;
class CTextureManager;
class CMaterial;
class CMaterialVertexAttributeMap;
class CVertexAttributeMap;
class SColor;
class IVideoDriver {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void draw3DLines(const core::vector3d<float>* positions, const unsigned short* indices,
                             const SColor* colors, unsigned int indexCount,
                             unsigned int lineCount);                 // slot 8 (+0x20)
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18();
    virtual void setTransform(E_TRANSFORMATION_STATE state,
                              const core::CMatrix4<float>& matrix);   // slot 19 (+0x4c)
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void setOption(unsigned int option, bool enabled);        // slot 32 (+0x80)
    void setOrientation(E_ORIENTATION orientation);
    void setMaterial(const boost::intrusive_ptr<CMaterial>& material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap>* attributeMap);
    unsigned char unknown4[0xd8 - 4];
    CFixedGLShaderManager* shaderManager;                // +0xd8
    CMaterialRendererManager* materialRendererManager;   // +0xdc
    CTextureManager* textureManager;                     // +0xe0
};
class SColor {
public:
    SColor() {}
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : b(blue), g(green), r(red), a(alpha) {}
    unsigned char b, g, r, a;
};
class C2DDriver;
class C2DDriver {
public:
    void draw2DRectangle(SColor color, const core::rect<int>& rectangle,
                         const core::rect<int>* clip);
};
class ITexture;
}  // namespace video
class IDevice;
namespace video {
}  // namespace video

namespace scene {
enum E_SCENE_NODE_TYPE {
    ESNT_ANY = 0x5f796e61,
    ESNT_COLLADA_MESH = 0x6d656164,     // 'daem'
    ESNT_COLLADA_SKINNED = 0x73656164,  // 'daes'
    ESNT_LIGHT = 0x7468676c             // 'lght'
};
struct SListHook {
    SListHook* next;
    SListHook* prev;
};
class ISceneNode;
// The comparison takes the form !(a == b), as in boost::intrusive: with a plain
// `node != other.node` GCC copies the loop header, which retail does not have.
struct SChildIterator {
    explicit SChildIterator(SListHook* hook) : node(hook) {}
    bool operator==(const SChildIterator& other) const { return node == other.node; }
    bool operator!=(const SChildIterator& other) const { return !(*this == other); }
    SChildIterator& operator++()
    {
        node = node->next;
        return *this;
    }
    ISceneNode* operator*() const;
    SListHook* node;
};
struct SChildList {
    SChildIterator begin() { return SChildIterator(header.next); }
    SChildIterator end() { return SChildIterator(&header); }
    const SChildIterator begin() const { return SChildIterator(header.next); }
    const SChildIterator end() const { return SChildIterator(const_cast<SListHook*>(&header)); }
    int unknown0;
    SListHook header;                     // +4
};
// The scene node holds IReferenceCounted as a virtual base and its child-list
// hook at +4.
class ISceneNode : public virtual IReferenceCounted, public SListHook {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();
    virtual const char* getDebugName() const;             // slot 9 (+36)
    virtual void slot10(); virtual void slot11();
    virtual void slot12();
    virtual const core::aabbox3d<float>& getTransformedBoundingBox() const;   // slot 13 (+52)
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;   // slot 14 (+56)
    virtual void slot15();
    virtual void slot16(); virtual void slot17();
    virtual void setVisible(bool visible);                // slot 18 (+72)
    virtual void slot19(); virtual void slot20();
    virtual const char* getName() const;                  // slot 21 (+84)
    virtual void slot22();
    virtual void addChild(ISceneNode* child);             // slot 23 (+92)
    virtual void slot24(); virtual void slot25();
    virtual void remove();                                // slot 26 (+104)
    virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31(); virtual void slot32(); virtual void slot33(); virtual void slot34();
    virtual void slot35(); virtual void slot36(); virtual void slot37(); virtual void slot38();
    virtual void slot39();
    virtual const core::vector3d<float>& getPosition() const;  // slot 40 (+160)
    virtual void slot41(); virtual void slot42();
    virtual void slot43(); virtual void slot44(); virtual void slot45();
    virtual void updateAbsolutePosition(bool recursive);  // slot 46 (+184)
    virtual E_SCENE_NODE_TYPE getType() const;            // slot 47
    virtual void slot48(); virtual void slot49(); virtual void slot50(); virtual void slot51();
    virtual void slot52();
    virtual void setAutomaticCulling(int state);          // slot 53 (+212)
    core::vector3d<float> getAbsolutePosition() const;
    ISceneNode* getParent() const;
    const SChildList& getChildren() const;
    ISceneNode* getSceneNodeFromUID(const char* uid);
    void getSceneNodesFromType(E_SCENE_NODE_TYPE type,
                               std::vector<ISceneNode*, core::SAllocator<ISceneNode*, memory::EMH_DEFAULT> >& nodes);
    bool isVisible() const { return flags & 1; }
    unsigned char unknownC[0xf0 - 0xc];
    SChildList children;  // +0xf0
    unsigned char unknownFC[0x11c - 0xfc];
    unsigned int flags;   // +0x11c
};
inline ISceneNode* SChildIterator::operator*() const
{
    return static_cast<ISceneNode*>(node);
}
// The billboard keeps ISceneNode at +4 behind a primary base that brings an
// earlier virtual base, so IReferenceCounted is its second virtual base.
class IBillboardPrimaryBase {
public:
    virtual void primarySlot0();
};
class IBillboardVirtualBase {
public:
    virtual void virtualSlot0();
};
class IBillboardPrimary : public virtual IBillboardVirtualBase, public IBillboardPrimaryBase {};
class CBillboardSceneNode : public IBillboardPrimary, public ISceneNode {
public:
    CBillboardSceneNode(video::IVideoDriver* driver, int id, const core::vector3d<float>& position,
                        const core::dimension2d<float>& size, video::SColor colorTop,
                        video::SColor colorBottom);
    void setMaterial(const boost::intrusive_ptr<video::CMaterial>& material);
private:
    unsigned char storage[192];
};
typedef char BillboardSize[sizeof(CBillboardSceneNode) == 496 ? 1 : -1];
}  // namespace scene
namespace collada {
class CRootSceneNode;
class CColladaFactory {};
class CColladaDatabase {
public:
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* name,
                                             CColladaFactory* factory);
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* name,
                                             bool flag, CColladaFactory* factory);
};
class CResFactory;
class CResFileManager {
public:
    static CResFileManager* Inst;
    unsigned char unknown0[0x24];
    void* factory;                    // +0x24
};
}  // namespace collada
namespace video {
class IBuffer : public IReferenceCounted {
public:
    unsigned char unknown8[4];
    unsigned char* data;              // +0x0c
};
struct SVertexStream {
    IBuffer* buffer;                  // +0
    unsigned int offset;              // +4
    unsigned char unknown8[6];
    unsigned short stride;            // +0x0e
};
class CVertexStreams {
public:
    unsigned int getVertexCount() const { return vertexCount; }
    mutable int ReferenceCounter;     // +0
    unsigned int unknown4;
    unsigned int vertexCount;         // +8
    unsigned int unknownC;
    SVertexStream* streamsEnd;        // +0x10; the streams follow, the position stream first
    const SVertexStream* getPositionStream() const
    {
        return reinterpret_cast<const SVertexStream*>(this + 1);
    }
};
inline void intrusive_ptr_add_ref(const CVertexStreams* streams) { ++streams->ReferenceCounter; }
void intrusive_ptr_release(const CVertexStreams* streams);
}  // namespace video
}  // namespace glitch

// Out of line in retail: called, never inlined.
namespace boost {
template <> intrusive_ptr<const glitch::video::CVertexStreams>::~intrusive_ptr();
}  // namespace boost

namespace glitch {
namespace scene {
class IMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<const video::CVertexStreams> getVertexStreams() const { return vertexStreams; }
    unsigned int getVertexCount() const { return getVertexStreams()->getVertexCount(); }
    boost::intrusive_ptr<const video::CVertexStreams> vertexStreams;   // +8
    video::IBuffer* indexBuffer;      // +0x0c
    unsigned int indexOffset;         // +0x10
};

}  // namespace scene
namespace scene {
class IMesh : public IReferenceCounted {
public:
    virtual IMesh* clone() const = 0;                                               // slot 3
    virtual unsigned int getMeshBufferCount() const = 0;
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(unsigned int index) const = 0;
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index) const = 0;
    virtual void* getMaterialVertexAttributeMap(unsigned int index) const = 0;
    virtual void setMaterial(unsigned int index, const boost::intrusive_ptr<video::CMaterial>& material,
                             const boost::intrusive_ptr<video::CMaterialVertexAttributeMap>& map) = 0;  // slot 8
    virtual const core::aabbox3d<float>& getBoundingBox() const = 0;
    virtual void setBoundingBox(const core::aabbox3d<float>& box) = 0;
    virtual void* getUserProperty() const;                                          // slot 11
};
class CBatchMesh : public IMesh {
public:
    struct SCompileSegment;
    struct SSegment {
        SCompileSegment** compileSegments;   // +0
        int index;                   // +4
        unsigned char unknown8[24];
        bool active;                 // +32
    };
    explicit CBatchMesh(unsigned int segmentStride);
    virtual ~CBatchMesh();
    void quantizeComponents(bool flag0, bool flag1, video::IVideoDriver* driver);
    unsigned int getMaterialCount() const { return batchesEnd - batches; }
    virtual IMesh* clone() const;
    virtual unsigned int getMeshBufferCount() const;
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(unsigned int index) const;
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index) const;
    virtual void* getMaterialVertexAttributeMap(unsigned int index) const;
    virtual void setMaterial(unsigned int index, const boost::intrusive_ptr<video::CMaterial>& material,
                             const boost::intrusive_ptr<video::CMaterialVertexAttributeMap>& map);
    virtual const core::aabbox3d<float>& getBoundingBox() const;
    virtual void setBoundingBox(const core::aabbox3d<float>& box);
    virtual bool load(io::IReadFile* file, video::IVideoDriver* driver, io::IFileSystem* fileSystem,
                      collada::CRootSceneNode* root, collada::CColladaFactory* factory);   // slot 12
    virtual bool save(io::IWriteFile* file, video::IVideoDriver* driver, os::E_ENDIAN endian,
                      bool flag0, bool flag1) const;
    virtual void getIndexRange(unsigned int& first, unsigned int& last, const SSegment* segment) const;
    virtual void init();                                                            // slot 15
    virtual void saveSegmentExtraData(const void* data, io::IWriteFile* file, bool swap) const;
    virtual void loadSegmentExtraData(void* data, io::IReadFile* file, bool swap);  // slot 17

    // A compile segment names a batch and a segment within it.
    struct SCompileSegment {
        int batch;                   // +0
        int offset;                  // +4
    };
    struct SBatch {
        IReferenceCounted* buffer;   // +0
        unsigned char unknown4[8];
        unsigned short firstSegment; // +12
        unsigned char unknown14[6];
    };
    SSegment* getCompiledSegment(int index) const
    {
        const SCompileSegment& segment = compileSegments[index];
        return reinterpret_cast<SSegment*>(
            segments + (batches[segment.batch].firstSegment + segment.offset) * segmentStride);
    }

    char* getSegmentsEnd() const { return segmentsEnd; }

    char* segments;                  // +8
    char* segmentsEnd;               // +12
    unsigned char unknown16[4];
    SCompileSegment* compileSegments; // +20
    unsigned char unknown24[8];
    SBatch* batches;                 // +32
    SBatch* batchesEnd;              // +36
    unsigned char unknown40[72];
    int segmentStride;               // +112
    unsigned char unknown116[8];
};
template <typename T>
class CBatchMeshExt : public CBatchMesh {
public:
    explicit CBatchMeshExt(unsigned int segmentStride) : CBatchMesh(segmentStride) {}
    virtual ~CBatchMeshExt() {}
    virtual void saveSegmentExtraData(const void* data, io::IWriteFile* file,
                                      os::E_ENDIAN endian) const {}                 // slot 18
};
struct SViewFrustum;
class ICameraSceneNode {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual core::vector3d<float>& getPosition();         // slot 40
    virtual void slot41(); virtual void slot42(); virtual void slot43(); virtual void slot44();
    virtual void slot45(); virtual void slot46(); virtual void slot47(); virtual void slot48();
    virtual void slot49(); virtual void slot50(); virtual void slot51(); virtual void slot52();
    virtual void slot53(); virtual void slot54(); virtual void slot55(); virtual void slot56();
    virtual void slot57(); virtual void slot58(); virtual void slot59(); virtual void slot60();
    virtual void slot61(); virtual void slot62(); virtual void slot63(); virtual void slot64();
    virtual void slot65();
    virtual core::vector3d<float>& getTarget();           // slot 66 (+0x108)
    virtual void slot67(); virtual void slot68();
    virtual void slot69(); virtual void slot70(); virtual void slot71(); virtual void slot72();
    virtual void slot73(); virtual void slot74(); virtual void slot75(); virtual void slot76();
    virtual void setFarValue(float value);                // slot 77 (+308)
    virtual void slot78(); virtual void slot79(); virtual void slot80();
    virtual const SViewFrustum* getViewFrustum();         // slot 81
};
}  // namespace scene
}  // namespace glitch

namespace glitch {
namespace video {
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2, ESPT_COLOR = 6 };

class ITexture : public IReferenceCounted {
public:
    unsigned char unknown8[0x38];
    unsigned short id;      // +0x40
};
struct SRenderPass {
    int unknown0;
    unsigned int state;     // +4
    unsigned char unknown8[0x28];
    bool dirty;             // +0x30
};
struct STechnique {
    int unknown0;
    int unknown4;
    SRenderPass* passes;    // +8
};
enum E_SHADER_PARAMETER_VALUE_TYPE { ESPVT_TEXTURE = 12 };
enum E_SHADER_STAGE { ESS_VERTEX, ESS_FRAGMENT };
class IShader : public IReferenceCounted {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, E_SHADER_STAGE stage,
                                  unsigned short index) const;
};
struct SShaderParameterDef {
    unsigned char unknown0[4];
    unsigned short type;    // +4
};

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;
    int ReferenceCounter;   // +0
    unsigned char unknown4[0x14];
    STechnique* techniques; // +0x18
};
inline void intrusive_ptr_add_ref(CMaterialRenderer* renderer) { ++renderer->ReferenceCounter; }
void intrusive_ptr_release(CMaterialRenderer* renderer);
inline void intrusive_ptr_add_ref(CMaterial* material);
void intrusive_ptr_release(CMaterial* material);
void intrusive_ptr_release(CMaterialVertexAttributeMap* map);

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
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    getParameter(unsigned short id, unsigned int index, T& value) const;
};

namespace materialrenderermanager { struct SProperties; }
namespace renderpass {
// Two packed state words; bit meanings are provisional.
struct SRenderState {
    SRenderState();
    unsigned int state0;
    unsigned int state4;
    unsigned int unknown8[6];
};
}  // namespace renderpass
namespace material {
struct SRenderState {
    SRenderState() {}
    unsigned int unknown0;
};
}  // namespace material
}  // namespace detail

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    static boost::intrusive_ptr<CMaterial> allocate(
        const boost::intrusive_ptr<CMaterialRenderer>& renderer, const char* name,
        unsigned char flags);
    const boost::intrusive_ptr<CMaterialRenderer>& getMaterialRenderer() const { return renderer; }
    unsigned char getTechnique() const;

    int ReferenceCounter;                         // +0
    boost::intrusive_ptr<CMaterialRenderer> renderer;   // +4
};
inline void intrusive_ptr_add_ref(CMaterial* material) { ++material->ReferenceCounter; }
}  // namespace video
}  // namespace glitch

// Out of line in retail: called, never inlined.
class CCustomBatchMeshExt;
namespace boost {
template <> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
template <> intrusive_ptr<glitch::video::CMaterialRenderer>::~intrusive_ptr();
template <> intrusive_ptr<glitch::video::CMaterialVertexAttributeMap>::~intrusive_ptr();
template <> intrusive_ptr<CCustomBatchMeshExt>::~intrusive_ptr();
}  // namespace boost

// STLport view of the maps keyed by scene-node name. Their string members and
// _M_lower_bound are out of line in retail.
namespace std {
template <class T> struct char_traits;
template <class T> class allocator {
public:
    allocator() {}
    allocator(const allocator&) {}
    ~allocator() {}
};
template <class First, class Second> struct pair {
    typedef First first_type;
    pair(const First& a, const Second& b) : first(a), second(b) {}
    pair(const pair& other) : first(other.first), second(other.second) {}
    First first;
    Second second;
};
template <class T> struct less {
    bool operator()(const T& x, const T& y) const { return x < y; }
};
}  // namespace std

namespace stlp_priv {
template <class Value, class Base> struct _STLP_alloc_proxy : public Base {
    _STLP_alloc_proxy(const Base& allocator, Value value) : Base(allocator), _M_data(value) {}
    Value _M_data;
};
template <class C, class A> class _String_base {
protected:
    enum { DEFAULT_SIZE = 16 };
    _String_base(const A& allocator, unsigned int size)
        : _M_finish(_M_static_buf), _M_end_of_storage(allocator, _M_static_buf + DEFAULT_SIZE)
    {
        _M_allocate_block(size);
    }
    ~_String_base() { _M_deallocate_block(); }
    bool _M_using_static_buf() const
    {
        return _M_end_of_storage._M_data == _M_static_buf + DEFAULT_SIZE;
    }
    const C* _M_Start() const { return _M_using_static_buf() ? _M_static_buf : _M_dynamic_buf; }
    void _M_allocate_block(unsigned int size);
    void _M_deallocate_block();

    union {
        C* _M_dynamic_buf;
        C _M_static_buf[DEFAULT_SIZE];
    };
    C* _M_finish;           // +16
    _STLP_alloc_proxy<C*, A> _M_end_of_storage;   // +20
};
}  // namespace stlp_priv

namespace std {
template <class C, class Traits, class A>
class basic_string : protected stlp_priv::_String_base<C, A> {
    typedef stlp_priv::_String_base<C, A> Base;

public:
    basic_string() : Base(A(), Base::DEFAULT_SIZE) { _M_terminate_string(); }
    basic_string(const C* text, const A& allocator = A());
    basic_string(const basic_string& other);
    ~basic_string() {}
    const C* c_str() const { return this->_M_Start(); }
    bool empty() const { return this->_M_Start() == this->_M_finish; }
    basic_string& operator=(const C* text) { return _M_assign(text, text + strlen(text)); }
    basic_string& operator+=(const C* text) { return _M_append(text, text + strlen(text)); }
    basic_string& _M_append(const C* first, const C* last);

private:
    static void _M_construct_null(C* position) { *position = C(); }
    void _M_terminate_string() { _M_construct_null(this->_M_finish); }
    basic_string& _M_assign(const C* first, const C* last);
};
template <class C, class Traits, class A>
bool operator<(const basic_string<C, Traits, A>& x, const basic_string<C, Traits, A>& y);
typedef basic_string<char, char_traits<char>, allocator<char> > string;
}  // namespace std


namespace glitch {
namespace core {
namespace detail {
namespace sidedcollection { struct SValueTraits; }

template <class TValue, class TId, bool B, class TProperties, class TTraits>
class SIDedCollection {
public:
    TId getId(const char* name) const;
    static const TValue Invalid;
};

struct SSharedStringHeapEntry {
    struct SData {
        static SData* get(const char* text, bool create);
        static void release(SData* data);
        int ReferenceCounter;   // +0
    };
};
inline void intrusive_ptr_add_ref(SSharedStringHeapEntry::SData* data) { ++data->ReferenceCounter; }
inline void intrusive_ptr_release(SSharedStringHeapEntry::SData* data)
{
    if (--data->ReferenceCounter == 0)
        SSharedStringHeapEntry::SData::release(data);
}
}  // namespace detail

class SSharedString {
public:
    explicit SSharedString(const char* text)
        : data(detail::SSharedStringHeapEntry::SData::get(text, true)) {}
    boost::intrusive_ptr<detail::SSharedStringHeapEntry::SData> data;
};

// STLport 5.2 short-string layout: the inline buffer is in use while the end
// of storage is the end of the buffer.
struct RandomString {
    ~RandomString()
    {
        if (!usesStaticBuffer() && buffers.pointer)
            GlitchFree(buffers.pointer);
    }
    bool usesStaticBuffer() const { return endOfStorage == buffers.characters + 16; }
    const char* c_str() const { return usesStaticBuffer() ? buffers.characters : buffers.pointer; }
    union {
        char* pointer;
        char characters[16];
    } buffers;
    char* finish;        // +16
    char* endOfStorage;  // +20
};
RandomString randomString(int length);
}  // namespace core

namespace video {
struct SMaterialRendererEntry {
    boost::intrusive_ptr<CMaterialRenderer> value;
    int properties;
};

class CMaterialRendererManager {
public:
    typedef core::detail::SIDedCollection<boost::intrusive_ptr<CMaterialRenderer>, unsigned short,
                                          false, detail::materialrenderermanager::SProperties,
                                          core::detail::sidedcollection::SValueTraits>
        Collection;
    struct STemporaryID {
        STemporaryID() : id(0) {}
        int id;
    };

    unsigned short getId(const char* name) const
    {
        return reinterpret_cast<const Collection*>(this)->getId(name);
    }
    bool beginMaterialRenderer(const char* name, bool flag);
    unsigned short endMaterialRenderer();
    bool beginTechnique(const char* name, bool flag);
    STemporaryID endTechnique(bool flag, unsigned short id);
    bool addRenderPass(const boost::intrusive_ptr<const IShader>& shader,
                       const detail::renderpass::SRenderState& state,
                       const detail::material::SRenderState& materialState);
    STemporaryID addParameterInternal(const core::SSharedString& name, E_SHADER_PARAMETER_TYPE type,
                                      E_SHADER_PARAMETER_VALUE_TYPE valueType, unsigned int count,
                                      bool flag);
    // always_inline: retail's layout of the string release needs this call expanded before GCC
    // estimates its branches, and the unit's inline limit would expand it only afterwards.
    __attribute__((always_inline)) STemporaryID addParameter(
        const char* name, E_SHADER_PARAMETER_TYPE type, E_SHADER_PARAMETER_VALUE_TYPE valueType,
        unsigned int count, bool flag)
    {
        if (!current)
            return STemporaryID();
        return addParameterInternal(core::SSharedString(name), type, valueType, count, flag);
    }
    const SShaderParameterDef* getParameterDef(STemporaryID id) const;
    bool bindParameter(STemporaryID parameter, E_SHADER_PARAMETER_TYPE type, STemporaryID technique,
                       unsigned char pass, unsigned short shaderParameter, E_SHADER_STAGE stage);
    bool bindParameter(STemporaryID parameter, STemporaryID technique, unsigned char pass,
                       unsigned short shaderParameter, E_SHADER_STAGE stage)
    {
        const SShaderParameterDef* def = getParameterDef(parameter);
        if (!def)
            return false;
        return bindParameter(parameter, static_cast<E_SHADER_PARAMETER_TYPE>(def->type), technique,
                             pass, shaderParameter, stage);
    }

    boost::intrusive_ptr<CMaterialRenderer> getMaterialRenderer(unsigned short id) const
    {
        return id < static_cast<unsigned int>(entriesEnd - entriesBegin) ? entriesBegin[id].value
                                                                         : Collection::Invalid;
    }
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type);
    unsigned short createMaterialRenderer(E_MATERIAL_TYPE type);
    boost::intrusive_ptr<CMaterial> getMaterialInstance(unsigned short id, bool shared);
    // Material of the solid renderer, which is created on first use. The name is inferred.
    boost::intrusive_ptr<CMaterial> getSolidMaterial(bool shared)
    {
        unsigned short id = solidRendererId;
        if (id == 0xffff)
            id = createMaterialRenderer(EMT_SOLID);
        return getMaterialInstance(id, shared);
    }

    unsigned char unknown0[0x18];
    SMaterialRendererEntry* entriesBegin;   // +0x18
    SMaterialRendererEntry* entriesEnd;     // +0x1c
    unsigned char unknown20[0xc];
    unsigned short solidRendererId;         // +0x2c, 0xffff until created
    unsigned char unknown2e[0x90 - 0x2e];
    void* current;                          // +0x90, the renderer being built
};

namespace detail { namespace texturemanager { struct STextureProperties; } }
typedef std::basic_string<char, std::char_traits<char>,
                          core::SAllocator<char, memory::EMH_DEFAULT> > TextureName;
struct STextureNameNode {
    int color;
    void* links[3];
    int unknown16[2];
    TextureName name;       // +0x18
};
struct STextureEntry {
    boost::intrusive_ptr<ITexture> value;
    STextureNameNode* node;
};
class CTextureManager {
public:
    typedef core::detail::SIDedCollection<boost::intrusive_ptr<ITexture>, unsigned short, false,
                                          detail::texturemanager::STextureProperties,
                                          core::detail::sidedcollection::SValueTraits>
        Collection;
    boost::intrusive_ptr<ITexture> getTexture(const char* name, const char* path);
    const boost::intrusive_ptr<ITexture>& get(unsigned short id) const
    {
        return id < static_cast<unsigned int>(entriesEnd - entriesBegin) ? entriesBegin[id].value
                                                                         : Collection::Invalid;
    }
    // Inferred form. The test through the member pointer makes GCC 4.4 rate the null
    // result at 28 percent instead of 15, which decides where its block is placed.
    const char* getName(unsigned short id) const
    {
        if (get(id).operator boost::intrusive_ptr<ITexture>::unspecified_bool_type()) {
            const TextureName& name = entriesBegin[id].node->name;
            return name.empty() ? 0 : name.c_str();
        }
        return 0;
    }
    unsigned char unknown0[0x18];
    STextureEntry* entriesBegin;    // +0x18
    STextureEntry* entriesEnd;      // +0x1c
    unsigned char unknown20[0x54];
    unsigned int flags;             // +0x74
};

struct SFixedGLShaderVertexState {
    SFixedGLShaderVertexState() : flags(20) {}
    void setTexCoordCount(unsigned int count) { flags = (flags & ~0xff0u) | (count << 4); }
    void setColorArray(bool enabled) { flags = (flags & ~1u) | (enabled ? 1 : 0); }
    unsigned int flags;
};

struct SFixedGLShaderTexEnv {
    SFixedGLShaderTexEnv();
    unsigned char storage[16];
};

struct SFixedGLShaderFragmentState {
    SFixedGLShaderFragmentState() : flags(8) {}
    void setActiveUnitCount(unsigned char count);
    SFixedGLShaderTexEnv units[4];
    unsigned int flags;     // +64
};

class CFixedGLShaderManager {
public:
    boost::intrusive_ptr<IShader> createShader(const char* name,
                                               const SFixedGLShaderVertexState& vertexState,
                                               const SFixedGLShaderFragmentState& fragmentState);
};
}  // namespace video

namespace collada {
class CMeshSceneNode {
public:
    virtual void s0();  virtual void s1();  virtual void s2();  virtual void s3();
    virtual void s4();  virtual void s5();  virtual void s6();  virtual void s7();
    virtual void s8();  virtual void s9();  virtual void s10(); virtual void s11();
    virtual void s12(); virtual void s13(); virtual void s14(); virtual void s15();
    virtual void s16(); virtual void s17(); virtual void s18(); virtual void s19();
    virtual void s20(); virtual void s21(); virtual void s22(); virtual void s23();
    virtual void s24(); virtual void s25(); virtual void s26(); virtual void s27();
    virtual void s28(); virtual void s29(); virtual void s30(); virtual void s31();
    virtual void s32();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);   // slot 33
    virtual void s34(); virtual void s35(); virtual void s36(); virtual void s37();
    virtual void s38(); virtual void s39(); virtual void s40(); virtual void s41();
    virtual void s42(); virtual void s43(); virtual void s44(); virtual void s45();
    virtual void s46(); virtual void s47(); virtual void s48(); virtual void s49();
    virtual void s50(); virtual void s51(); virtual void s52(); virtual void s53();
    virtual void s54(); virtual void s55(); virtual void s56(); virtual void s57();
    virtual void s58(); virtual void s59(); virtual void s60(); virtual void s61();
    virtual boost::intrusive_ptr<scene::IMesh> getMesh();   // slot 62
};
}  // namespace collada

namespace scene {
class CSceneManager {
public:
    ISceneNode* getCurrentRenderedNode(void** segment, int* index) const;
    unsigned char unknown0[228];
    ISceneNode* root;                 // +228
};
struct SCompileInfo;
class ISegmentCompileCallback {
public:
    virtual ~ISegmentCompileCallback() {}
    virtual void operator()(CBatchMesh* mesh, void* segment, const SCompileInfo& info) = 0;
};
class CDummyTransformationSceneNode {
public:
    explicit CDummyTransformationSceneNode(int id);
    unsigned char storage[0x190];
};
class CLightSceneNode {
public:
    explicit CLightSceneNode(bool flag);
    unsigned char storage[0x158];
};
}  // namespace scene
}  // namespace glitch

glitch::video::IVideoDriver* GetVideoDriver();

// Shared header static; its dynamic initialisation is part of the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}


namespace std { template <class T, class A> class vector; }
typedef std::vector<glitch::scene::ISceneNode*, GameAllocator<glitch::scene::ISceneNode*> > NodeVector;

// Stand-in for the vector's IPA-CP growth clone (retail LOCAL, 0x293b74).
// Declared in local_extras; the AddRenderables call links to its retail address.
void insertSceneNodeOverflow(NodeVector* vector, glitch::scene::ISceneNode** position,
                             glitch::scene::ISceneNode* const& value);

// STLport's copy and destroy steps of vector::erase, chosen by the element type.
struct __true_type {};
struct __false_type {};
template <class T> struct __type_traits { typedef __false_type trivial; };
template <> struct __type_traits<unsigned short> { typedef __true_type trivial; };

extern "C" void* memmove(void* destination, const void* source, unsigned int size);

template <class T>
inline T* copyElements(const T* first, const T* last, T* result, const __false_type&)
{
    for (int count = last - first; count > 0; --count) {
        *result = *first;
        ++first;
        ++result;
    }
    return result;
}
template <class T>
inline T* copyElements(const T* first, const T* last, T* result, const __true_type&)
{
    unsigned int size = (const char*)last - (const char*)first;
    return size ? (T*)((char*)memmove(result, first, size) + size) : result;
}
template <class T> inline void destroyRange(T* first, T* last, const __false_type&)
{
    for (; first != last; ++first)
        first->~T();
}
template <class T> inline void destroyRange(T*, T*, const __true_type&) {}

namespace std {
struct __true_type {};
template <class T, class A>
class vector {
public:
    vector() : _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    // Library code; the static initializer takes its address.
    ~vector();
    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int index) { return _M_start[index]; }
    void clear()
    {
        if (size() != 0 && _M_start != _M_finish)
            _M_finish = _M_start;
    }
    void eraseAll()
    {
        if (_M_start != _M_finish)
            _M_finish = _M_start;
    }
    T* erase(T* first, T* last)
    {
        if (first == last)
            return first;
        T* newFinish = copyElements(last, _M_finish, first, typename __type_traits<T>::trivial());
        destroyRange(newFinish, _M_finish, typename __type_traits<T>::trivial());
        _M_finish = newFinish;
        return first;
    }
    // STLport's vector::insert of `count` equal elements. Retail has the two members it calls as clones.
    void insert(T* position, unsigned int count, const T& value)
    {
        if (count != 0) {
            if ((unsigned int)(_M_end_of_storage - _M_finish) >= count)
                _M_fill_insert_aux(position, count, value);
            else
                _M_insert_overflow_aux(position, value, count);
        }
    }
    void resize(unsigned int count, const T& value = T())
    {
        if (count < size())
            erase(_M_start + count, _M_finish);
        else
            insert(_M_finish, count - size(), value);
    }
    void _M_fill_insert_aux(T* position, unsigned int count, const T& value);
    void _M_insert_overflow_aux(T* position, const T& value, unsigned int count);
    void push_back(const T& value)
    {
        if (_M_finish != _M_end_of_storage) {
            *_M_finish = value;
            ++_M_finish;
        } else {
            _M_insert_overflow(_M_finish, value, __true_type(), 1, true);
        }
    }
    // erase() for a range that ends at _M_finish.
    void eraseTail(T* first, T* last)
    {
        if (first != last)
            _M_finish = first;
    }
    void _M_insert_overflow(T* position, const T& value, const __true_type&, unsigned int fillLength,
                            bool atEnd);
    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};
template <class T> inline const T& min(const T& a, const T& b) { return b < a ? b : a; }
template <class T> inline const T& max(const T& a, const T& b) { return a < b ? b : a; }
inline void* __copy_trivial(const void* first, const void* last, void* result)
{
    const unsigned int count = (const char*)last - (const char*)first;
    return count ? (void*)((char*)memmove(result, first, count) + count) : result;
}
template <class T, class Size>
inline T* __fill_n(T* first, Size count, const T& value)
{
    for (; count > 0; --count, ++first)
        *first = value;
    return first;
}
template <class T> struct GrowthAllocator {
    GrowthAllocator() {}
    T* allocate(unsigned int count, unsigned int& allocated)
    {
        T* result = static_cast<T*>(CustomAlloc(count * sizeof(T)));
        allocated = count;
        return result;
    }
    void deallocate(T* pointer, unsigned int) { CustomFree(pointer, 0); }
};
template <class T, class A>
void vector<T, A>::_M_insert_overflow(T* position, const T& value, const __true_type&,
                                      unsigned int fillLength, bool atEnd)
{
    const unsigned int oldSize = size();
    unsigned int length = oldSize + max(oldSize, fillLength);
    T* newStart = GrowthAllocator<T>().allocate(length, length);
    T* newFinish = static_cast<T*>(__copy_trivial(_M_start, position, newStart));
    newFinish = __fill_n(newFinish, fillLength, value);
    if (!atEnd)
        newFinish = static_cast<T*>(__copy_trivial(position, _M_finish, newFinish));
    GrowthAllocator<T>().deallocate(_M_start, _M_end_of_storage - _M_start);
    _M_start = newStart;
    _M_finish = newFinish;
    _M_end_of_storage = newStart + length;
}
template <>
inline void NodeVector::_M_insert_overflow(glitch::scene::ISceneNode** position,
                                           glitch::scene::ISceneNode* const& value, const __true_type&,
                                           unsigned int, bool)
{
    insertSceneNodeOverflow(this, position, value);
}
}  // namespace std
void GlitchFree(void* pointer);
namespace std {
template <class T, glitch::memory::E_MEMORY_HINT Hint>
class vector<T, glitch::core::SAllocator<T, Hint> > {
public:
    vector() : _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    ~vector()
    {
        if (_M_start)
            GlitchFree(_M_start);
    }
    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int index) { return _M_start[index]; }
    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};
}  // namespace std
typedef std::vector<glitch::scene::ISceneNode*,
                    glitch::core::SAllocator<glitch::scene::ISceneNode*, glitch::memory::EMH_DEFAULT> >
    SceneNodeVector;

class StateMachine;
class IEvent;
class EventManager;
class LODSceneNode;
class WorldDescriptor;
class BulletTraceManager;
class CustomSkyBoxSceneNode;
class GSMainMenu;

class IEvent {
public:
    virtual void unknown0() const;
    virtual void unknown1() const;
    virtual int getEventID() const;  // vtable +0x08
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent* event, const EventManager* manager) = 0;
};

class EventManager {
public:
    void attach(int type, IEventReceiver* receiver);
    void detach(int type, IEventReceiver* receiver);
    static EventManager* s_eventManager;
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine*) {}
    virtual void dtor(const StateMachine*) {}
    virtual void pause(const StateMachine*) {}
    virtual void resume(const StateMachine*) {}
    virtual void update(StateMachine*) {}
    virtual void draw(const StateMachine*) {}
    virtual void draw2d(const StateMachine*) {}
    virtual void sleep(const StateMachine*) {}
    virtual void wakeup(const StateMachine*) {}
    virtual bool IsKindOf(int) { return false; }
    virtual bool isDrawable() { return true; }
};

// Retail keeps the StateMachine.h string at 0x5b76dc, in the string run of the first
// translation unit that includes the header, so it is a named array in its own section
// rather than a literal of this file's string run.
static const char stateMachineHeader[] __attribute__((section(".rodata._ZL18stateMachineHeader"))) =
    "..\\..\\..\\project_vs2008/..\\sources/StateMachine/StateMachine.h";

class StateMachine {
public:
    static StateMachine* getInstance();
    double getTimeStamp() const;
    static bool s_isInMainMenu;
    template <class T> T* pushState();
    void _pushState(StateBase* state);
};

template <class T> __attribute__((noinline)) T* StateMachine::pushState()
{
    T* state = new (stateMachineHeader, 93, 1) T();
    _pushState(state);
    return state;
}

class GSMainMenu : public StateBase {
public:
    GSMainMenu();
private:
    unsigned char storage[16];  // 20 bytes with the vtable pointer
};

class GSBustedMenu : public StateBase {
public:
    GSBustedMenu();
private:
    unsigned char storage[8];   // 12 bytes with the vtable pointer
};

// Retail places these strings from 0x5b8370 to 0x5b8414 and merges "plane" with the tail of
// "clipplane" of another TU (0x5d0920). They are therefore named arrays, each in the section
// -fdata-sections would give it, rather than literals of the merged string run.
static const char pivotNodeName[] __attribute__((section(".rodata._ZL13pivotNodeName"))) = "_PIVOT";
static const char planeNodeName[] __attribute__((section(".rodata._ZL13planeNodeName"))) = "Plane";
static const char jumpNodeName[] __attribute__((section(".rodata._ZL12jumpNodeName"))) = "Jump";
static const char lowerPlaneNodeName[] __attribute__((section(".rodata._ZL18lowerPlaneNodeName"))) = "plane";
static const char lowerJumpNodeName[] __attribute__((section(".rodata._ZL17lowerJumpNodeName"))) = "jump";
static const char shadowMeshUID[] __attribute__((section(".rodata._ZL13shadowMeshUID"))) = "shadow-mesh";
static const char textureParameterName[]
    __attribute__((section(".rodata._ZL20textureParameterName"))) = "texture";
static const char cityPartsFile[] __attribute__((section(".rodata._ZL13cityPartsFile"))) =
    "./cityparts.array";
static const char phonePerformanceFile[]
    __attribute__((section(".rodata._ZL20phonePerformanceFile"))) = "./PhonePerformanceSelector.array";
static const char gs3dStuffSource[] __attribute__((section(".rodata._ZL15gs3dStuffSource"))) =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\States\\GS3DStuff.cpp";

// Node-name fragments that SCustomBatchCompileCallback::operator() tests. In retail they
// follow "Circle" and "circle" of CreateStaticBodies, so they are named arrays
// as well. The last four are merged with strings of other files.
static const char circleNodeName[]
    __attribute__((section(".rodata._ZL14circleNodeName"))) = "Circle";
static const char lowerCircleNodeName[]
    __attribute__((section(".rodata._ZL19lowerCircleNodeName"))) = "circle";
static const char lamppostName[]
    __attribute__((section(".rodata._ZL12lamppostName"))) = "lamppost_";
static const char lampostName[] __attribute__((section(".rodata._ZL11lampostName"))) = "lampost_";
static const char lightName[] __attribute__((section(".rodata._ZL9lightName"))) = "light_";
static const char neonName[] __attribute__((section(".rodata._ZL8neonName"))) = "neon_";
static const char propPrefix[] __attribute__((section(".rodata._ZL10propPrefix"))) = "prop_";
static const char upperPropName[] __attribute__((section(".rodata._ZL13upperPropName"))) = "Prop";
static const char pivotName[] __attribute__((section(".rodata._ZL9pivotName"))) = "PIVOT";
static const char lowerCoverName[]
    __attribute__((section(".rodata._ZL14lowerCoverName"))) = "cover";
static const char billboardName[]
    __attribute__((section(".rodata._ZL13billboardName"))) = "Billboard";
static const char lowerBillboardName[]
    __attribute__((section(".rodata._ZL18lowerBillboardName"))) = "billboard";
static const char lowerCappingName[]
    __attribute__((section(".rodata._ZL16lowerCappingName"))) = "capping";
static const char lowerHiddencapName[]
    __attribute__((section(".rodata._ZL18lowerHiddencapName"))) = "hiddencap";
static const char lowerColimaconName[]
    __attribute__((section(".rodata._ZL18lowerColimaconName"))) = "colimacon";
static const char lowerSwimmingName[]
    __attribute__((section(".rodata._ZL17lowerSwimmingName"))) = "swimming";
static const char cappingName[] __attribute__((section(".rodata._ZL11cappingName"))) = "Capping";
static const char hiddencapName[]
    __attribute__((section(".rodata._ZL13hiddencapName"))) = "Hiddencap";
static const char colimaconName[]
    __attribute__((section(".rodata._ZL13colimaconName"))) = "Colimacon";
static const char swimmingName[] __attribute__((section(".rodata._ZL12swimmingName"))) = "Swimming";
static const char propName[] __attribute__((section(".rodata._ZL8propName"))) = "prop";
static const char coverName[] __attribute__((section(".rodata._ZL9coverName"))) = "Cover";
static const char meshName[] __attribute__((section(".rodata._ZL8meshName"))) = "mesh";
static const char indentation[] __attribute__((section(".rodata._ZL11indentation"))) = "  ";
static const char meshSuffix[] __attribute__((section(".rodata._ZL10meshSuffix"))) = "-mesh";

class LevelObject {
public:
    virtual void unknownVirtual0();  virtual void unknownVirtual1();  virtual void unknownVirtual2();
    virtual void unknownVirtual3();  virtual void unknownVirtual4();  virtual void unknownVirtual5();
    virtual void unknownVirtual6();  virtual void unknownVirtual7();  virtual void unknownVirtual8();
    virtual void unknownVirtual9();  virtual void unknownVirtual10(); virtual void unknownVirtual11();
    virtual void unknownVirtual12(); virtual void unknownVirtual13(); virtual void unknownVirtual14();
    virtual void unknownVirtual15(); virtual void unknownVirtual16(); virtual void unknownVirtual17();
    virtual void unknownVirtual18(); virtual void unknownVirtual19(); virtual void unknownVirtual20();
    virtual void unknownVirtual21(); virtual void unknownVirtual22();
    virtual glitch::core::vector3d<float> getPosition() const;       // slot 23 (+0x5c)
    virtual void unknownVirtual24();
    virtual glitch::core::vector3d<float> getDirection();            // slot 25 (+0x64)
    virtual glitch::core::vector3d<float> getForward();              // slot 26 (+0x68)
    virtual void unknownVirtual27(); virtual void unknownVirtual28(); virtual void unknownVirtual29();
    virtual void unknownVirtual30();
    virtual struct b2Body* getBody() const;                          // slot 31 (+0x7c)
    virtual void unknownVirtual32(); virtual void unknownVirtual33();
    virtual bool isDead() const;                                     // slot 34 (+0x88)
    virtual float getSpeed() const;                                  // slot 35 (+0x8c)
    virtual void unknownVirtual36(); virtual void unknownVirtual37(); virtual void unknownVirtual38();
    virtual const glitch::core::aabbox3d<float>& getBoundingBox();   // slot 39 (+0x9c)
    virtual void update(unsigned int dt);     // slot 40 (+0xa0)
    virtual void unknownVirtual41();
    virtual void unknownVirtual42(); virtual void unknownVirtual43(); virtual void unknownVirtual44();
    virtual void unknownVirtual45(); virtual void unknownVirtual46(); virtual void unknownVirtual47();
    virtual void unknownVirtual48(); virtual void unknownVirtual49();
    virtual void debug(glitch::video::IVideoDriver* driver);  // slot 50
    virtual void unknownVirtual51();
    int getType() const { return s_type[m_typeIndex]; }
    bool isEnabled() const;
    int GetMetatype();
    bool isVisible() const { return sceneNode && sceneNode->isVisible(); }
    // Tests of m_flags. Character::hasFlag tests the movement flags instead.
    int getObjectFlags(int mask) const { return m_flags & mask; }
    bool hasObjectFlag(unsigned int mask) const { return (m_flags & mask) == mask; }
    static void freeHighlights();
    static void loadHighlights(const char* name);
    static void setup();
    static signed char s_type[];
    unsigned short m_flags;         // +4
    unsigned char unknown6[6];
    LevelObject* m_next;            // +12
    glitch::scene::ISceneNode* sceneNode;   // +16
    unsigned char unknown20[4];
    class PhysicAttributes* physics;        // +24
    void* m_owner;                  // +28, name inferred; forceDespawn needs a pointer here
    unsigned char unknown32[4];
    unsigned char m_typeIndex;      // +36
    unsigned char unknown37[43];
    int value80;                    // +80
};

class GameObjectManager {
public:
    virtual void slot0(); virtual void slot1();
    virtual void AddGameObject(LevelObject* object);    // slot 2
    static void Setup();
    LevelObject* despawn(LevelObject* object);  // returns the object after the removed one
    LevelObject* GetFirst(int list);
    void Clear();
    static bool isVehicle(const LevelObject* object);
    static bool isCharacter(const LevelObject* object);
    static bool isCop(LevelObject* object);
    static GameObjectManager* s_gom;
};

class ITimer {
public:
    virtual ~ITimer();
    virtual void unknownVirtual2();
    virtual unsigned int getTime();     // slot 3
};

class CLowResCitySceneManager { public: void setNearPlane(float value); };
class CCustomSceneManager {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21();
    // Slot 22 (+0x58). The last argument is a zeroed 12-byte temporary that has
    // no destructor.
    virtual void compileBatch(glitch::scene::ISceneNode* root, glitch::scene::ISceneNode* target, int flags,
                              glitch::scene::ISegmentCompileCallback* callback, int value,
                              const glitch::core::vector3d<float>& origin = glitch::core::vector3d<float>());
    void setLowResCity(glitch::scene::ISceneNode* node);
    CLowResCitySceneManager* getLowResCitySceneManager();
    void setOcean(glitch::scene::ISceneNode* node);
    glitch::scene::ISceneNode* root;     // +4
    unsigned char unknown8[220];
    glitch::scene::ICameraSceneNode* activeCamera;   // +228
    unsigned char unknown232[0x168];
    bool cullBatch;                      // +0x250
};

struct DeviceView {
    unsigned char unknown0[16];
    glitch::video::IVideoDriver* driver;     // +16
    glitch::video::C2DDriver* driver2d;      // +20
    unsigned char unknown24[4];
    CCustomSceneManager* sceneManager;       // +28
    ITimer* timer;                           // +32
    unsigned char unknown36[16];
    glitch::io::IFileSystem* fileSystem;     // +52
};

class CControlManager {
public:
    void init();
    bool isLocked() const;
    void unlock();
};
class Application {
public:
    static Application* GetInstance();
    void SetDrawAll(bool drawAll);
    void GetScreenDimensions(int& width, int& height) const;
    unsigned char unknown0[0x179bc];
    DeviceView* device;                      // +0x179bc
    unsigned char unknown179c0[0x24];
    CControlManager* controlManager;         // +0x179e4
    unsigned char unknown179e8[8];
    int targetFrameRate;                     // +0x179f0
};

class TouchScreenBase {
public:
    void clear();
    static TouchScreenBase* s_touchScreenBase;
};

class MenuManager {
public:
    enum eText { TEXT_9 = 9 };
    static MenuManager* getInstance();
    int getPlaylist() const;
};
class HudScreen {
public:
    void setupScreenZones();
};
class Message {
public:
    void setMessage(int text, int duration, MenuManager::eText type);
    bool isDisplayed();
};

class MiniMap {
public:
    void registerForMapTracking(LevelObject* object, bool flag);
    void setFollowedObject(LevelObject* object) { followedObject = object; }
    unsigned char unknown0[100];
    LevelObject* followedObject;  // +100
};

class CHudManager {
public:
    void show();
    void showRetro(bool visible);
    void nearCover();
    void notNearCover();
    void nearCar();
    void notNearCar();
    bool isNearShop() const;
    inline bool isAnyMessageDisplayed();
    void enable();
    void activateScreen();
    void deactivateScreen();
    static CHudManager* const s_hudManager;

    unsigned char unobserved0[144];
    HudScreen* screen;            // +144
    unsigned char unobserved148[8];
    MiniMap* miniMap;             // +156
    unsigned char unobserved160[36];
    Message* message196;          // +196
    Message* message200;          // +200
    Message* message204;          // +204
};

inline bool CHudManager::isAnyMessageDisplayed()
{
    return message200->isDisplayed() || message196->isDisplayed() || message204->isDisplayed();
}

class SoundManager {
public:
    static SoundManager* getInstance();
    void stopAllSounds(int);
    void useIPodRadio();
    void setPlaylist(int playlist);
};

class World {
public:
    static World* GetInstance();
    void AddFromDescriptor(const WorldDescriptor& descriptor, bool spawnPointsOnly);
};

class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);
protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream& source, int size);
private:
    char localBuffer[1024];
    int mode;
    char* data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char* filename, int mode);
    virtual ~ResStream();
private:
    bool unknown1053;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };
    DataStream(Stream& stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    int ReadInt();
    bool ReadBoolean();
    void Skip(int count);
    char* ReadAndAllocateString();
private:
    Stream* stream;
    bool swapBytes;
};

typedef char DataStreamStackSize[sizeof(DataStream) == 16 ? 1 : -1];
typedef char ResStreamStackSize[sizeof(ResStream) == 1056 ? 1 : -1];

struct PhonePerf {
    bool flag0; bool flag1; bool flag2; bool flag3; bool flag4;
    bool flag5; bool flag6; bool flag7; bool flag8; bool flag9;
    int value12;   // streaming radius
    int value16; int value20; unsigned int value24; int value28; int value32; int value36;
    bool flag40; bool flag41;
    void Read(DataStream& stream)
    {
        flag0 = stream.ReadBoolean();
        flag1 = stream.ReadBoolean();
        flag2 = stream.ReadBoolean();
        flag3 = stream.ReadBoolean();
        flag4 = stream.ReadBoolean();
        flag5 = stream.ReadBoolean();
        flag6 = stream.ReadBoolean();
        flag7 = stream.ReadBoolean();
        flag8 = stream.ReadBoolean();
        flag9 = stream.ReadBoolean();
        value12 = stream.ReadInt();
        value16 = stream.ReadInt();
        value20 = stream.ReadInt();
        value24 = stream.ReadInt();
        value28 = stream.ReadInt();
        value32 = stream.ReadInt();
        value36 = stream.ReadInt();
        flag40 = stream.ReadBoolean();
        flag41 = stream.ReadBoolean();
    }
};

extern PhonePerf gPhonePerf;
extern bool g_useMetro;
extern bool gUseBatching;
extern bool gPayFine;
extern int gNumPhysicIteration;
extern float gTimeAccumulator;
extern bool gDrawWaterFar;
extern bool gTweakEnableRetroEffect;
extern bool gTweakEnableShadow;
extern bool g_useLightings;
extern int b2_maxProxies;
extern int b2_maxPairs;
extern int b2_tableCapacity;
extern int b2_tableMask;

class SpawnZone {
public:
    static void PostLoadAll();
    static void GetVisibleSpawnZones(std::vector<SpawnZone*, GameAllocator<SpawnZone*> >& zones);
    void Update(int dt);
};
extern std::vector<SpawnZone*, GameAllocator<SpawnZone*> > gVisibleSpawnZones;

class CStreamTexture;
struct SSegmentExt;
typedef std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> > StreamTextureList;
class CCustomBatchGridSceneNode {
public:
    CCustomBatchGridSceneNode(const glitch::core::dimension2d<unsigned int>& cellSize,
                              unsigned int value, int id,
                              boost::intrusive_ptr<glitch::scene::CBatchMesh>& mesh);
    void buildMaterialList();
    static void CreateCollisionsList(const glitch::scene::SCompileInfo& info,
                                     glitch::scene::CBatchMesh::SSegment* segment,
                                     SSegmentExt* extension,
                                     const glitch::core::CMatrix4<float>& transform);
    void updateTexturePool(const glitch::scene::SViewFrustum* frustum,
                           glitch::core::vector3d<float>& position, float radius,
                           float safeToDelete, float maximum, StreamTextureList& poolable,
                           StreamTextureList& toStream);
    unsigned char storage[0x218];
};
class CStreamTexture {
public:
    glitch::video::ITexture* getPoolTexture();
    void setPoolMaterial(glitch::video::CMaterial* material);
    void setPoolMaterialID(int id);
    unsigned char unknown0[0x3c];
    int state;   // +0x3c, 1 when loaded
};
class CStreamTextureManager {
public:
    static CStreamTextureManager* Get();
    bool isActive() const;
    void Init();
    StreamTextureList& getPoolableTextures();
    StreamTextureList& getTexturesToStream();
    void Update(int maximum);
    void Uninit();
};
class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
    void update(int dt);
    static bool debugOn;
    static LevelObject* findObject(const char* name);
    void loadScripts();
    void loadDialogSounds();
    void loadProps();
    void showLoading();
    void hideLoading();
    void disable();
};

template <class T> void DropZ(T*& node)
{
    if (node) {
        node->remove();
        node->drop();
        node = 0;
    }
}
class CollisionMesh {
public:
    const glitch::core::aabbox3d<float>& getAABB() const;
};
class Character;
class Vehicle : public LevelObject {
public:
    bool canBeEntered(Character* character);
    glitch::scene::ISceneNode* getMesh();
    virtual void vehicle52(); virtual void vehicle53();
    virtual void vehicle54(); virtual void vehicle55(); virtual void vehicle56(); virtual void
    vehicle57(); virtual void vehicle58(); virtual void vehicle59(); virtual void vehicle60();
    virtual void vehicle61(); virtual void vehicle62(); virtual void vehicle63(); virtual void
    vehicle64(); virtual void vehicle65(); virtual void vehicle66(); virtual void vehicle67();
    virtual void vehicle68(); virtual void vehicle69();
    virtual void updatePostPhysics();         // slot 70 (+0x118)
    virtual void updatePostStep();            // slot 71 (+0x11c)
    virtual void vehicle72(); virtual void vehicle73(); virtual void vehicle74();
    virtual bool isDoorClear(bool leftDoor, struct b2Body* body);   // slot 75 (+0x12c)
    virtual void vehicle76(); virtual void vehicle77(); virtual void vehicle78();
    virtual void vehicle79(); virtual void vehicle80(); virtual void vehicle81(); virtual void
    vehicle82(); virtual void vehicle83(); virtual void vehicle84(); virtual void vehicle85();
    virtual void vehicle86(); virtual void vehicle87(); virtual void vehicle88(); virtual void
    vehicle89();
    virtual void updatePrePhysics(float dt);  // slot 90 (+0x168)
    unsigned char unknown54[0x114 - 0x54];
    LevelObject* attached;           // +0x114
    unsigned char unknown118[0x140 - 0x118];
    bool flag140;                    // +0x140
    unsigned char unknown141[0x1c9 - 0x141];
    bool exploded;                   // +0x1c9
    unsigned char unknown1ca[0x280 - 0x1ca];
    Character* driver;               // +0x280
    unsigned char unknown284[0x348 - 0x284];
    CollisionMesh collisionMesh;     // +0x348
    unsigned char unknown349[0x3a8 - 0x349];
    int enterDistance;               // +0x3a8
};
// Partial Character view: the getVehicle slot (+0x10c) and the movement
// flags word (+0x584) consumed by isInAVehicle.
class Character : public LevelObject {
public:
    virtual void c52(); virtual void c53(); virtual void c54(); virtual void c55();
    virtual void c56(); virtual void c57(); virtual void c58(); virtual void c59();
    virtual void c60(); virtual void c61(); virtual void c62(); virtual void c63();
    virtual void c64(); virtual void c65(); virtual void c66();
    virtual Vehicle* getVehicle() const;   // +0x10c
    virtual void c68();
    virtual void c69();
    virtual void c70();
    virtual void c71();
    virtual void c72();
    virtual void c73();
    virtual void c74();
    virtual void c75();
    virtual void c76();
    virtual void c77();
    virtual void c78();
    virtual void c79();
    virtual void c80();
    virtual void c81();
    virtual void c82();
    virtual void c83();
    virtual void c84();
    virtual void c85();
    virtual void c86();
    virtual void c87();
    virtual void c88();
    virtual void c89();
    virtual void c90();
    virtual class AIController* getController();   // slot 91 (+0x16c)
    static void loadAnimationFiles();
    static void loadBloodObjects(const char* puddle, const char* particle);
    static void loadWaterObjects(const char* puddle, const char* particle);
    inline bool isInAVehicle() const;
    bool isPlayer() const;
    void updateSceneNode();
    bool hasFlag(unsigned int flag) const { return (movementFlags & flag) == flag; }
    bool isFree() const { return !flag455 && !flag456; }

    unsigned char unobserved54[0x455 - 0x54];
    bool flag455;                    // +0x455, both flags are clear when the character is free
    bool flag456;
    unsigned char unobserved457[0x4a1 - 0x457];
    bool flag4a1;                    // +0x4a1
    unsigned char unobserved4a2[0x584 - 0x4a2];
    unsigned int movementFlags;      // +0x584
};

inline bool Character::isInAVehicle() const
{
    if ((movementFlags & 0x400) && getVehicle())
        return true;
    return (movementFlags & 0x2000000) && getVehicle();
}
class NPC : public Character {
};
class PlayerPrimary {
public:
    virtual void p0();  virtual void p1();  virtual void p2();  virtual void p3();
    virtual void p4();  virtual void p5();  virtual void p6();
    virtual void update(unsigned int dt);   // slot 7 (+0x1c)
    virtual void p8();  virtual void p9();  virtual void p10(); virtual void p11();
    virtual void p12(); virtual void p13(); virtual void p14(); virtual void p15();
    virtual void p16();
    virtual Vehicle* getVehicle();   // slot 17
    virtual void p18(); virtual void p19(); virtual void p20(); virtual void p21();
    virtual void p22(); virtual void p23(); virtual void p24(); virtual void p25();
    virtual void p26(); virtual void p27();
    virtual void debug(glitch::video::IVideoDriver* driver);   // slot 28 (+0x70)
    virtual void p29(); virtual void p30(); virtual void p31(); virtual void p32();
    virtual void p33(); virtual void p34();
    virtual bool inCoverRange() const;             // slot 35 (+0x8c)
    virtual class WeaponInfos& getWeaponInfos();   // slot 36 (+0x90)
};
class Player : public PlayerPrimary, public Character {
public:
    static void DeletePlayer();
    static Player* s_player;
    static Player* s_defaultPlayer;
    using PlayerPrimary::getVehicle;
    using PlayerPrimary::update;
    using PlayerPrimary::debug;
    bool isRichAsCroesus() const;
    void subCash(int amount);
    // The Character base lies behind the primary base.
    Character* character() { return reinterpret_cast<Character*>(reinterpret_cast<char*>(this) + 4); }
    const Character* character() const
    {
        return reinterpret_cast<const Character*>(reinterpret_cast<const char*>(this) + 4);
    }
    bool isDriving() const { return hasFlag(0x400) && character()->getVehicle(); }

    unsigned char unknown58c[0x669 - 0x58c];
    bool inCover;                           // +0x669
    unsigned char unknown66a[0x704 - 0x66a];
    Vehicle* stealVehicle;                  // +0x704
    LevelObject* lastUsedVehicle;           // +0x708
    unsigned char unknown70c[4];
    Vehicle* moveTarget;                    // +0x710
};
class Item : public LevelObject {
public:
    void pickup();
};
class SpawnPoint {
public:
    static glitch::core::vector3d<float> s_outterCenterCiv;
    static glitch::core::vector3d<float> s_outterCenterCar;
    static void ClearAllSpawnInstances();
    static void CreateAllSpawnInstances();
    static void UpdateSpawnCenters(unsigned int dt);
};
class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    void update(int time);
    void setup();
    void tearDown();
};
void DeinitAllInOnes();
void ClearMapTexMat();
class Behavior;
class AIController { public: void setBehavior(const Behavior* behavior); };
class BehaviorManager {
public:
    static void tearDown();
    static void setup();
    static BehaviorManager* getInstance();
    void resolveScripts();
    static const Behavior* PLAYER;
};
class CharacterSFXManager { public: static void deleteInstance(); };
class DayTime {
public:
    static void init();
    static void deinit();
    static DayTime s_dayTime;
    void update(double dt);
    char unknown0[36];
    int state;   // +36
};
class WantedLevelManager {
public:
    virtual ~WantedLevelManager();
    virtual void update(double dt);   // slot 2
    static WantedLevelManager* getInstance();
    static void CleanInstance();
    int level;                       // +4
};
// Box2D 2.0 types (Box2D, Copyright (c) 2006-2007 Erin Catto, zlib licence):
// partial Miami views.
struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void SetZero()
    {
        x = 0.0f;
        y = 0.0f;
    }
    float x, y;
};

inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b) { return b2Vec2(a.x - b.x, a.y - b.y); }
inline float b2Dot(const b2Vec2& a, const b2Vec2& b) { return a.x * b.x + a.y * b.y; }

struct b2Mat22 {
    b2Vec2 col1, col2;
};

struct b2XForm {
    b2Vec2 position;
    b2Mat22 R;
};

inline b2Vec2 b2Mul(const b2Mat22& A, const b2Vec2& v)
{
    return b2Vec2(A.col1.x * v.x + A.col2.x * v.y, A.col1.y * v.x + A.col2.y * v.y);
}

inline b2Vec2 b2MulT(const b2Mat22& A, const b2Vec2& v)
{
    return b2Vec2(b2Dot(v, A.col1), b2Dot(v, A.col2));
}

struct b2Segment {
    b2Vec2 p1, p2;
};

struct b2AABB {
    b2Vec2 lowerBound;
    b2Vec2 upperBound;
};

// Miami polygon view: four vertices at +88, their normals at +120 and the
// vertex count at +184.
class b2PolygonShape {
public:
    unsigned char unknown0[88];
    b2Vec2 m_vertices[4];
    b2Vec2 m_normals[4];
    unsigned char unknown152[32];
    int m_vertexCount;
};

enum b2ShapeType { e_unknownShape = -1, e_circleShape, e_polygonShape };

struct b2FilterData {
    unsigned short categoryBits;   // +26
    unsigned short maskBits;       // +28
    short groupIndex;              // +30
};

class b2Shape {
public:
    void* vtable;
    b2ShapeType m_type;     // +4
    b2Shape* m_next;        // +8
    struct b2Body* m_body;  // +12
    unsigned char unknown16[18];
    b2FilterData m_filter;  // +34
    unsigned char unknown40[8];
};

struct b2Body {
    b2Vec2 GetPosition() const { return m_xf.position; }
    unsigned short m_flags;
    unsigned short unknown2;
    b2XForm m_xf;           // +4
    char pad28[68];
    b2Body* m_next;         // +96
    b2Shape* m_shapeList;   // +100
    char pad104[40];
    void* m_userData;       // +144
};

// The shape definitions get placeholder key functions so that their vtables
// and inline destructors stay external.
struct b2ShapeDef {
    b2ShapeDef()
    {
        type = e_unknownShape;
        userData = 0;
        friction = 0.2f;
        restitution = 0.0f;
        density = 0.0f;
        filter.categoryBits = 0x0001;
        filter.maskBits = 0xFFFF;
        filter.groupIndex = 0;
        isSensor = false;
    }
    virtual ~b2ShapeDef() {}
    virtual void keyFunction();   // placeholder, defined elsewhere
    b2ShapeType type;      // +4
    void* userData;        // +8
    float friction;        // +12
    float restitution;     // +16
    float density;         // +20
    bool isSensor;         // +24
    b2FilterData filter;   // +26
};

struct b2CircleDef : public b2ShapeDef {
    b2CircleDef()
    {
        type = e_circleShape;
        localPosition = b2Vec2(0.0f, 0.0f);
        radius = 1.0f;
    }
    // Inferred: a second constructor for the stream operator of CollisionBodyDef. That function stores x of the
    // position first, as SetZero does; CreateStaticBodies stores y first, as the assignment of a vector does.
    // Defined behind CreateStaticBodies: declaration numbers decide the order of PHI nodes, and a body here
    // would change checkVehicleProximity and CreateStaticBodies.
    explicit b2CircleDef(float circleRadius);
    virtual void keyFunction();   // placeholder, defined elsewhere
    b2Vec2 localPosition;   // +32
    float radius;           // +40
};

struct b2PolygonDef : public b2ShapeDef {
    b2PolygonDef()
    {
        type = e_polygonShape;
        vertexCount = 0;
    }
    virtual void keyFunction();   // placeholder, defined elsewhere
    b2Vec2 vertices[4];   // +32: b2_maxPolygonVertices is 4
    int vertexCount;      // +64
};

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
};

struct b2BodyDef {
    b2BodyDef()
    {
        massData.center.SetZero();
        massData.mass = 0.0f;
        massData.I = 0.0f;
        userData = 0;
        position.SetZero();
        angle = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        isSleeping = false;
        fixedRotation = false;
        isBullet = false;
    }
    b2MassData massData;    // +0
    void* userData;         // +16
    b2Vec2 position;        // +20
    float angle;            // +28
    float linearDamping;    // +32
    float angularDamping;   // +36
    bool allowSleep;        // +40
    bool isSleeping;
    bool fixedRotation;
    bool isBullet;
};

extern int gNumSegments;
extern int g_numSavedCapping;
extern int g_numLoadedCapping;
extern int g_numCapping;

// Box2D user-data record attached to bodies. Field meanings are provisional.
class Box2DUserInfo {
public:
    Box2DUserInfo(LevelObject* owner, float a, float b, float c, float d, bool flag, void* data,
                  float e, float f);
    ~Box2DUserInfo();
    static void* Alloc();
    static void Free(void* pointer);

    static const int sNum;
    static const int sSizeOfOne;
    static const int sBufferSize;
    static int sWatermark;
    static int sOffset;
    static char sBuffer[];
    static char* sEndBuffer;

    LevelObject* owner; // +0
    float value4;       // +4
    float value8;       // +8
    float value12;      // +12
    float value16;      // +16
    bool flag;          // +20
    void* data;         // +24
    float value28;      // +28
    float value32;      // +32
};

// std::vector<b2Body*, GameAllocator<b2Body*> > storage view.
struct BodyVector;

// Stand-in for the vector's IPA-CP constructor clone (retail LOCAL, 0x2914c4).
// Declared in local_extras.
BodyVector* constructEmptyBodyVector(BodyVector* vector);

struct BodyVector {
    BodyVector() { constructEmptyBodyVector(this); }
    ~BodyVector()
    {
        if (first)
            CustomFree(first, 0);
    }
    unsigned int size() const { return last - first; }
    b2Body*& operator[](unsigned int index) { return first[index]; }
    b2Body** first; // +0
    b2Body** last;  // +4
    b2Body** limit; // +8
};

// A pooled Box2D body definition: the bodies built from it, the body
// definition, and its shape definition built in place.
struct CollisionBodyDef {
    // Retail calls the destructor out of line.
    CollisionBodyDef() : shape(0) {}
    __attribute__((noinline)) ~CollisionBodyDef()
    {
        if (bodyDef.userData) {
            static_cast<Box2DUserInfo*>(bodyDef.userData)->~Box2DUserInfo();
            bodyDef.userData = 0;
        }
        if (shape)
            shape->~b2ShapeDef();
        for (int i = 0; static_cast<unsigned int>(i) < bodies.size(); ++i) {
            if (bodies[i]) {
                Box2DUserInfo* info = static_cast<Box2DUserInfo*>(bodies[i]->m_userData);
                if (info) {
                    info->~Box2DUserInfo();
                    Box2DUserInfo::Free(info);
                }
                bodies[i]->m_userData = 0;
            }
        }
    }
    static void* Alloc();
    static void Free(void* pointer);
    static void operator delete(void* pointer) { Free(pointer); }

    static const int sNum;
    static const int sSizeOfOne;
    static const int sBufferSize;
    static int sWatermark;
    static int sOffset;
    static char sBuffer[];
    static char* sEndBuffer;

    BodyVector bodies;      // +0
    b2BodyDef bodyDef;      // +12
    b2ShapeDef* shape;      // +56
    union {
        unsigned char circleStorage[sizeof(b2CircleDef)];
        unsigned char polygonStorage[sizeof(b2PolygonDef)];
    };                      // +60
};

template <class It> class ReverseIterator {
public:
    explicit ReverseIterator(It it) : current(it) {}
    ReverseIterator& operator++()
    {
        --current;
        return *this;
    }

    It current;
};

template <class T> inline void destroyRange(ReverseIterator<T*> first, ReverseIterator<T*> last)
{
    for (; first.current != last.current; ++first) {
        T* p = first.current - 1;
        p->~T();
    }
}

template <class T> class GameVectorBase : private GameAllocator<T> {
public:
    GameVectorBase() : start(0), finish(0), endOfStorage(0) {}
    ~GameVectorBase()
    {
        if (start != 0)
            this->deallocate(start, endOfStorage - start);
    }
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }

    T* start;
    T* finish;
    T* endOfStorage;
};

template <class T> inline const T& (max)(const T& a, const T& b) { return a < b ? b : a; }

template <class T> inline T* copyConstructRange(T* first, T* last, T* result)
{
    for (int n = last - first; n > 0; --n) {
        new (result) T(*first);
        ++first;
        ++result;
    }
    return result;
}

template <class T> class GameVector : public GameVectorBase<T> {
public:
    void push_back(const T& value)
    {
        if (this->finish != this->endOfStorage) {
            new (this->finish) T(value);
            ++this->finish;
        } else {
            _M_insert_overflow_aux(this->finish, value, __false_type(), 1, true);
        }
    }
    void _M_insert_overflow_aux(T* position, const T& value, const __false_type&, unsigned int fillLength,
                                bool atEnd);
    ~GameVector()
    {
        destroyRange(ReverseIterator<T*>(this->finish), ReverseIterator<T*>(this->start));
    }
};

// Growth of a vector of elements with a copy constructor. With all its branches it is too large for the
// early inliner, so GCC expands it at its only call after estimating the branches.
template <class T>
void GameVector<T>::_M_insert_overflow_aux(T* position, const T& value, const __false_type&,
                                           unsigned int fillLength, bool atEnd)
{
    const unsigned int oldSize = this->size();
    const unsigned int length = oldSize + (max)(oldSize, fillLength);
    T* newStart = GameAllocator<T>().allocate(length);
    T* newFinish = copyConstructRange(this->start, position, newStart);
    if (fillLength == 1) {
        new (newFinish) T(value);
        ++newFinish;
    } else {
        for (unsigned int n = fillLength; n > 0; --n, ++newFinish)
            new (newFinish) T(value);
    }
    if (!atEnd)
        newFinish = copyConstructRange(position, this->finish, newFinish);
    destroyRange(ReverseIterator<T*>(this->finish), ReverseIterator<T*>(this->start));
    GameAllocator<T>().deallocate(this->start, this->endOfStorage - this->start);
    this->start = newStart;
    this->finish = newFinish;
    this->endOfStorage = newStart + length;
}

struct SCollisionVertexIndex {
    SCollisionVertexIndex()
    {
        indices[0] = 0;
        indices[1] = 0;
        indices[2] = 0;
        indices[3] = 0;
        flag = false;
    }
    ~SCollisionVertexIndex() {}
    unsigned short indices[4]; // +0
    bool flag;                 // +8
};

// One batch segment's extra data (24 bytes, pooled).
struct SSegmentExt {
    SSegmentExt();
    ~SSegmentExt();
    void AddTarget(glitch::scene::CBatchMesh::SSegment* segment);
    void Hit();
    void Restore();
    static void* Alloc();
    static void Free(void* pointer);
    static void* operator new(unsigned int) { return Alloc(); }

    static const int sNum;
    static const int sSizeOfOne;
    static const int sBufferSize;
    static int sWatermark;
    static int sOffset;
    static char sBuffer[];
    static char* sEndBuffer;

    short type;                                    // +0
    unsigned short flags;                          // +2
    CollisionBodyDef* body;                        // +4
    GameVector<SCollisionVertexIndex> indices;     // +8
    glitch::scene::CBatchMesh::SSegment* target;   // +20
};
typedef char SSegmentExtSize[sizeof(SSegmentExt) == 24 ? 1 : -1];
typedef char CollisionBodyDefSize[sizeof(CollisionBodyDef) == 128 ? 1 : -1];
typedef char Box2DUserInfoSize[sizeof(Box2DUserInfo) == 36 ? 1 : -1];

// File streams over a glitch file: byte transfers through the file's slot 3,
// swapped when the stream's flag is set.
struct WriteFileStream {
    WriteFileStream(glitch::io::IWriteFile* file, bool swap) : swap(swap), position(0), file(file) {}
    glitch::io::IWriteFile* file; // +0
    bool swap;                    // +4
    int position;                 // +8
};

struct ReadFileStream {
    ReadFileStream(glitch::io::IReadFile* file, bool swap) : file(file), position(0), swap(swap) {}
    glitch::io::IReadFile* file;  // +0
    bool swap;                    // +4
    int position;                 // +8
};

template <unsigned int Size>
struct ByteReverser;

template <>
struct ByteReverser<1> {
    static void Copy(unsigned char* target, const unsigned char* source)
    {
        target[0] = source[0];
    }
};

template <>
struct ByteReverser<2> {
    static void Copy(unsigned char* target, const unsigned char* source)
    {
        target[0] = source[1];
        target[1] = source[0];
    }
};

template <>
struct ByteReverser<4> {
    static void Copy(unsigned char* target, const unsigned char* source)
    {
        target[0] = source[3];
        target[1] = source[2];
        target[2] = source[1];
        target[3] = source[0];
    }
};

template <typename T>
inline void SwapBytes(T& value)
{
    unsigned char swapped[sizeof(T)];
    ByteReverser<sizeof(T)>::Copy(swapped, reinterpret_cast<const unsigned char*>(&value));
    value = *reinterpret_cast<T*>(swapped);
}

template <typename T>
WriteFileStream& operator<<(WriteFileStream& stream, const T& value)
{
    T data = value;
    if (stream.swap)
        SwapBytes(data);
    stream.file->write(&data, sizeof(T));
    return stream;
}

template <typename T>
ReadFileStream& operator>>(ReadFileStream& stream, T& value)
{
    stream.file->read(&value, sizeof(T));
    if (stream.swap)
        SwapBytes(value);
    return stream;
}

template <> WriteFileStream& operator<<(WriteFileStream& stream, const bool& value);
template <> ReadFileStream& operator>>(ReadFileStream& stream, bool& value);
template <> WriteFileStream& operator<<(WriteFileStream& stream, const SCollisionVertexIndex& value);
template <> ReadFileStream& operator>>(ReadFileStream& stream, SCollisionVertexIndex& value);
template <> WriteFileStream& operator<<(WriteFileStream& stream, const Box2DUserInfo& value);
template <> ReadFileStream& operator>>(ReadFileStream& stream, Box2DUserInfo& value);
template <> WriteFileStream& operator<<(WriteFileStream& stream, const CollisionBodyDef& def);
template <> ReadFileStream& operator>>(ReadFileStream& stream, CollisionBodyDef& def);
template <> WriteFileStream& operator<<(WriteFileStream& stream, const SSegmentExt& segment);
template <> ReadFileStream& operator>>(ReadFileStream& stream, SSegmentExt& segment);

extern template class glitch::scene::CBatchMeshExt<SSegmentExt*>;

// The batch mesh with per-segment extra data. Its key function is here, so
// this file emits _ZTV19CCustomBatchMeshExt.
class CCustomBatchMeshExt : public glitch::scene::CBatchMeshExt<SSegmentExt*> {
public:
    explicit CCustomBatchMeshExt(unsigned int segmentStride)
        : glitch::scene::CBatchMeshExt<SSegmentExt*>(segmentStride) {}
    virtual ~CCustomBatchMeshExt();
    virtual void saveSegmentExtraData(const void* data, glitch::io::IWriteFile* file, bool swap) const;
    virtual void loadSegmentExtraData(void* data, glitch::io::IReadFile* file, bool swap);

    GameVectorBase<SSegmentExt*> extensions;   // +0x7c
};

class CameraManager {
public:
    static void clean();
    static CameraManager* getInstance();
    const glitch::core::vector3d<float>& getPosition() const;
    void update(int dt);
    glitch::scene::ICameraSceneNode* camera;   // +0
};
struct b2World {
    unsigned char unknown0[0x19230];
    void Step(float timeStep, int iterations);
    b2Body* m_bodyList;     // +0x19230
};
class PhysicAttributes {
public:
    static void Clean();
    static void CleanWorld();
    static void LoadArrays(const char* name);
    static void InitWorld();
    static b2World* s_world;
    static float s_waterDt;
    static struct DestructibleInfo s_destructibleInfos[5];
    static void UpdateManagedBroadPhase();
    void ResetPlaneGrounds();
};
class Lock {
public:
    static void clean();
    static Lock* getInstance();
    void update();
};
class SideMissionManager {
public:
    static void clean();
    static void init();
    static void update(unsigned int dt);
};
class MetroManager {
public:
    MetroManager();
    ~MetroManager();
    void init();
    static MetroManager* getInstance();
    void updatePrePhysics();
    void updatePostPhysics();
    unsigned char storage[16];
};
struct Mission {
    void load(const char* name);
    unsigned char unknown0[32];
    bool flag32;       // +32
};
class StoryManager {
public:
    typedef Mission State;
    static StoryManager* getInstance();
    static int s_bribeTimer;
    int unknown0;
    State* state;          // +4
};
struct GSFailure {
    static int s_bustedFineTimer;
    static int s_deadFineTimer;
    static int s_fine;
};
struct DestructibleInfo {
    void update(unsigned int dt);
    unsigned char unknown0[2448];
};
class TrailMgr {
public:
    TrailMgr();
    virtual ~TrailMgr();
    bool Init(int a, int b, int c, int d, float e, float f);
    void Update();
    unsigned char storage[0x170];
};
class CCustomResFactory { public: virtual ~CCustomResFactory(); };
class EnvZoneMgr {
public:
    EnvZoneMgr();
    ~EnvZoneMgr();
    static EnvZoneMgr* Get();
    void StartAmbientSound();
    void Update(int dt, const glitch::core::vector3d<float>& position);
    unsigned char storage[0x2c];
};
class Map { public: static void FreeInstance(); };
class CarSounds { public: static void Clean(); };
class AnimationManager { public: static void deleteInstance(); };
extern glitch::scene::ISceneNode* gWaterScene;
extern glitch::scene::ISceneNode* gOceanScene;
extern glitch::scene::ISceneNode* gOceanScene2;

// The release at exit is library code; the static initializer takes its address.
namespace boost {
template <> intrusive_ptr<CCustomBatchMeshExt>::~intrusive_ptr();
}

// The types CreateMaterialRenderer builds. Named ones follow the renderer names their callers pass;
// the other names are placeholders.
enum E_CUSTOM_MATERIAL_TYPE {
    ECMT_TYPE_17 = 17,
    ECMT_TYPE_18,
    ECMT_TYPE_19,
    ECMT_UNLIT_TEXTURED_ALPHATEST_BACKFACE_CULLING,
    ECMT_TYPE_21,
    ECMT_UNLIT_NON_TEXTURED_NO_COLORMASK,
    ECMT_TYPE_23,
    ECMT_LIT_TEXTURED_BACKFACE_CULLING,
    ECMT_UNLIT_TEXTURED_BACKFACE_CULLING,
    ECMT_COUNT
};

class GS3DStuff : public StateBase, public IEventReceiver {
public:
    enum eColorType { COLOR_DIFFUSE };

    GS3DStuff();
    virtual void ctor(const StateMachine*);
    virtual ~GS3DStuff();
    virtual void dtor(const StateMachine*);
    virtual void resume(const StateMachine*);
    virtual void update(StateMachine*);
    virtual void draw(const StateMachine*);
    virtual void draw2d(const StateMachine*);
    virtual void wakeup(const StateMachine*);
    virtual bool isDrawable() { return m_drawable; }
    virtual void onEvent(const IEvent* event, const EventManager* manager);

    void SetVisibility(glitch::scene::ISceneNode* node, bool visible);
    void SetAlpha(glitch::scene::ISceneNode* node, unsigned char alpha, eColorType type);
    void SetColor(glitch::scene::ISceneNode* node, glitch::video::SColor color, eColorType type);
    void AddXRef(glitch::scene::ISceneNode* node);
    void setSkyColor(bool night);
    glitch::scene::ISceneNode* parseSceneNodeForLOD(glitch::scene::ISceneNode* node, LODSceneNode* lod);
    static void loadCityPart(const WorldDescriptor& world, glitch::scene::ISceneNode*& root);
    static void loadCityVisual(const WorldDescriptor& descriptor);
    static void loadCityGameObjects(const WorldDescriptor& descriptor, bool spawnPointsOnly);
    static int loadCityDesc(char**& names);
    static int load(int step, int& percent);
    static void loadPerformanceProfile(const char* name);
    void unload();
    static void tearDown();
    static void forceDespawn(LevelObject* object);
    static void forceDespawn(int type);
    void checkPickableProximity();
    static unsigned int CreateMaterialRenderer(const char* name, E_CUSTOM_MATERIAL_TYPE type);
    static void SetDebugDataVisible(glitch::scene::ISceneNode* node, int visible);
    static glitch::scene::ISceneNode* FindNodeByName(glitch::scene::ISceneNode* node, const char* name);
    static void CleanNode(glitch::scene::ISceneNode* node);
    static glitch::scene::ISceneNode* FindAMesh(glitch::scene::ISceneNode* node);
    static void setPerformanceType(const char* phone);
    static void streamingInit();
    static void streamingDraw2d();
    static void updateStreaming(const glitch::scene::SViewFrustum* frustum,
                                glitch::core::vector3d<float>& position);
    static void streamingUpdate(int elapsed);
    static bool IsAllStreamingDone();
    static void SetCurrentOrientation(glitch::video::E_ORIENTATION orientation);
    static glitch::scene::ISceneNode* OptimizeHierarchy(glitch::scene::ISceneNode*);
    static bool getProperty(const void* properties, const char* name, char* output);
    void debug(glitch::video::IVideoDriver* driver, int list, int type);
    void updateVisibility(unsigned int dt);
    static void AddRenderables(glitch::scene::ISceneNode* node, NodeVector& renderables,
                               glitch::scene::E_SCENE_NODE_TYPE type);
    static BulletTraceManager* GetBulletManager();
    static TrailMgr* GetTrailMgr();
    static CustomSkyBoxSceneNode* getSkyBox();
    static glitch::video::ITexture* getSkyBoxTexture();
    static int TestSegment(const b2PolygonShape& shape, const b2XForm& xf, float* lambda,
                           b2Vec2* normal, const b2Segment& segment, float maxLambda);
    static void ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial>& material,
                                      boost::intrusive_ptr<glitch::video::ITexture>& texture);
    static void ChangeMaterialType(glitch::collada::CMeshSceneNode* node, int index,
                                   unsigned int type);
    static boost::intrusive_ptr<glitch::video::CMaterial> CreateMaterial(
        const char* textureName, glitch::video::E_MATERIAL_TYPE type);
    static void flushBufferedLines();
    static void draw3DLineBuffered(const glitch::core::vector3d<float>& start,
                                   const glitch::core::vector3d<float>& end,
                                   glitch::video::SColor color);
    static void draw3DBoxBuffered(const glitch::core::aabbox3d<float>& box,
                                  glitch::video::SColor color);
    static void drawPoint(glitch::core::vector3d<float> position, float heightOffset, float size,
                          glitch::video::SColor color);
    static void drawPoint(b2Vec2 point, float size, float height, glitch::video::SColor color);
    static void drawLine(glitch::core::vector3d<float> from, glitch::core::vector3d<float> to,
                         float height, glitch::video::SColor color);
    static void drawSegment(b2Segment segment, float height, glitch::video::SColor color);
    static void draw3dAABB(const glitch::core::aabbox3d<float>& box, glitch::video::SColor color);
    static void drawAABB(const b2AABB& aabb, glitch::video::SColor color);
    static void drawShape(b2Shape* shape, glitch::video::SColor color);
    static int PrintNodeProperties(glitch::scene::ISceneNode* node, bool recursive, int depth);
    static void drawCircle(const glitch::core::vector3d<float>& center, float radius,
                           unsigned int segments, const glitch::video::SColor& color);
    static void drawBody(b2Body* body, glitch::video::SColor color);

    LevelObject* checkForDespawn(LevelObject* object);
    bool checkVehicleProximity(std::vector<Vehicle*, GameAllocator<Vehicle*> >& vehicles);

    static GameObjectManager* gom;
    static char** s_cityParts;
    static int s_cityPartsNum;
    static int s_curCityPart;
    static int s_curCityStep;
    static int s_streamingState;
    static int s_streamingTimer;
    static int s_streamingDuration;
    static int s_streamingElapsed;
    static int s_orientation;
    static unsigned int s_lastTime;
    static int s_perfConfig;
    static CCustomBatchGridSceneNode* s_batchSceneNode;
    static NodeVector lightsNodes;
    static glitch::scene::ISceneNode* sunNode;
    static glitch::scene::ISceneNode* moonNode;
    static glitch::scene::CBillboardSceneNode* sunGlow;
    static glitch::scene::CBillboardSceneNode* moonGlow;
    static glitch::scene::ISceneNode* skyBox;
    static glitch::video::ITexture* skyBoxTexture;
    static glitch::scene::ISceneNode* city;
    static boost::intrusive_ptr<CCustomBatchMeshExt> s_batchMesh;
    static glitch::scene::ISceneNode* usedLightNode;
    static glitch::scene::ISceneNode* lightNode;
    static MetroManager* m_metroMgr;
    static TrailMgr* s_TrailMgr;
    static BulletTraceManager* s_bulletManager;
    static CCustomResFactory* s_customResFactory;
    static EnvZoneMgr* m_envZoneMgr;
    static unsigned int s_dt;
    static bool s_streamingDoneAlreadyCalled;
    static bool b_isAutoOri;
    static std::vector<glitch::core::vector3d<float>, GameAllocator<glitch::core::vector3d<float> > >
        BufferedLinePositions;
    static std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > BufferedLineColor;
    static std::vector<unsigned short, GameAllocator<unsigned short> > BufferedLineIndexes;
    static std::vector<Vehicle*, GameAllocator<Vehicle*> > s_vehicles;
    static std::vector<NPC*, GameAllocator<NPC*> > s_npcs;
    static std::vector<Player*, GameAllocator<Player*> > s_players;

private:
    unsigned char unknown8[8];
    bool m_flag16;      // +16
    bool m_drawable;    // +17
    int m_value20;      // +20
};

namespace stlp_priv {
template <class Pair> struct _Select1st;
template <class T> struct _MapConstTraitsT;
template <class T> struct _MapTraitsT {
    typedef T& reference;
    typedef _MapConstTraitsT<T> _ConstTraits;
    typedef _MapTraitsT<T> _NonConstTraits;
};
template <class T> struct _MapConstTraitsT {
    typedef const T& reference;
    typedef _MapConstTraitsT<T> _ConstTraits;
    typedef _MapTraitsT<T> _NonConstTraits;
};
struct _Rb_tree_node_base {
    bool _M_color;
    _Rb_tree_node_base* _M_parent;
    _Rb_tree_node_base* _M_left;
    _Rb_tree_node_base* _M_right;
};
template <class Value> struct _Rb_tree_node : _Rb_tree_node_base {
    Value _M_value_field;   // +16
};
struct _Rb_tree_base_iterator {
    _Rb_tree_base_iterator(_Rb_tree_node_base* node) : _M_node(node) {}
    void _M_increment()
    {
        if (_M_node->_M_right != 0) {
            _M_node = _M_node->_M_right;
            while (_M_node->_M_left != 0)
                _M_node = _M_node->_M_left;
        } else {
            _Rb_tree_node_base* parent = _M_node->_M_parent;
            while (parent->_M_right == _M_node) {
                _M_node = parent;
                parent = parent->_M_parent;
            }
            if (_M_node->_M_right != parent)
                _M_node = parent;
        }
    }
    _Rb_tree_node_base* _M_node;
};
template <class Value, class Traits> struct _Rb_tree_iterator : _Rb_tree_base_iterator {
    typedef _Rb_tree_iterator<Value, typename Traits::_NonConstTraits> iterator;
    typedef _Rb_tree_iterator<Value, typename Traits::_ConstTraits> const_iterator;

    explicit _Rb_tree_iterator(_Rb_tree_node_base* node) : _Rb_tree_base_iterator(node) {}
    _Rb_tree_iterator(const iterator& other) : _Rb_tree_base_iterator(other._M_node) {}
    typename Traits::reference operator*() const
    {
        return static_cast<_Rb_tree_node<Value>*>(_M_node)->_M_value_field;
    }
    bool operator==(const_iterator other) const { return _M_node == other._M_node; }
    // As !(a == b): with a plain comparison GCC copies the loop header of PostBatchCompilationStep.
    bool operator!=(const_iterator other) const { return !(*this == other); }
    _Rb_tree_iterator& operator++()
    {
        this->_M_increment();
        return *this;
    }
};
template <class Key, class Compare, class Value, class KeyOfValue, class Traits, class Alloc>
class _Rb_tree {
public:
    _Rb_tree()
    {
        _M_header._M_parent = 0;
        _M_header._M_color = false;
        _M_header._M_left = &_M_header;
        _M_header._M_right = &_M_header;
        _M_node_count = 0;
    }
    typedef _Rb_tree_iterator<Value, Traits> iterator;
    template <class KT> iterator lower_bound(const KT& key) { return iterator(_M_lower_bound(key)); }
    iterator begin() { return iterator(_M_header._M_left); }
    iterator end() { return iterator(&_M_header); }
    iterator insert_unique(iterator position, const Value& value);
    Compare key_comp() const { return _M_key_compare; }

private:
    template <class KT> _Rb_tree_node_base* _M_lower_bound(const KT& key) const;
    _Rb_tree_node_base _M_header;
    unsigned int _M_node_count;
    Compare _M_key_compare;
};

template <class Key, class Compare, class Value, class KeyOfValue, class Traits, class Alloc>
template <class KT>
_Rb_tree_node_base* _Rb_tree<Key, Compare, Value, KeyOfValue, Traits, Alloc>::_M_lower_bound(const KT& key) const
{
    _Rb_tree_node_base* y = const_cast<_Rb_tree_node_base*>(&_M_header);
    _Rb_tree_node_base* x = _M_header._M_parent;
    while (x != 0) {
        if (!_M_key_compare(static_cast<_Rb_tree_node<Value>*>(x)->_M_value_field.first, key)) {
            y = x;
            x = x->_M_left;
        } else {
            x = x->_M_right;
        }
    }
    return y;
}
}  // namespace stlp_priv

namespace std {
template <class Key, class T, class Compare = less<Key>,
          class Alloc = allocator<pair<const Key, T> > >
class map {
public:
    typedef pair<const Key, T> value_type;
    typedef stlp_priv::_Rb_tree<Key, Compare, value_type, stlp_priv::_Select1st<value_type>,
                                stlp_priv::_MapTraitsT<value_type>, Alloc> Tree;
    typedef typename Tree::iterator iterator;

    map() {}
    // Library code; the static initializer takes its address.
    ~map();
    iterator begin() { return _M_t.begin(); }
    iterator end() { return _M_t.end(); }
    Compare key_comp() const { return _M_t.key_comp(); }
    template <class KT> iterator lower_bound(const KT& key) { return _M_t.lower_bound(key); }
    iterator insert(iterator position, const value_type& value)
    {
        return _M_t.insert_unique(position, value);
    }
    template <class KT> T& operator[](const KT& key);

private:
    Tree _M_t;
};

template <class Key, class T, class Compare, class Alloc>
template <class KT>
T& map<Key, T, Compare, Alloc>::operator[](const KT& key)
{
    iterator it = lower_bound(key);
    if (it == end() || key_comp()(key, (*it).first))
        it = insert(it, value_type(key, T()));
    return (*it).second;
}
}  // namespace std

// Emitted elsewhere; only the lookup with a string key is inlined here.
extern template stlp_priv::_Rb_tree_node_base* std::map<std::string, unsigned int>::Tree::_M_lower_bound(const char* const&) const;
extern template stlp_priv::_Rb_tree_node_base* std::map<std::string, std::string>::Tree::_M_lower_bound(const char* const&) const;
extern std::map<std::string, unsigned int> g_neonNameMap;
extern std::map<std::string, std::string> g_neonSourceTarget;

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};
}  // namespace glf

namespace std {
// A deque iterator; a node holds 32 pointers.
template <class T>
struct _Deque_iterator {
    _Deque_iterator(const _Deque_iterator& other)
        : cur(other.cur), first(other.first), last(other.last), node(other.node) {}
    int operator-(const _Deque_iterator& other) const
    {
        return 32 * (node - other.node - 1) + (cur - first) + (other.last - other.cur);
    }

    T* cur;    // +0
    T* first;  // +4
    T* last;   // +8
    T** node;  // +12
};

template <class T, class A = allocator<T> > class deque {
public:
    unsigned int size() const
    {
        const _Deque_iterator<T> first = start;
        return finish - first;
    }

private:
    _Deque_iterator<T> start;   // +0
    _Deque_iterator<T> finish;  // +16
};

template <class T, class C = deque<T> > class queue {
public:
    unsigned int size() const { return c.size(); }

private:
    C c;
};
}  // namespace std

extern glf::Mutex gMutexCreateCollision;
extern std::queue<void*> gCollisionSegmentHandles;

// Classes with a key function in this file, defined in reverse retail vtable
// order (CCustomBatchMeshExt, GS3DStuff, then this one): GCC emits their
// vtables into .data.rel.ro in reverse order of definition.
// operator() is the key function of _ZTV27SCustomBatchCompileCallback.
// Inferred: the return type of CreateStaticBodies is a class other than CollisionBodyDef, because retail keeps the
// returned pointer in a register of its own. Its real name is not known.
struct StaticBodyDef;
struct SCustomBatchCompileCallback : public glitch::scene::ISegmentCompileCallback {
    SCustomBatchCompileCallback(glitch::scene::CSceneManager* manager);
    virtual ~SCustomBatchCompileCallback() {}
    virtual void operator()(glitch::scene::CBatchMesh* mesh, void* segment,
                            const glitch::scene::SCompileInfo& info);
    StaticBodyDef* CreateStaticBodies(glitch::scene::ISceneNode* node, void* data);

    glitch::scene::CSceneManager* m_manager; // +4
};
GS3DStuff::GS3DStuff()
    : m_flag16(false), m_drawable(false), m_value20(0)
{
}

void GS3DStuff::forceDespawn(LevelObject* object)
{
    gom->despawn(object);
}

// Despawns every object of the type that is not in use by the player. The despawned flag stays
// separate from the object: retail reloads m_next through a merged copy of it.
void GS3DStuff::forceDespawn(int type)
{
    LevelObject* object = gom->GetFirst(0);
    Player* player = Player::s_player;
    while (object) {
        bool despawned = false;
        if (type == object->getType()
            && (object->m_owner ? (object->m_flags & 0x800) : (object->m_flags & 0x890))) {
            if (object != player->moveTarget && object != player->stealVehicle
                && object != player->lastUsedVehicle) {
                object = gom->despawn(object);
                despawned = true;
            }
        }
        if (!despawned)
            object = object->m_next;
    }
}

// The squared pickup range: 300 from a vehicle, 100 for items with flag 0x200, otherwise 200.
// A helper with several returns gives retail's operand order in the comparison below.
static inline float getPickupRangeSQ(const LevelObject* object)
{
    if (Player::s_player->isInAVehicle())
        return 300.0f * 300.0f;
    if (object->m_flags & 0x200)
        return 100.0f * 100.0f;
    return 200.0f * 200.0f;
}

// Picks up every item (class 24) within reach of the player.
void GS3DStuff::checkPickableProximity()
{
    LevelObject* object = GameObjectManager::s_gom->GetFirst(0);
    while (object) {
        LevelObject* next = object->m_next;
        if (object->getType() == 24) {
            const float heightOffset = (object->m_flags & 0x200) ? 75.0f : 0.0f;
            const float rangeSquared = getPickupRangeSQ(object);
            const glitch::core::vector3d<float> playerPosition = Player::s_player->getPosition();
            // A reference to the temporary, not a copy: retail stores y before it loads Z.
            const glitch::core::vector3d<float>& itemPosition = object->getPosition();
            const float x = playerPosition.X - itemPosition.X;
            const float y = playerPosition.Y - itemPosition.Y;
            const float z = playerPosition.Z - (itemPosition.Z - heightOffset);
            if (x * x + y * y + z * z < rangeSquared)
                static_cast<Item*>(object)->pickup();
        }
        object = next;
    }
}

static inline bool isWithinRange(const glitch::core::vector3d<float>& offset, float range)
{
    return range > __builtin_fabsf(offset.X) && range > __builtin_fabsf(offset.Y)
        && range > __builtin_fabsf(offset.Z);
}

// Forgets the vehicle in reach and tells the HUD whether the player can enter the one it already wants.
// The helper is inferred: retail holds this code inside checkVehicleProximity.
static inline __attribute__((always_inline)) void refreshNearCar()
{
    Player::s_player->stealVehicle = 0;
    Vehicle* car = Player::s_player->stealVehicle;
    if (!car)
        car = Player::s_player->moveTarget;
    if (car && car->canBeEntered(Player::s_player->character()) && Player::s_player->isFree()
        && !ScriptManager::getInstance()->isInCinematic())
        CHudManager::s_hudManager->nearCar();
    else
        CHudManager::s_hudManager->notNearCar();
}

// Finds the nearest slow vehicle with a free door in reach of the player, records it as the
// vehicle to steal and updates the near-cover and near-car hints of the HUD.
bool GS3DStuff::checkVehicleProximity(std::vector<Vehicle*, GameAllocator<Vehicle*> >& vehicles)
{
    if (Player::s_player->inCoverRange() && !Player::s_player->inCover
        && Player::s_player->isFree())
        CHudManager::s_hudManager->nearCover();
    else
        CHudManager::s_hudManager->notNearCover();

    glitch::core::vector3d<float> playerPosition = Player::s_player->getPosition();
    glitch::core::vector3d<float> nearestOffset;
    Vehicle* nearest = 0;
    for (int i = 0; vehicles.size() > static_cast<unsigned int>(i); ++i) {
        glitch::core::vector3d<float> offset = vehicles[i]->getPosition() - playerPosition;
        Vehicle* vehicle = vehicles[i];
        const float range = vehicle->enterDistance;
        if (!isWithinRange(offset, range))
            continue;
        // Nested, not `continue`: this decides which block keeps the frequency of the joined test.
        if (!nearest || offset.getLengthSQ() < nearestOffset.getLengthSQ()) {
            if ((vehicle->isDoorClear(true, Player::s_player->getBody())
                    || vehicles[i]->isDoorClear(false, Player::s_player->getBody()))
                && vehicles[i]->getSpeed() < 30.0f) {
                nearest = vehicles[i];
                nearestOffset = offset;
            }
        }
    }

    if (nearest && nearest->canBeEntered(Player::s_player) && Player::s_player->isFree()
        && !CHudManager::s_hudManager->isNearShop()) {
        CHudManager::s_hudManager->nearCar();
        Player::s_player->stealVehicle = nearest;
        return true;
    }

    refreshNearCar();
    return false;
}

void GS3DStuff::draw2d(const StateMachine*)
{
    if (s_streamingState)
        streamingDraw2d();
}

void GS3DStuff::ctor(const StateMachine*)
{
    CHudManager::s_hudManager->show();
    TouchScreenBase::s_touchScreenBase->clear();
    StateMachine::getInstance()->pushState<GSMainMenu>();
}

void GS3DStuff::streamingInit()
{
    s_streamingState = 3;
    s_streamingTimer = 0;
    s_streamingDuration = 500;
}

GS3DStuff::~GS3DStuff()
{
    EventManager::s_eventManager->detach(4, this);
}

// Only the child walk is left of the debug-data update.
void GS3DStuff::SetDebugDataVisible(glitch::scene::ISceneNode* node, int visible)
{
    for (glitch::scene::SChildIterator it = node->children.begin(); it != node->children.end(); ++it)
        SetDebugDataVisible(*it, visible);
}

void GS3DStuff::SetVisibility(glitch::scene::ISceneNode*, bool) {}

void GS3DStuff::SetAlpha(glitch::scene::ISceneNode*, unsigned char, eColorType) {}

void GS3DStuff::SetColor(glitch::scene::ISceneNode*, glitch::video::SColor, eColorType) {}

void GS3DStuff::AddXRef(glitch::scene::ISceneNode*) {}

void GS3DStuff::setSkyColor(bool) {}

glitch::scene::ISceneNode* GS3DStuff::parseSceneNodeForLOD(glitch::scene::ISceneNode* node, LODSceneNode*)
{
    return node;
}

void GS3DStuff::loadCityPart(const WorldDescriptor&, glitch::scene::ISceneNode*&)
{
    Application::GetInstance();
}

void GS3DStuff::dtor(const StateMachine*)
{
    tearDown();
}

void GS3DStuff::unload()
{
    SoundManager::getInstance()->stopAllSounds(0);
}

// Despawns a spawned object that has left its spawn circle, unless the player
// still needs it. Returns the object that follows a despawned one.
LevelObject* GS3DStuff::checkForDespawn(LevelObject* object)
{
    // Inferred from the branch layout: marked is an int, and both of these tests compare with zero.
    int marked = (object->m_flags & 0x80) != 0;
    if (!marked && object->getObjectFlags(0x810) > 0)
        marked = 1;
    if (marked > 0) {
        Player* player = Player::s_player;
        const bool cop = GameObjectManager::isCop(object);
        if (object->getType() == 8 && !object->isDead()) {
            const Character* character = static_cast<const Character*>(object);
            if (character->isInAVehicle())
                return object;
            if (cop && WantedLevelManager::getInstance()->level > 0 && character->flag4a1) {
                const glitch::core::vector3d<float> offset = player->getPosition() - object->getPosition();
                if (offset.getLength() < 15000.0f)
                    return object;
            }
        } else if (GameObjectManager::isVehicle(object)
                   && !static_cast<Vehicle*>(object)->exploded) {
            const Vehicle* vehicle = static_cast<const Vehicle*>(object);
            const Character* driver = vehicle->driver;
            if (driver) {
                if (driver->m_owner && !driver->hasObjectFlag(0x800))
                    return object;
                if (driver->hasFlag(0x10000) && driver->sceneNode
                    && (driver->sceneNode->flags & 1))
                    return object;
            }
            const int distance = static_cast<int>(
                object->getPosition().getDistanceFromSQ(Player::s_player->getPosition()));
            if (vehicle->flag140 && distance > 0 && distance < 100000000)
                return object;

            const glitch::core::vector3d<float> offset = player->getPosition() - object->getPosition();
            if (cop && vehicle->driver && offset.getLength() < 15000.0f)
                return object;
            if (object == player->moveTarget || object == player->stealVehicle
                || object == player->lastUsedVehicle)
                return object;
            if (vehicle->attached && vehicle->attached->isEnabled()) {
                const glitch::core::vector3d<float> attachedOffset =
                    vehicle->attached->getPosition() - object->getPosition();
                if (attachedOffset.getLength() < 15000.0f)
                    return object;
            }
        }

        const glitch::core::vector3d<float>& center = GameObjectManager::isVehicle(object)
            ? SpawnPoint::s_outterCenterCar : SpawnPoint::s_outterCenterCiv;
        const int distanceSquared = GameObjectManager::isVehicle(object) ? 32397042 : 9000000;
        // Inferred from the block frequencies: the type tests follow a joined value.
        bool outside = (object->m_flags & 0x1000) != 0;
        if (!outside)
            outside = object->getPosition().getDistanceFromSQ(center) >= static_cast<float>(distanceSquared);
        if (outside || object->getType() == 18 || object->getType() == 19 || object->getType() == 20)
            return gom->despawn(object);
    }
    return object;
}

void GS3DStuff::onEvent(const IEvent* event, const EventManager*)
{
    event->getEventID();
    switch (event->getEventID()) {
    case 4:
        break;
    }
}

void GS3DStuff::loadCityGameObjects(const WorldDescriptor& descriptor, bool spawnPointsOnly)
{
    World::GetInstance()->AddFromDescriptor(descriptor, spawnPointsOnly);
}

glitch::scene::ISceneNode* GS3DStuff::FindNodeByName(glitch::scene::ISceneNode* node, const char* name)
{
    if (!node)
        return 0;
    if (strstr(node->getName(), name))
        return node;
    for (glitch::scene::SChildIterator it = node->children.begin(); it != node->children.end(); ++it) {
        glitch::scene::ISceneNode* found = FindNodeByName(*it, name);
        if (found)
            return found;
    }
    return 0;
}

// Removes the pivotNodeName nodes that have no children.
void GS3DStuff::CleanNode(glitch::scene::ISceneNode* node)
{
    if (!node)
        return;
    for (glitch::scene::SChildIterator it = node->children.begin(); it != node->children.end();) {
        glitch::scene::ISceneNode* child = *it;
        ++it;
        CleanNode(child);
    }
    if (strstr(node->getDebugName(), pivotNodeName)) {
        if (node->getChildren().begin() == node->getChildren().end())
            node->remove();
    }
}

void GS3DStuff::SetCurrentOrientation(glitch::video::E_ORIENTATION orientation)
{
    s_orientation = orientation;
    Application::GetInstance()->device->driver->setOrientation(
        s_orientation == glitch::video::EOO_3 ? glitch::video::EOO_0 : glitch::video::EOO_2);
}

void GS3DStuff::wakeup(const StateMachine*)
{
    s_lastTime = Application::GetInstance()->device->timer->getTime() - 1;
    TouchScreenBase::s_touchScreenBase->clear();
}

void GS3DStuff::resume(const StateMachine*)
{
    s_lastTime = Application::GetInstance()->device->timer->getTime() - 1;
    TouchScreenBase::s_touchScreenBase->clear();
}

void GS3DStuff::streamingDraw2d()
{
    int alpha;
    switch (s_streamingState) {
    case 2:
        alpha = 255;
        goto draw;
    case 3:
        alpha = (-255 * s_streamingTimer) / s_streamingDuration + 255;
        break;
    case 1:
        alpha = (255 * s_streamingTimer) / s_streamingDuration;
        break;
    default:
        return;
    }
    if (alpha <= 0)
        return;

draw:
    Application* application = Application::GetInstance();
    glitch::IDevice* device = *reinterpret_cast<glitch::IDevice* const*>(
        reinterpret_cast<const unsigned char*>(application) + 0x179bc);
    glitch::video::C2DDriver* driver = *reinterpret_cast<glitch::video::C2DDriver* const*>(
        reinterpret_cast<const unsigned char*>(device) + 20);
    int width, height;
    application->GetScreenDimensions(width, height);
    driver->draw2DRectangle(glitch::video::SColor(alpha, 0, 0, 0),
                           glitch::core::rect<int>(0, 0, width, height), 0);
}

static inline glitch::scene::ICameraSceneNode* activeCamera()
{
    return Application::GetInstance()->device->sceneManager->activeCamera;
}

void GS3DStuff::updateStreaming(const glitch::scene::SViewFrustum* frustum,
                                glitch::core::vector3d<float>& position)
{
    static float gStreamingRadius = static_cast<float>(gPhonePerf.value12);
    static float gStreamingSafeToDelete = gStreamingRadius * 0.5f;
    s_batchSceneNode->updateTexturePool(frustum, position, gStreamingRadius, gStreamingSafeToDelete,
                                        5000.0f,
                                        CStreamTextureManager::Get()->getPoolableTextures(),
                                        CStreamTextureManager::Get()->getTexturesToStream());
}

// Returns the first collada mesh or skinned node that is not a plane or jump helper and is
// not the shadow mesh.
glitch::scene::ISceneNode* GS3DStuff::FindAMesh(glitch::scene::ISceneNode* node)
{
    node->updateAbsolutePosition(false);
    if ((node->getType() == glitch::scene::ESNT_COLLADA_MESH
         || node->getType() == glitch::scene::ESNT_COLLADA_SKINNED)
        && !strstr(node->getName(), planeNodeName) && !strstr(node->getName(), jumpNodeName)
        && !strstr(node->getName(), lowerPlaneNodeName) && !strstr(node->getName(), lowerJumpNodeName)
        && !node->getSceneNodeFromUID(shadowMeshUID))
        return node;

    for (glitch::scene::SChildIterator it = node->children.begin(); it != node->children.end(); ++it) {
        glitch::scene::ISceneNode* mesh = FindAMesh(*it);
        if (mesh && mesh != node->getSceneNodeFromUID(shadowMeshUID))
            return mesh;
    }
    return 0;
}

// The names of the two predicates are inferred.
static inline __attribute__((always_inline)) bool areStreamTexturesLoaded()
{
    StreamTextureList& textures = CStreamTextureManager::Get()->getTexturesToStream();
    for (unsigned int i = 0; i < textures.size(); ++i) {
        if (textures[i]->state != 1)
            return false;
    }
    return true;
}

static inline __attribute__((always_inline)) bool areCollisionsCreated()
{
    gMutexCreateCollision.Lock();
    if (gCollisionSegmentHandles.size() != 0) {
        gMutexCreateCollision.Unlock();
        return false;
    }
    gMutexCreateCollision.Unlock();
    return true;
}

// True when every queued texture is loaded and no collision segment is waiting.
bool GS3DStuff::IsAllStreamingDone()
{
    return areStreamTexturesLoaded() && areCollisionsCreated();
}

void GS3DStuff::streamingUpdate(int elapsed)
{
    static int frameCount;
    s_streamingTimer -= elapsed;
    switch (s_streamingState) {
    case 2:
        ++frameCount;
        if (IsAllStreamingDone()) {
            if (frameCount > 4) {
                s_streamingState = 1;
                s_streamingDuration = s_streamingTimer = 500;
                ScriptManager::getInstance()->hideLoading();
            }
        } else {
            frameCount = 0;
            const glitch::scene::SViewFrustum* frustum = activeCamera()->getViewFrustum();
            updateStreaming(frustum, activeCamera()->getPosition());
            s_streamingElapsed += elapsed;
            if (s_streamingElapsed >= 3000)
                ScriptManager::getInstance()->showLoading();
            CStreamTextureManager::Get()->Update(5000);
        }
        break;
    case 3:
        if (s_streamingTimer < 0) {
            frameCount = 0;
            s_streamingState = 2;
            s_streamingElapsed = 0;
        }
        break;
    case 1:
        if (s_streamingTimer < 0) {
            s_streamingState = 0;
            s_streamingElapsed = 0;
        }
        break;
    }
}

glitch::scene::ISceneNode* GS3DStuff::OptimizeHierarchy(glitch::scene::ISceneNode*)
{
    return 0;
}

bool GS3DStuff::getProperty(const void* properties, const char* name, char* output)
{
    if (!properties) return false;
    const char* text = *static_cast<const char* const*>(properties);
    const char* found = strstr(text, name);
    if (!found) return false;
    const char* end = strchr(found, ';');
    if (!end) {
        end = strchr(found, '\n');
        if (!end) end = text + strlen(text);
    }
    const char* value = strchr(found, '=') + 1;
    int length = end - value;
    memcpy(output, value, length);
    output[length + 1] = 0;
    return true;
}

extern bool gDebugCharacter;
extern bool gDebugPlayer;
extern bool gDebugPlayerCover;
extern bool gDebugNPCCover;
extern bool gDebugCollision;
extern bool gDebugBoundingBoxes;
extern float g_collisionFrontDistance;
extern float g_collisionUpperDistance;
void drawBox(const glitch::core::aabbox3d<float>& box);
void drawBox(const glitch::core::aabbox3d<float>& box, const glitch::video::SColor& color);

// Reproduces the retail clone of IVideoDriver::setMaterial(material, 0): set the material with
// its current technique and no attribute map.
static __attribute__((noinline)) void setDriverMaterial(
    glitch::video::IVideoDriver* driver,
    const boost::intrusive_ptr<glitch::video::CMaterial>& material)
{
    driver->setMaterial(material, material ? material->getTechnique() : 0xff, 0);
}

// Draws the queued debug lines with the solid material, then empties the three buffers.
void GS3DStuff::flushBufferedLines()
{
    glitch::video::IVideoDriver* driver = Application::GetInstance()->device->driver;
    if (BufferedLineColor.size() != 0) {
        glitch::video::CMaterialRendererManager* manager = driver->materialRendererManager;
        setDriverMaterial(driver, manager->getSolidMaterial(true));
        driver->draw3DLines(&BufferedLinePositions[0], &BufferedLineIndexes[0],
                            &BufferedLineColor[0], BufferedLineIndexes.size(),
                            BufferedLineColor.size() / 2);
    }
    BufferedLinePositions.resize(0);
    BufferedLineColor.resize(0);
    BufferedLineIndexes.resize(0);
}

void GS3DStuff::draw(const StateMachine*)
{
    using glitch::core::aabbox3d;
    using glitch::core::vector3d;
    using glitch::video::SColor;

    glitch::video::IVideoDriver* driver = 0;
    const bool debugWorld = gDebugCollision || gDebugBoundingBoxes;
    const bool debugAny =
        gDebugPlayer || gDebugCharacter || gDebugPlayerCover || gDebugNPCCover || debugWorld;
    if (debugAny) {
        driver = Application::GetInstance()->device->driver;
        glitch::video::CMaterialRendererManager* manager = driver->materialRendererManager;
        setDriverMaterial(driver, manager->getSolidMaterial(true));
        driver->setTransform(glitch::video::ETS_WORLD, glitch::core::CMatrix4<float>());
        driver->setOption(0x200, true);
    }

    if (gDebugPlayer)
        Player::s_player->debug(driver);
    if (gDebugCharacter)
        debug(driver, 0, 8);

    if (gDebugBoundingBoxes) {
        LevelObject* object = GameObjectManager::s_gom->GetFirst(0);
        if (Player::s_player->sceneNode && Player::s_player->sceneNode->isVisible()) {
            vector3d<float> position = Player::s_player->getPosition() +
                Player::s_player->getForward() * g_collisionFrontDistance +
                vector3d<float>(0.0f, 0.0f, g_collisionUpperDistance);
            {
                const vector3d<float> minEdge(position.X - 10.0f, position.Y - 10.0f,
                                              position.Z - 10.0f);
                const vector3d<float> maxEdge(position.X + 10.0f, position.Y + 10.0f,
                                              position.Z + 10.0f);
                aabbox3d<float> box(minEdge, maxEdge);
                drawBox(box);
            }

            position = Player::s_player->getPosition() +
                vector3d<float>(0.0f, 0.0f, g_collisionUpperDistance) -
                Player::s_player->getForward() * 30.0f;
            {
                const vector3d<float> minEdge(position.X - 10.0f, position.Y - 10.0f,
                                              position.Z - 10.0f);
                const vector3d<float> maxEdge(position.X + 10.0f, position.Y + 10.0f,
                                              position.Z + 10.0f);
                aabbox3d<float> box(minEdge, maxEdge);
                drawBox(box);
            }

            position = Player::s_player->getPosition();
            {
                const vector3d<float> minEdge(position.X - 10.0f, position.Y - 10.0f,
                                              position.Z - 10.0f);
                const vector3d<float> maxEdge(position.X + 10.0f, position.Y + 10.0f,
                                              position.Z + 10.0f);
                aabbox3d<float> box(minEdge, maxEdge);
                drawBox(box);
            }

            position = Player::s_player->getPosition() + vector3d<float>(0.0f, 0.0f, -100.0f);
            {
                const vector3d<float> minEdge(position.X - 10.0f, position.Y - 10.0f,
                                              position.Z - 10.0f);
                const vector3d<float> maxEdge(position.X + 10.0f, position.Y + 10.0f,
                                              position.Z + 10.0f);
                aabbox3d<float> box(minEdge, maxEdge);
                drawBox(box);
            }

            drawBox(Player::s_player->getBoundingBox());
        }
        for (; object; object = object->m_next) {
            aabbox3d<float> box;
            if (GameObjectManager::isVehicle(object)) {
                Vehicle* vehicle = reinterpret_cast<Vehicle*>(object);
                box = vehicle->collisionMesh.getAABB();
                drawBox(box, SColor(255, 0, 0, 255));
                box = vehicle->getMesh()->getTransformedBoundingBox();
            } else if (GameObjectManager::isCharacter(object)) {
                box = static_cast<Box2DUserInfo*>(object->getBody()->m_userData)
                          ->owner->getBoundingBox();
            }
            drawBox(box);
        }
    }

    if (gDebugCollision) {
        for (b2Body* body = PhysicAttributes::s_world->m_bodyList; body; body = body->m_next)
            drawBody(body, SColor(255, 0, 0, 0));

        const vector3d<float> forward = Player::s_player->getForward();
        const vector3d<float> direction = Player::s_player->getDirection();
        vector3d<float> position = Player::s_player->getPosition();
        const vector3d<float> left(position.X - 100.0f, position.Y, position.Z);
        const vector3d<float> right(position.X + 100.0f, position.Y, position.Z);
        const vector3d<float> back(position.X, position.Y - 100.0f, position.Z);
        const vector3d<float> front(position.X, position.Y + 100.0f, position.Z);
        draw3DLineBuffered(left, right, SColor(255, 0, 0, 0));
        draw3DLineBuffered(back, front, SColor(255, 0, 0, 0));
        position.Z += 200.0f;
        draw3DLineBuffered(position, position + forward * 100.0f, SColor(255, 0, 0, 255));
        draw3DLineBuffered(position, position + direction * 100.0f, SColor(255, 0, 255, 0));
    }

    if (driver)
        driver->setOption(0x200, false);
}

void GS3DStuff::debug(glitch::video::IVideoDriver* driver, int list, int type)
{
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(list); object; object = object->m_next) {
        if (object->getType() == type)
            object->debug(driver);
    }
}

int GS3DStuff::loadCityDesc(char**& names)
{
    World::GetInstance();
    ResStream buffer(cityPartsFile, 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    const int count = stream.ReadInt();
    names = static_cast<char**>(CustomAlloc(
        static_cast<unsigned int>(count) * sizeof(*names),
        gs3dStuffSource, 4185, 2));
    for (int i = 0; i < count; ++i)
        names[i] = stream.ReadAndAllocateString();
    stream.Close();
    buffer.Close();
    return count;
}

void GS3DStuff::loadPerformanceProfile(const char* name)
{
    ResStream resource(name, 1);
    DataStream stream(resource, DataStream::LittleEndian);
    stream.ReadInt();
    for (int index = 0; index < s_perfConfig; ++index)
        stream.Skip(stream.ReadInt());
    stream.ReadInt();
    gPhonePerf.Read(stream);

    appDebugLog("Gameloft", "nativeGetDeviceType returned Lower Setting Profile1");
    if (nativeGetDeviceType() == 1) {
        appDebugLog("Gameloft", "nativeGetDeviceType returned:Motorola 1");
        gPhonePerf.flag0 = false;
        gPhonePerf.flag1 = false;
        gPhonePerf.flag3 = false;
        gPhonePerf.flag4 = false;
        gPhonePerf.flag5 = false;
        gPhonePerf.flag6 = false;
        gPhonePerf.flag7 = false;
        gPhonePerf.flag8 = false;
        gPhonePerf.flag9 = false;
        gPhonePerf.flag40 = true;
        gPhonePerf.value12 = 6500;
        gPhonePerf.value16 = 14000;
        gPhonePerf.value20 = 6;
        gPhonePerf.value28 = 2;
        gPhonePerf.value32 = 2;
        gPhonePerf.value36 = 2;
    } else if (nativeGetDeviceType() == 2) {
        appDebugLog("Gameloft", "nativeGetDeviceType returned:Samsung 2");
        gPhonePerf.value12 = 10000;
        gPhonePerf.value16 = 30000;
        gPhonePerf.flag0 = false;
        gPhonePerf.flag3 = false;
        gPhonePerf.flag6 = false;
        gPhonePerf.flag5 = false;
    } else if (nativeGetDeviceType() == 3) {
        appDebugLog("Gameloft", "nativeGetDeviceType returned:HTC 3");
        gPhonePerf.flag0 = false;
        gPhonePerf.flag1 = false;
        gPhonePerf.flag2 = false;
        gPhonePerf.flag3 = false;
        gPhonePerf.flag4 = false;
        gPhonePerf.flag5 = false;
        gPhonePerf.flag6 = false;
        gPhonePerf.flag7 = false;
        gPhonePerf.flag8 = false;
        gPhonePerf.flag9 = false;
        gPhonePerf.value12 = 6000;
        gPhonePerf.value16 = 15000;
        gPhonePerf.value28 = 1;
        gPhonePerf.value32 = 1;
        gPhonePerf.value36 = 2;
        gPhonePerf.flag40 = true;
        gDrawWaterFar = false;
        gTweakEnableRetroEffect = false;
        gTweakEnableShadow = false;
        g_useLightings = false;
    } else if (nativeGetDeviceType() == 4) {
        appDebugLog("Gameloft", "nativeGetDeviceType returned:Motorola Low End 4");
        gPhonePerf.flag0 = false;
        gPhonePerf.value12 = 6000;
        gPhonePerf.flag1 = false;
        gPhonePerf.flag2 = false;
        gPhonePerf.value16 = 13000;
        gPhonePerf.value20 = 6;
        gPhonePerf.flag3 = false;
        gPhonePerf.flag4 = false;
        gPhonePerf.flag5 = false;
        gPhonePerf.flag6 = false;
        gPhonePerf.flag7 = false;
        gPhonePerf.flag8 = false;
        gPhonePerf.flag9 = false;
        gPhonePerf.value28 = 1;
        gPhonePerf.value32 = 1;
        gPhonePerf.value36 = 1;
        gPhonePerf.flag40 = true;
        gDrawWaterFar = false;
        gTweakEnableRetroEffect = false;
        gTweakEnableShadow = false;
        g_useLightings = false;
    }

    stream.Stream::Close();
    resource.BufferStream::Close();
    b2_maxProxies = 16384;
    b2_maxPairs = 131072;
    b2_tableCapacity = 131072;
    b2_tableMask = 131071;
}

void GS3DStuff::updateVisibility(unsigned int dt)
{
    gVisibleSpawnZones.clear();
    SpawnZone::GetVisibleSpawnZones(gVisibleSpawnZones);
    for (unsigned int i = 0; i < gVisibleSpawnZones.size(); ++i)
        gVisibleSpawnZones[i]->Update(dt);
}

void GS3DStuff::AddRenderables(glitch::scene::ISceneNode* node, NodeVector& renderables,
                               glitch::scene::E_SCENE_NODE_TYPE type)
{
    if (!node)
        return;

    if (node->getType() == type)
        renderables.push_back(node);
    if (type == glitch::scene::ESNT_ANY) {
        node->setVisible(true);
        renderables.push_back(node);
    }

    for (glitch::scene::SChildIterator it = node->children.begin(); it != node->children.end(); ++it)
        AddRenderables(*it, renderables, type);
}

static inline void RemoveAndDrop(glitch::scene::ISceneNode*& node)
{
    if (node) {
        node->remove();
        node->drop();
        node = 0;
    }
}

void GS3DStuff::tearDown()
{
    GameObjectManager::s_gom->Clear();
    Player::DeletePlayer();
    SpawnPoint::ClearAllSpawnInstances();
    SceneNodeManager::getInstance()->tearDown();
    DeinitAllInOnes();
    BehaviorManager::tearDown();
    CharacterSFXManager::deleteInstance();
    DayTime::deinit();
    WantedLevelManager::CleanInstance();

    for (int index = 0; static_cast<unsigned int>(index)
                        < static_cast<unsigned int>(lightsNodes._M_finish - lightsNodes._M_start);
         ++index)
        lightsNodes[index]->remove();
    lightsNodes.eraseAll();

    Application::GetInstance();
    DropZ(sunNode);
    DropZ(moonNode);
    DropZ(sunGlow);
    DropZ(moonGlow);
    RemoveAndDrop(skyBox);
    DropZ(gWaterScene);
    glitch::scene::IMesh* batchMesh = s_batchMesh.detach();
    if (batchMesh)
        batchMesh->drop();
    RemoveAndDrop(usedLightNode);
    DropZ(lightNode);
    DropZ(gOceanScene2);
    DropZ(gOceanScene);

    for (char* segment = SSegmentExt::sBuffer; segment < SSegmentExt::sBuffer + SSegmentExt::sOffset;
         segment += sizeof(SSegmentExt))
        reinterpret_cast<SSegmentExt*>(segment)->~SSegmentExt();
    SSegmentExt::sOffset = 0;
    CollisionBodyDef::sOffset = 0;
    Box2DUserInfo::sOffset = 0;

    CStreamTextureManager::Get()->Uninit();
    CameraManager::clean();
    PhysicAttributes::Clean();
    Lock::clean();
    SideMissionManager::clean();
    delete m_metroMgr;
    m_metroMgr = 0;
    PhysicAttributes::CleanWorld();
    ScriptManager::getInstance()->disable();
    delete s_TrailMgr;
    s_TrailMgr = 0;
    LevelObject::freeHighlights();
    Map::FreeInstance();
    CarSounds::Clean();
    delete s_customResFactory;
    delete m_envZoneMgr;
    m_envZoneMgr = 0;
    AnimationManager::deleteInstance();
    ClearMapTexMat();
}

BulletTraceManager* GS3DStuff::GetBulletManager()
{
    return s_bulletManager;
}

TrailMgr* GS3DStuff::GetTrailMgr()
{
    return s_TrailMgr;
}

CustomSkyBoxSceneNode* GS3DStuff::getSkyBox()
{
    return reinterpret_cast<CustomSkyBoxSceneNode*>(skyBox);
}

glitch::video::ITexture* GS3DStuff::getSkyBoxTexture()
{
    return skyBoxTexture;
}

void GS3DStuff::loadCityVisual(const WorldDescriptor& descriptor)
{
    loadCityPart(descriptor, city);
}

// ---------------------------------------------------------------------------
// Box2D user info, segment extra data and their pools.

Box2DUserInfo::Box2DUserInfo(LevelObject* owner, float a, float b, float c, float d, bool flag,
                             void* data, float e, float f)
    : owner(owner), value4(a), value8(b), value12(c), value16(d), flag(flag), data(data),
      value28(e), value32(f)
{
}

Box2DUserInfo::~Box2DUserInfo() {}

// GS3DStuff::TestSegment is the Box2D 2.0 b2PolygonShape::TestSegment clipping
// loop, taken out of the shape and returning the index of the entering edge
// (-1 for no hit) instead of a bool. Retail forms the second local point with
// the matrix column as the first b2Dot operand.
int GS3DStuff::TestSegment(const b2PolygonShape& shape, const b2XForm& xf, float* lambda,
                           b2Vec2* normal, const b2Segment& segment, float maxLambda)
{
    float lower = 0.0f, upper = maxLambda;

    b2Vec2 p1 = b2MulT(xf.R, segment.p1 - xf.position);
    b2Vec2 v2 = segment.p2 - xf.position;
    b2Vec2 p2(b2Dot(xf.R.col1, v2), b2Dot(xf.R.col2, v2));
    b2Vec2 d = p2 - p1;
    int index = -1;

    for (int i = 0; i < shape.m_vertexCount; ++i) {
        float numerator = b2Dot(shape.m_normals[i], shape.m_vertices[i] - p1);
        float denominator = b2Dot(shape.m_normals[i], d);

        if (denominator < 0.0f && numerator < lower * denominator) {
            lower = numerator / denominator;
            index = i;
        } else if (denominator > 0.0f && numerator < upper * denominator) {
            upper = numerator / denominator;
        }

        if (upper < lower)
            return -1;
    }

    if (index >= 0) {
        *lambda = lower;
        *normal = b2Mul(xf.R, shape.m_normals[index]);
        return index;
    }

    return -1;
}

SCustomBatchCompileCallback::SCustomBatchCompileCallback(glitch::scene::CSceneManager* manager)
    : m_manager(manager)
{
}

SSegmentExt::SSegmentExt() : type(0), flags(0), body(0), target(0)
{
    ++gNumSegments;
}

void SSegmentExt::AddTarget(glitch::scene::CBatchMesh::SSegment* segment)
{
    target = segment;
}

// Marks this segment and its batch-mesh twin as hit.
void SSegmentExt::Hit()
{
    flags |= 16;
    if (target) {
        target->active = false;
        boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh(reinterpret_cast<glitch::scene::CBatchMesh* const&>(GS3DStuff::s_batchMesh));
        SSegmentExt* twin = *reinterpret_cast<SSegmentExt**>(
            mesh->segments + mesh->segmentStride * target->index + 44);
        twin->flags |= 16;
    }
}

// Clears the hit mark on this segment and its batch-mesh twin; at night (day
// state 5) the target is reactivated.
void SSegmentExt::Restore()
{
    flags &= ~16;
    int state = DayTime::s_dayTime.state;
    if (target) {
        boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh(reinterpret_cast<glitch::scene::CBatchMesh* const&>(GS3DStuff::s_batchMesh));
        SSegmentExt* twin = *reinterpret_cast<SSegmentExt**>(
            mesh->segments + mesh->segmentStride * target->index + 44);
        twin->flags &= ~16;
        if (state == 5)
            target->active = true;
    }
}

// Booleans are written as 0x00/0xff and read back as nonzero tests.
template <>
ReadFileStream& operator>>(ReadFileStream& stream, bool& value)
{
    unsigned char data;
    stream.file->read(&data, 1);
    value = data != 0;
    return stream;
}

template <>
WriteFileStream& operator<<(WriteFileStream& stream, const bool& value)
{
    char data = value ? -1 : 0;
    stream.file->write(&data, 1);
    return stream;
}

template <>
WriteFileStream& operator<<(WriteFileStream& stream, const Box2DUserInfo& value)
{
    unsigned int kind = reinterpret_cast<unsigned int>(value.data);
    stream << value.value4 << value.value8 << value.value12 << value.value16 << value.flag << kind
           << value.value28 << value.value32;
    return stream;
}

template <>
ReadFileStream& operator>>(ReadFileStream& stream, Box2DUserInfo& value)
{
    unsigned int kind;
    stream >> value.value4 >> value.value8 >> value.value12 >> value.value16 >> value.flag >> kind
           >> value.value28 >> value.value32;
    value.data = reinterpret_cast<void*>(kind);
    return stream;
}

template <>
WriteFileStream& operator<<(WriteFileStream& stream, const SCollisionVertexIndex& value)
{
    stream << value.indices[0] << value.indices[1] << value.indices[2] << value.indices[3]
           << value.flag;
    return stream;
}

// Writes the body angle and position, an optional Box2DUserInfo, then an
// optional shape tagged 1 for a circle or 2 for a polygon, followed by the
// shared shape fields. The shape test must be an if/else chain: a switch
// reorders the blocks.
template <>
WriteFileStream& operator<<(WriteFileStream& stream, const CollisionBodyDef& def)
{
    stream << def.bodyDef.angle << def.bodyDef.position.x << def.bodyDef.position.y;
    bool hasUserInfo = def.bodyDef.userData != 0;
    stream << hasUserInfo;
    if (hasUserInfo)
        stream << *static_cast<Box2DUserInfo*>(def.bodyDef.userData);
    bool hasShape = def.shape != 0;
    stream << hasShape;
    if (hasShape) {
        unsigned char type = 0;
        const b2ShapeDef* shape = def.shape;
        if (shape->type == e_circleShape) {
            const b2CircleDef* circle = static_cast<const b2CircleDef*>(shape);
            type = 1;
            stream << type << circle->radius << circle->localPosition.x << circle->localPosition.y;
        } else if (shape->type == e_polygonShape) {
            const b2PolygonDef* polygon = static_cast<const b2PolygonDef*>(shape);
            type = 2;
            stream << type << polygon->vertexCount;
            for (int i = 0; i < polygon->vertexCount; ++i)
                stream << polygon->vertices[i].x << polygon->vertices[i].y;
        }
        stream << def.shape->density << def.shape->restitution << def.shape->filter.categoryBits
               << def.shape->filter.maskBits;
    }
    return stream;
}

// Serializes one batch segment: its type (types 6, 9 and 10 also bump
// g_numSavedCapping), the id of its optional target, an optional
// CollisionBodyDef and an optional list of SCollisionVertexIndex with its count
// as a short. A reference to GS3DStuff::s_batchMesh is held for the whole call.
// GCC swaps the first pair of the type test, so 9 comes first in the source;
// the body block is expected cold.
template <>
WriteFileStream& operator<<(WriteFileStream& stream, const SSegmentExt& segment)
{
    boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh(reinterpret_cast<glitch::scene::CBatchMesh* const&>(GS3DStuff::s_batchMesh));
    unsigned short type = segment.type;
    if (segment.type == 9 || segment.type == 6 || segment.type == 10)
        ++g_numSavedCapping;
    stream << type;

    unsigned int materialId = 0;
    if (segment.target)
        materialId = segment.target->index;
    stream << materialId;

    bool hasBody = segment.body != 0;
    stream << hasBody;
    if (__builtin_expect(hasBody, 0))
        stream << *segment.body;

    bool hasIndices = segment.indices.start != segment.indices.finish;
    stream << hasIndices;
    if (hasIndices) {
        unsigned short count = segment.indices.finish - segment.indices.start;
        stream << count;
        for (unsigned int i = 0; i < count; ++i)
            stream << segment.indices.start[i];
    }
    return stream;
}

void CCustomBatchMeshExt::saveSegmentExtraData(const void* data, glitch::io::IWriteFile* file,
                                               bool swap) const
{
    const SSegmentExt* segment = *static_cast<SSegmentExt* const*>(data);
    unsigned char hasSegment = segment ? 0xff : 0;
    WriteFileStream stream(file, swap);
    stream << hasSegment;
    if (hasSegment)
        stream << *segment;
}

template <>
ReadFileStream& operator>>(ReadFileStream& stream, SCollisionVertexIndex& value)
{
    stream >> value.indices[0] >> value.indices[1] >> value.indices[2] >> value.indices[3]
           >> value.flag;
    return stream;
}

template WriteFileStream& operator<< <float>(WriteFileStream&, const float&);
template WriteFileStream& operator<< <unsigned int>(WriteFileStream&, const unsigned int&);
template WriteFileStream& operator<< <int>(WriteFileStream&, const int&);
template WriteFileStream& operator<< <unsigned short>(WriteFileStream&, const unsigned short&);
template WriteFileStream& operator<< <unsigned char>(WriteFileStream&, const unsigned char&);
template ReadFileStream& operator>> <float>(ReadFileStream&, float&);
template ReadFileStream& operator>> <unsigned int>(ReadFileStream&, unsigned int&);
template ReadFileStream& operator>> <unsigned short>(ReadFileStream&, unsigned short&);

// Fixed-buffer pools: Free hands only out-of-pool pointers to CustomFree.
void SSegmentExt::Free(void* pointer)
{
    if (static_cast<char*>(pointer) < sBuffer || static_cast<char*>(pointer) >= sEndBuffer)
        CustomFree(pointer, 0);
}

void CollisionBodyDef::Free(void* pointer)
{
    if (static_cast<char*>(pointer) < sBuffer || static_cast<char*>(pointer) >= sEndBuffer)
        CustomFree(pointer, 0);
}

void Box2DUserInfo::Free(void* pointer)
{
    if (static_cast<char*>(pointer) < sBuffer || static_cast<char*>(pointer) >= sEndBuffer)
        CustomFree(pointer, 0);
}

// Frees the pooled body definition, drops the live segment count and
// destroys the 10-byte vertex index records (STLport-style reverse destroy
// loop).
SSegmentExt::~SSegmentExt()
{
    delete body;
    body = 0;
    --gNumSegments;
}

// Fixed-buffer pools: allocate from the buffer while it has room, otherwise
// fall back to CustomAlloc.
void* SSegmentExt::Alloc()
{
    ++sWatermark;
    char* p = sBuffer + sOffset;
    if (p + 24 < sEndBuffer) {
        sOffset += 24;
        return p;
    }
    return CustomAlloc(24);
}

void* CollisionBodyDef::Alloc()
{
    ++sWatermark;
    char* p = sBuffer + sOffset;
    if (p + 128 < sEndBuffer) {
        sOffset += 128;
        return p;
    }
    return CustomAlloc(128);
}

void* Box2DUserInfo::Alloc()
{
    ++sWatermark;
    char* p = sBuffer + sOffset;
    if (p + 36 < sEndBuffer) {
        sOffset += 36;
        return p;
    }
    return CustomAlloc(36);
}

// The reader for operator<<(WriteFileStream&, const CollisionBodyDef&). The
// shape is built in the definition's embedded storage; any other type keeps
// the current shape.
template <>
ReadFileStream& operator>>(ReadFileStream& stream, CollisionBodyDef& def)
{
    def.bodyDef = b2BodyDef();
    stream >> def.bodyDef.angle >> def.bodyDef.position.x >> def.bodyDef.position.y;

    bool hasUserInfo;
    stream >> hasUserInfo;
    if (hasUserInfo) {
        Box2DUserInfo* userInfo = new (Box2DUserInfo::Alloc())
            Box2DUserInfo(0, 0.0f, 0.0f, 0.0f, 0.0f, false, reinterpret_cast<void*>(-1), 0.0f, 0.0f);
        stream >> *userInfo;
        def.bodyDef.userData = userInfo;
    }

    bool hasShape;
    stream >> hasShape;
    if (hasShape) {
        unsigned char type = 0;
        stream >> type;
        if (type == 1) {
            b2CircleDef* circle = new (def.circleStorage) b2CircleDef(1.0f);
            stream >> circle->radius >> circle->localPosition.x >> circle->localPosition.y;
            def.shape = circle;
        } else if (type == 2) {
            b2PolygonDef* polygon = new (def.polygonStorage) b2PolygonDef();
            stream >> polygon->vertexCount;
            for (int i = 0; i < polygon->vertexCount; ++i)
                stream >> polygon->vertices[i].x >> polygon->vertices[i].y;
            def.shape = polygon;
        }
        stream >> def.shape->density >> def.shape->restitution >> def.shape->filter.categoryBits
               >> def.shape->filter.maskBits;
    }
    return stream;
}

// ---------------------------------------------------------------------------
// Materials.

void GS3DStuff::ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial>& material,
                                      boost::intrusive_ptr<glitch::video::ITexture>& texture)
{
    const unsigned short id = material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0);
    if (id != 0xffff)
        material->setParameter(id, 0, texture);
}

// Finds or builds the material renderer of one custom material type: a fixed-function shader, a
// render state and one technique, with a texture parameter bound for the textured types.
unsigned int GS3DStuff::CreateMaterialRenderer(const char* name, E_CUSTOM_MATERIAL_TYPE type)
{
    using namespace glitch;
    video::IVideoDriver* driver = Application::GetInstance()->device->driver;
    video::CMaterialRendererManager* manager = driver->materialRendererManager;
    unsigned int id = manager->getId(name);
    if (id != 0xffff)
        return id;

    
    video::detail::material::SRenderState materialState;
    video::SFixedGLShaderVertexState vertexState;
    vertexState.flags = ((type >= 17 && type <= 20) || type == 25 || type == 22) ? 4 : 20;
    if (type == 19)
        vertexState.flags |= 0x1000;

    video::SFixedGLShaderFragmentState fragmentState;
    fragmentState.flags = 0;
    if (type >= 19 && type <= 21) {
        fragmentState.flags = 9;
        fragmentState.setActiveUnitCount(1);
    }
    if (type == 25) {
        vertexState.setTexCoordCount(0);
        vertexState.setColorArray(true);
        fragmentState.setActiveUnitCount(1);
    } else if (type == 24) {
        vertexState.setTexCoordCount(1);
        vertexState.setColorArray(true);
        fragmentState.setActiveUnitCount(1);
    }

    boost::intrusive_ptr<video::IShader> shader = driver->shaderManager->createShader(
        core::randomString(14).c_str(), vertexState, fragmentState);

    video::detail::renderpass::SRenderState state;
    if (type == 17) {
        state.state4 &= ~0x800000u;
        state.state0 |= 0x80000000u;
        state.state0 = (state.state0 & ~0xffu) | 20;
    } else if (type == 18) {
        state.state4 = (state.state4 & ~0x60000u) | 0x20000;
        state.state4 = (state.state4 & ~0x180000u) | 0x80000;
    } else if (type == 19) {
        state.state4 &= ~0x800000u;
        state.state0 &= ~0x80000000u;
        state.state4 &= ~0x1000000u;
    } else if (type == 22) {
        state.state0 &= ~0xf000000u;
    } else if (type == 20) {
        state.state4 |= 0x200000u;
        state.state4 &= ~0x18000u;
    } else if (type == 25) {
        state.state4 |= 0x200000u;
        state.state4 &= ~0x18000u;
    }

    if (manager->beginMaterialRenderer(name, true)) {
        manager->beginTechnique(core::randomString(14).c_str(), true);
        manager->addRenderPass(shader, state, materialState);
        if (type == 19 || type == 20 || type == 25 || type == 24 || type == 21) {
            video::CMaterialRendererManager::STemporaryID parameter = manager->addParameter(
                textureParameterName, video::ESPT_TEXTURE, video::ESPVT_TEXTURE, 0xffffffffu, true);
            video::CMaterialRendererManager::STemporaryID technique = manager->endTechnique(true, 0);
            unsigned short shaderParameter =
                shader->getParameterID(video::ESPT_TEXTURE, video::ESS_VERTEX, 0);
            manager->bindParameter(parameter, technique, 0, shaderParameter, video::ESS_VERTEX);
        } else {
            manager->endTechnique(true, 0);
        }
        id = manager->endMaterialRenderer();
    } else {
        id = manager->getId(name);
    }
    return id;
}

// Gives one material slot of a collada mesh node a fresh material that uses
// another material renderer. The old material's texture is carried over when
// its renderer has a texture parameter; the new material's colour parameter
// is set to opaque white. Then it is installed in the node's mesh with no
// vertex attribute map.
void GS3DStuff::ChangeMaterialType(glitch::collada::CMeshSceneNode* node, int index,
                                   unsigned int type)
{
    glitch::video::CMaterialRendererManager* manager =
        Application::GetInstance()->device->driver->materialRendererManager;
    boost::intrusive_ptr<glitch::video::CMaterial> material =
        glitch::video::CMaterial::allocate(manager->getMaterialRenderer(type), 0, 0);

    boost::intrusive_ptr<glitch::video::ITexture> texture;
    const unsigned short textureId =
        node->getMaterial(index)->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0);
    if (textureId != 0xffff) {
        node->getMaterial(index)->getParameter(textureId, 0, texture);
        const unsigned short newTextureId =
            material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0);
        material->setParameter(newTextureId, 0, texture);
    }
    material->setParameter(material->renderer->getParameterID(glitch::video::ESPT_COLOR, 0), 0,
                           glitch::video::SColor(255, 255, 255, 255));
    node->getMesh()->setMaterial(index, material,
                                 boost::intrusive_ptr<glitch::video::CMaterialVertexAttributeMap>());
}

void makeMaterialSolid(boost::intrusive_ptr<glitch::video::CMaterial> material)
{
    glitch::video::CFixedGLShaderManager* manager =
        Application::GetInstance()->device->driver->shaderManager;
    glitch::video::SFixedGLShaderVertexState vertexState;
    glitch::video::SFixedGLShaderFragmentState fragmentState;
    fragmentState.setActiveUnitCount(1);
    boost::intrusive_ptr<glitch::video::IShader> shader =
        manager->createShader("Solid Shader #1", vertexState, fragmentState);
    boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer = material->getMaterialRenderer();
}

// Creates a material instance of the requested type and, when the named
// texture loads, binds it to the renderer's texture parameter.
boost::intrusive_ptr<glitch::video::CMaterial> GS3DStuff::CreateMaterial(
    const char* textureName, glitch::video::E_MATERIAL_TYPE type)
{
    glitch::video::IVideoDriver* driver = Application::GetInstance()->device->driver;
    boost::intrusive_ptr<glitch::video::CMaterial> material =
        driver->materialRendererManager->createMaterialInstance(type);
    boost::intrusive_ptr<glitch::video::ITexture> texture =
        driver->textureManager->getTexture(textureName, 0);
    if (texture) {
        unsigned short id = material->getMaterialRenderer()->getParameterID(
            glitch::video::ESPT_TEXTURE, 0);
        material->setParameter(id, 0, texture);
    }
    return material;
}

// Places a 2048x2048 billboard 1000 units along the direction of a sky node,
// gives it the named texture (material type 8) and attaches it under the
// scene manager's root node.
glitch::scene::CBillboardSceneNode* SunMoonSetup(glitch::scene::CSceneManager* sceneManager,
                                                 glitch::scene::ISceneNode* skyNode,
                                                 const char* texture)
{
    using namespace glitch;
    core::vector3d<float> position = skyNode->getPosition();
    position.normalize();
    position *= 1000.0f;
    video::IVideoDriver* driver = GetVideoDriver();
    scene::CBillboardSceneNode* billboard = new (gs3dStuffSource, 1296, 1) scene::CBillboardSceneNode(
        driver, 0, position, core::dimension2d<float>(2048.0f, 2048.0f),
        video::SColor(255, 255, 255, 255), video::SColor(255, 255, 255, 255));
    billboard->setAutomaticCulling(-1);
    billboard->setVisible(true);
    billboard->setMaterial(GS3DStuff::CreateMaterial(texture, video::EMT_TYPE_8));
    sceneManager->root->addChild(billboard);
    return billboard;
}

// The segments are destroyed explicitly and returned to the SSegmentExt pool.
CCustomBatchMeshExt::~CCustomBatchMeshExt()
{
    for (unsigned int i = 0; i < extensions.size(); ++i) {
        if (SSegmentExt* segment = extensions[i]) {
            segment->~SSegmentExt();
            SSegmentExt::Free(segment);
        }
    }
}

// ---------------------------------------------------------------------------
// Debug drawing.

// Stand-ins for the growth clones of the three line buffers (retail LOCAL, 0x291518,
// 0x291730 and 0x292694). The clones drop `this` and the type tag. Declared in local_extras.
void insertPositionOverflow(glitch::core::vector3d<float>* position,
                            const glitch::core::vector3d<float>& value, unsigned int count, bool atEnd);
void insertColorOverflow(glitch::video::SColor* position, const glitch::video::SColor& value,
                         unsigned int count, bool atEnd);
void insertIndexOverflow(unsigned short* position, const unsigned short& value, unsigned int count,
                         bool atEnd);

namespace std {
template <>
inline void vector<glitch::core::vector3d<float>, GameAllocator<glitch::core::vector3d<float> > >::push_back(
    const glitch::core::vector3d<float>& value)
{
    if (_M_finish != _M_end_of_storage) {
        new (_M_finish) glitch::core::vector3d<float>(value);
        ++_M_finish;
    } else {
        insertPositionOverflow(_M_finish, value, 1, true);
    }
}

template <>
inline void vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> >::push_back(
    const glitch::video::SColor& value)
{
    if (_M_finish != _M_end_of_storage) {
        new (_M_finish) glitch::video::SColor(value);
        ++_M_finish;
    } else {
        insertColorOverflow(_M_finish, value, 1, true);
    }
}

template <>
inline void vector<unsigned short, GameAllocator<unsigned short> >::push_back(const unsigned short& value)
{
    if (_M_finish != _M_end_of_storage) {
        new (_M_finish) unsigned short(value);
        ++_M_finish;
    } else {
        insertIndexOverflow(_M_finish, value, 1, true);
    }
}
}  // namespace std

// Draws a circle in the XY plane at center.Z. Each step joins the eight symmetric points
// of one angle, from 0 to PI/4, to those of the previous angle.
void GS3DStuff::drawCircle(const glitch::core::vector3d<float>& center, float radius,
                           unsigned int segments, const glitch::video::SColor& color)
{
    typedef glitch::core::vector3d<float> vector3df;
    Application* application = Application::GetInstance();
    (void)application;

    const float step = 6.28318548f / segments;
    float angle = 0.0f;
    float s = sinf(angle);
    float c = cosf(angle);

    vector3df previous1(center.X + s * radius, center.Y + c * radius, center.Z);
    vector3df previous2(center.X - s * radius, center.Y - c * radius, center.Z);
    vector3df previous3(center.X + s * radius, center.Y - c * radius, center.Z);
    vector3df previous4(center.X - s * radius, center.Y + c * radius, center.Z);
    vector3df previous5(center.X + c * radius, center.Y + s * radius, center.Z);
    vector3df previous6(center.X - c * radius, center.Y - s * radius, center.Z);
    vector3df previous7(center.X + c * radius, center.Y - s * radius, center.Z);
    vector3df previous8(center.X - c * radius, center.Y + s * radius, center.Z);

    while (angle <= 0.785398185f) {
        angle += step;
        s = sinf(angle);
        c = cosf(angle);

        vector3df current1(center.X + s * radius, center.Y + c * radius, center.Z);
        vector3df current2(center.X - s * radius, center.Y - c * radius, center.Z);
        vector3df current3(center.X + s * radius, center.Y - c * radius, center.Z);
        vector3df current4(center.X - s * radius, center.Y + c * radius, center.Z);
        vector3df current5(center.X + c * radius, center.Y + s * radius, center.Z);
        vector3df current6(center.X - c * radius, center.Y - s * radius, center.Z);
        vector3df current7(center.X + c * radius, center.Y - s * radius, center.Z);
        vector3df current8(center.X - c * radius, center.Y + s * radius, center.Z);

        draw3DLineBuffered(previous1, current1, color);
        draw3DLineBuffered(previous2, current2, color);
        draw3DLineBuffered(previous3, current3, color);
        draw3DLineBuffered(previous4, current4, color);
        draw3DLineBuffered(previous5, current5, color);
        draw3DLineBuffered(previous6, current6, color);
        draw3DLineBuffered(previous7, current7, color);
        draw3DLineBuffered(previous8, current8, color);

        previous1 = current1;
        previous2 = current2;
        previous3 = current3;
        previous4 = current4;
        previous5 = current5;
        previous6 = current6;
        previous7 = current7;
        previous8 = current8;
    }
}

// Queues one debug line: two positions, two colors and two indexes.
void GS3DStuff::draw3DLineBuffered(const glitch::core::vector3d<float>& start,
                                   const glitch::core::vector3d<float>& end,
                                   glitch::video::SColor color)
{
    BufferedLinePositions.push_back(start);
    BufferedLinePositions.push_back(end);
    BufferedLineColor.push_back(color);
    BufferedLineColor.push_back(color);
    BufferedLineIndexes.push_back(BufferedLineIndexes.size());
    BufferedLineIndexes.push_back(BufferedLineIndexes.size());
}

// Queues the twelve edges of an axis-aligned box as buffered debug lines.
void GS3DStuff::draw3DBoxBuffered(const glitch::core::aabbox3d<float>& box,
                                  glitch::video::SColor color)
{
    glitch::core::vector3d<float> edges[8];
    box.getEdges(edges);

    draw3DLineBuffered(edges[0], edges[1], color);
    draw3DLineBuffered(edges[0], edges[2], color);
    draw3DLineBuffered(edges[0], edges[4], color);
    draw3DLineBuffered(edges[1], edges[3], color);
    draw3DLineBuffered(edges[1], edges[5], color);
    draw3DLineBuffered(edges[2], edges[3], color);
    draw3DLineBuffered(edges[2], edges[6], color);
    draw3DLineBuffered(edges[3], edges[7], color);
    draw3DLineBuffered(edges[4], edges[5], color);
    draw3DLineBuffered(edges[4], edges[6], color);
    draw3DLineBuffered(edges[5], edges[7], color);
    draw3DLineBuffered(edges[6], edges[7], color);
}

// A debug cube of half-size `size` centred on `position` raised by
// `heightOffset`. Retail fetches Application::GetInstance() before the static
// draw call and leaves the result unused.
void GS3DStuff::drawPoint(glitch::core::vector3d<float> position, float heightOffset, float size,
                          glitch::video::SColor color)
{
    const glitch::core::vector3d<float> minEdge(position.X - size, position.Y - size,
                                                heightOffset + position.Z - size);
    const glitch::core::vector3d<float> maxEdge(position.X + size, position.Y + size,
                                                heightOffset + position.Z + size);
    glitch::core::aabbox3d<float> box(minEdge, maxEdge);
    Application::GetInstance();
    draw3DBoxBuffered(box, color);
}

static const float PHYSICS_SCALE = 100.0f;

void GS3DStuff::drawPoint(b2Vec2 point, float size, float height, glitch::video::SColor color)
{
    glitch::core::vector3d<float> position;
    position.X = point.x * PHYSICS_SCALE;
    position.Y = point.y * PHYSICS_SCALE;
    position.Z = 0.0f;
    drawPoint(position, size, height, color);
}

void GS3DStuff::drawLine(glitch::core::vector3d<float> from, glitch::core::vector3d<float> to,
                         float height, glitch::video::SColor color)
{
    Application::GetInstance();
    from.Z += height;
    to.Z += height;
    draw3DLineBuffered(from, to, color);
}

void GS3DStuff::drawSegment(b2Segment segment, float height, glitch::video::SColor color)
{
    glitch::core::vector3d<float> from;
    from.X = segment.p1.x * PHYSICS_SCALE;
    from.Y = segment.p1.y * PHYSICS_SCALE;
    from.Z = 0.0f;
    glitch::core::vector3d<float> to;
    to.X = segment.p2.x * PHYSICS_SCALE;
    to.Y = segment.p2.y * PHYSICS_SCALE;
    to.Z = 0.0f;
    drawLine(from, to, height, color);
}

// Builds the eight box corners explicitly and queues twelve buffered debug
// lines between them, in the corner pairing retail uses. Retail fetches
// Application::GetInstance() first and leaves the result unused.
void GS3DStuff::draw3dAABB(const glitch::core::aabbox3d<float>& box, glitch::video::SColor color)
{
    Application::GetInstance();
    const float maxX = box.MaxEdge.X;
    const float maxZ = box.MaxEdge.Z;
    const float minZ = box.MinEdge.Z;
    const float maxY = box.MaxEdge.Y;
    const float minX = box.MinEdge.X;
    const float minY = box.MinEdge.Y;

    const glitch::core::vector3d<float> c0(maxX, maxY, maxZ);
    const glitch::core::vector3d<float> c1(maxX, minY, maxZ);
    const glitch::core::vector3d<float> c2(minX, maxY, maxZ);
    const glitch::core::vector3d<float> c3(minX, minY, maxZ);
    const glitch::core::vector3d<float> c4(maxX, maxY, minZ);
    const glitch::core::vector3d<float> c5(maxX, minY, minZ);
    const glitch::core::vector3d<float> c6(minX, maxY, minZ);
    const glitch::core::vector3d<float> c7(minX, minY, minZ);

    draw3DLineBuffered(c0, c1, color);
    draw3DLineBuffered(c1, c2, color);
    draw3DLineBuffered(c2, c3, color);
    draw3DLineBuffered(c3, c0, color);
    draw3DLineBuffered(c4, c5, color);
    draw3DLineBuffered(c5, c6, color);
    draw3DLineBuffered(c6, c7, color);
    draw3DLineBuffered(c7, c4, color);
    draw3DLineBuffered(c0, c4, color);
    draw3DLineBuffered(c1, c5, color);
    draw3DLineBuffered(c2, c6, color);
    draw3DLineBuffered(c3, c7, color);
}

// Draws a Box2D bounding box as four buffered debug lines in world space
// (Box2D units scaled by 100), at a fixed height of 200 above the player, or
// above the player's vehicle when there is one.
void GS3DStuff::drawAABB(const b2AABB& aabb, glitch::video::SColor color)
{
    float z = Player::s_player->getPosition().Z;
    if (static_cast<PlayerPrimary*>(Player::s_player)->getVehicle())
        z = static_cast<PlayerPrimary*>(Player::s_player)->getVehicle()->getPosition().Z + 200.0f;
    else
        z = z + 200.0f;
    Application::GetInstance();

    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.lowerBound.x * 100.0f,
                                                     aabb.lowerBound.y * 100.0f, z),
                       glitch::core::vector3d<float>(aabb.lowerBound.x * 100.0f,
                                                     aabb.upperBound.y * 100.0f, z),
                       color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.lowerBound.x * 100.0f,
                                                     aabb.lowerBound.y * 100.0f, z),
                       glitch::core::vector3d<float>(aabb.upperBound.x * 100.0f,
                                                     aabb.lowerBound.y * 100.0f, z),
                       color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.upperBound.x * 100.0f,
                                                     aabb.upperBound.y * 100.0f, z),
                       glitch::core::vector3d<float>(aabb.upperBound.x * 100.0f,
                                                     aabb.lowerBound.y * 100.0f, z),
                       color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.upperBound.x * 100.0f,
                                                     aabb.upperBound.y * 100.0f, z),
                       glitch::core::vector3d<float>(aabb.lowerBound.x * 100.0f,
                                                     aabb.upperBound.y * 100.0f, z),
                       color);
}

// drawBox(const aabbox3d<f32>&): twelve black buffered debug lines between the
// explicit box corners, in retail's corner pairing. Each call gets its own
// SColor(255, 0, 0, 0) temporary.
void drawBox(const glitch::core::aabbox3d<float>& box)
{
    const glitch::core::vector3d<float>& lo = box.MinEdge;
    const glitch::core::vector3d<float>& hi = box.MaxEdge;

    const glitch::core::vector3d<float> c0(hi.X, hi.Y, hi.Z);
    const glitch::core::vector3d<float> c1(hi.X, hi.Y, lo.Z);
    const glitch::core::vector3d<float> c2(lo.X, hi.Y, lo.Z);
    const glitch::core::vector3d<float> c3(lo.X, hi.Y, hi.Z);
    const glitch::core::vector3d<float> c4(lo.X, lo.Y, lo.Z);
    const glitch::core::vector3d<float> c5(hi.X, lo.Y, lo.Z);
    const glitch::core::vector3d<float> c6(hi.X, lo.Y, hi.Z);
    const glitch::core::vector3d<float> c7(lo.X, lo.Y, hi.Z);

    GS3DStuff::draw3DLineBuffered(c0, c1, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c1, c2, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c2, c3, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c3, c0, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c4, c5, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c5, c6, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c6, c7, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c7, c4, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c0, c6, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c1, c5, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c4, c2, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c3, c7, glitch::video::SColor(255, 0, 0, 0));
}

// drawBox draws the twelve edges of an axis-aligned box: the four top
// (MaxEdge.Y) edges, the four bottom edges and the four verticals.
void drawBox(const glitch::core::aabbox3d<float>& box, const glitch::video::SColor& color)
{
    typedef glitch::core::vector3d<float> vector3df;
    const vector3df& minimum = box.MinEdge;
    const vector3df& maximum = box.MaxEdge;

    vector3df topMaxMax(maximum.X, maximum.Y, maximum.Z);
    vector3df topMaxMin(maximum.X, maximum.Y, minimum.Z);
    vector3df topMinMin(minimum.X, maximum.Y, minimum.Z);
    vector3df topMinMax(minimum.X, maximum.Y, maximum.Z);
    vector3df bottomMinMin(minimum.X, minimum.Y, minimum.Z);
    vector3df bottomMaxMin(maximum.X, minimum.Y, minimum.Z);
    vector3df bottomMaxMax(maximum.X, minimum.Y, maximum.Z);
    vector3df bottomMinMax(minimum.X, minimum.Y, maximum.Z);

    GS3DStuff::draw3DLineBuffered(topMaxMax, topMaxMin, color);
    GS3DStuff::draw3DLineBuffered(topMaxMin, topMinMin, color);
    GS3DStuff::draw3DLineBuffered(topMinMin, topMinMax, color);
    GS3DStuff::draw3DLineBuffered(topMinMax, topMaxMax, color);
    GS3DStuff::draw3DLineBuffered(bottomMinMin, bottomMaxMin, color);
    GS3DStuff::draw3DLineBuffered(bottomMaxMin, bottomMaxMax, color);
    GS3DStuff::draw3DLineBuffered(bottomMaxMax, bottomMinMax, color);
    GS3DStuff::draw3DLineBuffered(bottomMinMax, bottomMinMin, color);
    GS3DStuff::draw3DLineBuffered(topMaxMax, bottomMaxMax, color);
    GS3DStuff::draw3DLineBuffered(topMaxMin, bottomMaxMin, color);
    GS3DStuff::draw3DLineBuffered(bottomMinMin, topMinMin, color);
    GS3DStuff::draw3DLineBuffered(topMinMax, bottomMinMax, color);
}

struct b2CircleShape : public b2Shape {
    b2Vec2 m_localPosition; // +48
    float m_radius;         // +56
};

// Outlines one collision shape above the player (or the player's vehicle) and
// draws its body's axes. Bodies without an owner have their own height range,
// except in collision group 999. For a circle the axis origin is never set.
void GS3DStuff::drawShape(b2Shape* shape, glitch::video::SColor color)
{
    typedef glitch::core::vector3d<float> vector3df;
    Application::GetInstance();
    b2Body* body = shape->m_body;
    float z = Player::s_player->getPosition().Z;
    if (static_cast<PlayerPrimary*>(Player::s_player)->getVehicle())
        z = static_cast<PlayerPrimary*>(Player::s_player)->getVehicle()->getPosition().Z + 200.0f;
    else
        z = z + 200.0f;

    float positionX, positionY;
    switch (shape->m_type) {
    case e_polygonShape: {
        const b2PolygonShape* polygon = reinterpret_cast<const b2PolygonShape*>(shape);
        const int count = polygon->m_vertexCount;
        const b2Vec2 position = body->GetPosition();
        positionX = position.x;
        positionY = position.y;
        b2Vec2 vertices[4];
        for (int i = 0; i < count; ++i) {
            const b2Vec2& local = polygon->m_vertices[i];
            float x = body->m_xf.R.col1.x * local.x + body->m_xf.R.col2.x * local.y;
            float y = body->m_xf.R.col1.y * local.x + body->m_xf.R.col2.y * local.y;
            y += positionY;
            x += positionX;
            x *= 100.0f;
            y *= 100.0f;
            vertices[i].x = x;
            vertices[i].y = y;
        }
        for (int i = 0; i < count; ++i) {
            if (i == count - 1)
                draw3DLineBuffered(vector3df(vertices[count - 1].x, vertices[count - 1].y, z),
                                   vector3df(vertices[0].x, vertices[0].y, z), color);
            else
                draw3DLineBuffered(vector3df(vertices[i].x, vertices[i].y, z),
                                   vector3df(vertices[i + 1].x, vertices[i + 1].y, z), color);
        }
        break;
    }
    case e_circleShape: {
        const b2CircleShape* circle = static_cast<const b2CircleShape*>(shape);
        const b2Vec2& local = circle->m_localPosition;
        float x = body->m_xf.R.col1.x * local.x + body->m_xf.R.col2.x * local.y;
        float y = body->m_xf.R.col1.y * local.x + body->m_xf.R.col2.y * local.y;
        x += body->m_xf.position.x;
        y += body->m_xf.position.y;
        const float radius = circle->m_radius * 100.0f;
        const vector3df center(x * 100.0f, y * 100.0f, z);
        drawCircle(center, radius, 36, color);
        break;
    }
    }

    const Box2DUserInfo* info = static_cast<const Box2DUserInfo*>(body->m_userData);
    if (info && !info->owner) {
        if (shape->m_filter.groupIndex == 999)
            return;
        const float x = positionX * 100.0f;
        const float y = positionY * 100.0f;
        draw3DLineBuffered(vector3df(x, y, info->value4),
                           vector3df((positionX + body->m_xf.R.col1.x) * 100.0f,
                                     (positionY + body->m_xf.R.col1.y) * 100.0f, info->value4),
                           glitch::video::SColor(255, 0, 0, 255));
        draw3DLineBuffered(vector3df(x, y, info->value4),
                           vector3df((positionX + body->m_xf.R.col2.x) * 100.0f,
                                     (positionY + body->m_xf.R.col2.y) * 100.0f, info->value4),
                           glitch::video::SColor(255, 0, 255, 0));
        draw3DLineBuffered(vector3df(x, y, info->value4), vector3df(x, y, info->value8),
                           glitch::video::SColor(255, 255, 0, 0));
    } else {
        const float x = positionX * 100.0f;
        const float y = positionY * 100.0f;
        draw3DLineBuffered(vector3df(x, y, z),
                           vector3df((positionX + body->m_xf.R.col1.x) * 100.0f,
                                     (positionY + body->m_xf.R.col1.y) * 100.0f, z),
                           glitch::video::SColor(255, 0, 0, 255));
        draw3DLineBuffered(vector3df(x, y, z),
                           vector3df((positionX + body->m_xf.R.col2.x) * 100.0f,
                                     (positionY + body->m_xf.R.col2.y) * 100.0f, z),
                           glitch::video::SColor(255, 0, 255, 0));
    }
}

void GS3DStuff::drawBody(b2Body* body, glitch::video::SColor color)
{
    for (b2Shape* shape = body->m_shapeList; shape; shape = shape->m_next)
        drawShape(shape, color);
}

void CCustomBatchMeshExt::loadSegmentExtraData(void* data, glitch::io::IReadFile* file, bool swap)
{
    SSegmentExt** result = static_cast<SSegmentExt**>(data);
    *result = 0;
    ReadFileStream stream(file, swap);
    unsigned char hasSegment = 0;
    file->read(&hasSegment, 1);
    if (hasSegment) {
        SSegmentExt* segment = new SSegmentExt;
        stream >> *segment;
        *result = segment;
    }
}

// The extension pointer that CBatchMeshExt keeps behind each segment.
// Inferred: release builds drop the debug output, but retail still evaluates the arguments.
inline void traceNodeType(unsigned int, unsigned int, unsigned int, unsigned int) {}

// Counts the scene nodes of four known types in a subtree.
int GS3DStuff::PrintNodeProperties(glitch::scene::ISceneNode* node, bool recursive, int depth)
{
    int count;
    if (node->getType() != 0x79746d65 && node->getType() != 0x796d6d64
        && node->getType() != 0x6e656164 && node->getType() != 0x72676d73) {
        traceNodeType(node->getType() & 0xff, (node->getType() >> 8) & 0xff,
                      (node->getType() >> 16) & 0xff, node->getType() >> 24);
        count = 0;
    } else {
        count = 1;
    }

    if (node->getChildren().begin() == node->getChildren().end()
        && node->getType() != glitch::scene::ESNT_COLLADA_MESH
        && node->getType() != glitch::scene::ESNT_COLLADA_SKINNED) {
        traceNodeType(node->getType() & 0xff, (node->getType() >> 8) & 0xff,
                      (node->getType() >> 16) & 0xff, node->getType() >> 24);
    }

    std::string indent;
    for (int i = 0; i < depth; ++i)
        indent += indentation;

    if (recursive) {
        for (glitch::scene::SChildIterator it = node->children.begin(); it != node->children.end(); ++it)
            count += PrintNodeProperties(*it, true, depth + 1);
    }
    return count;
}

static inline SSegmentExt*& segmentExtension(glitch::scene::CBatchMesh* mesh, int index)
{
    return *reinterpret_cast<SSegmentExt**>(mesh->segments + mesh->segmentStride * index + 44);
}

// The reader for operator<<(WriteFileStream&, const SSegmentExt&).
template <>
ReadFileStream& operator>>(ReadFileStream& stream, SSegmentExt& segment)
{
    boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh(reinterpret_cast<glitch::scene::CBatchMesh* const&>(GS3DStuff::s_batchMesh));
    unsigned short type = 0;
    stream >> type;
    if (type == 6 || type == 9 || type == 10)
        ++g_numLoadedCapping;
    // The target is stored as a segment index until it is resolved.
    stream >> reinterpret_cast<unsigned int&>(segment.target);
    segment.type = type;
    segment.flags = 0;

    bool hasBody;
    stream >> hasBody;
    if (hasBody) {
        CollisionBodyDef* body = new (CollisionBodyDef::Alloc()) CollisionBodyDef();
        segment.body = body;
        stream >> *body;
    }

    bool hasIndices;
    stream >> hasIndices;
    if (hasIndices) {
        unsigned short count;
        stream >> count;
        for (unsigned int i = 0; i < count; ++i) {
            SCollisionVertexIndex index;
            stream >> index;
            segment.indices.push_back(index);
        }
    }
    return stream;
}

// Inlined into the swapped loop of CreateStaticBodies. The tests and copies are retail's. Inferred: the function
// itself, its parameter `third` and the `% count` of the two constants. Retail's block order needs a corner 2 test
// that is taken in 30 to 47 percent; the early return estimate gives 39. The two remainders only make the function
// long enough that GCC inlines it after it has estimated the branches.
static void selectSwappedCorner(glitch::core::vector3d<float>& corner,
                                const glitch::core::vector3d<float> (&corners)[4], unsigned int i,
                                unsigned int count, bool third)
{
    if (third) {
        corner = corners[3 % count];
        return;
    }
    if (i % count == 3) {
        corner = corners[2 % count];
        return;
    }
    corner = corners[i % count];
}

// Inferred: a second type for the polygon in CreateStaticBodies, whose conversion keeps the block in front of
// the swapped loop.
struct SwappedPolygonDef : public b2ShapeDef {
    b2Vec2 vertices[4];   // +32
};

// Builds the body definition of a collision helper node: a four-vertex plane whose name
// marks it as a circle, or whose corners become a box polygon. Returns 0 for any other mesh.
StaticBodyDef* SCustomBatchCompileCallback::CreateStaticBodies(glitch::scene::ISceneNode* node,
                                                                  void* data)
{
    using namespace glitch;
    node->updateAbsolutePosition(false);
    node->setVisible(false);
    // A signed count: the loops below compare it with an unsigned index.
    const int count = reinterpret_cast<collada::CMeshSceneNode*>(node)
                          ->getMesh()->getMeshBuffer(0)->getVertexCount();
    if (count == 4) {
        core::vector3d<float> position = node->getAbsolutePosition();
        core::vector3d<float> rotation = node->getAbsoluteTransformation().getRotationDegrees();
        const float x = position.X / 100.0f;
        const float y = position.Y / 100.0f;
        const float angle = rotation.Z * core::DEGTORAD;

        node->updateAbsolutePosition(false);
        boost::intrusive_ptr<scene::IMesh> mesh =
            reinterpret_cast<collada::CMeshSceneNode*>(node)->getMesh();
        boost::intrusive_ptr<scene::IMeshBuffer> buffer =
            boost::static_pointer_cast<scene::IMeshBuffer>(mesh->getMeshBuffer(0));
        const unsigned short* indices = reinterpret_cast<const unsigned short*>(
            buffer->indexBuffer->data + buffer->indexOffset);
        const video::SVertexStream* stream = buffer->vertexStreams->getPositionStream();
        const unsigned char* positions = stream->buffer->data + stream->offset;

        core::vector3d<float> corner;
        core::vector3d<float> corners[4];

        const core::aabbox3d<float>& box = node->getTransformedBoundingBox();
        const float bottom = box.MinEdge.Z;
        const float top = box.MaxEdge.Z;
        Box2DUserInfo* info = new (Box2DUserInfo::Alloc())
            Box2DUserInfo(0, bottom, top, 0.0f, 0.0f, false, data, 0.0f, 0.0f);
        CollisionBodyDef* body = static_cast<CollisionBodyDef*>(
            operator new(sizeof(CollisionBodyDef), gs3dStuffSource, 4431, 0));
        new (body) CollisionBodyDef();
        body->bodyDef.angle = angle;
        body->bodyDef.position.y = y;
        body->bodyDef.position.x = x;
        body->bodyDef.userData = info;

        // Inferred: the result of the name test carried in a pointer. The pointer test gives the polygon arm the
        // 85 percent that retail's registers need, and jump threading then removes it.
        const core::vector3d<float>* polygonCorners;
        if (strstr(node->getName(), circleNodeName) || strstr(node->getName(), lowerCircleNodeName))
            polygonCorners = 0;
        else
            polygonCorners = corners;
        if (!polygonCorners) {
            b2CircleDef* circle = new (gs3dStuffSource, 4439, 1) b2CircleDef();
            core::vector3d<float> rim(*reinterpret_cast<const core::vector3d<float>*>(positions));
            rim.Z = 0.0f;
            circle->radius = rim.getLength() / 100.0f;
            body->shape = circle;
        } else {
            b2PolygonDef* polygon = new (gs3dStuffSource, 4443, 1) b2PolygonDef();
            for (unsigned int i = 0; i < static_cast<unsigned int>(count); ++i)
                node->getAbsoluteTransformation().rotateVect(
                    corners[i], *reinterpret_cast<const core::vector3d<float>*>(
                                    positions + (i % count) * stream->stride));
            core::quaternion turn(0.0f, 0.0f, rotation.Z * core::DEGTORAD);
            const bool swapped = indices[3] != 0 && indices[4] != 0 && indices[5] != 0;
            unsigned int i;
            if (!swapped) {
                for (i = 0; i < static_cast<unsigned int>(count); ++i) {
                    corner = corners[i % count];
                    polygon->vertices[i].x = (turn * corner).X / 100.0f;
                    polygon->vertices[i].y = (turn * corner).Y / 100.0f;
                }
            } else {
                // The last two corners come in the opposite order.
                // Inferred: `vertex` is unused. The label at the end of its constructor keeps this block apart from
                // the block that jump threading creates in front of it.
                b2Vec2 vertex(0.0f, 0.0f);
                SwappedPolygonDef* target = reinterpret_cast<SwappedPolygonDef*>(polygon);
                // Inferred: a do loop in place of the for loop above; it decides which loop keeps `i`.
                i = 0;
                do {
                    selectSwappedCorner(corner, corners, i, count, i % count == 2);
                    target->vertices[i].x = (turn * corner).X / 100.0f;
                    target->vertices[i].y = (turn * corner).Y / 100.0f;
                } while (++i < static_cast<unsigned int>(count));
            }
            polygon->vertexCount = count;
            polygon->density = 1.0f;
            polygon->restitution = 0.0f;
            polygon->filter.categoryBits = 0x0001;
            polygon->filter.maskBits = 0xFFFF;
            body->shape = polygon;
        }
        return reinterpret_cast<StaticBodyDef*>(body);
    }
    return 0;
}

inline b2CircleDef::b2CircleDef(float circleRadius)
{
    type = e_circleShape;
    localPosition.SetZero();
    radius = circleRadius;
}

// Links the neon segments of a compiled batch mesh: every entry of g_neonSourceTarget names a source
// segment and the segment that it lights.
void PostBatchCompilationStep(boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh)
{
    glitch::scene::CBatchMesh* batch = mesh.operator->();
    for (std::map<std::string, std::string>::iterator it = g_neonSourceTarget.begin();
         it != g_neonSourceTarget.end(); ++it) {
        const unsigned int sourceIndex = g_neonNameMap[(*it).first];
        const unsigned int& targetIndex = g_neonNameMap[(*it).second];
        SSegmentExt* source = segmentExtension(batch, sourceIndex);
        glitch::scene::CBatchMesh::SSegment* target = batch->getCompiledSegment(targetIndex);
        if (source && target)
            source->AddTarget(target);
    }
}

// Classifies the segment of the node being compiled by the node's name, and
// creates its extension, its bodies and its neon links.
void SCustomBatchCompileCallback::operator()(glitch::scene::CBatchMesh* mesh, void* segment,
                                             const glitch::scene::SCompileInfo& info)
{
    const int index = reinterpret_cast<int>(segment);
    segmentExtension(mesh, index) = 0;
    glitch::scene::ISceneNode* node = m_manager->getCurrentRenderedNode(0, 0);
    node->getParent();
    const char* name = node->getName();
    if (strstr(name, lamppostName) || strstr(name, lampostName) || strstr(name, lightName)
        || strstr(name, neonName) || strstr(name, propPrefix))
        g_neonNameMap[name] = index;

    if (strstr(node->getName(), upperPropName) || strstr(node->getName(), propName)) {
        SSegmentExt* extension = new SSegmentExt;
        segmentExtension(mesh, index) = extension;
        if (extension->type == 4) {
            extension->type = 5;
        } else {
            extension->type = 3;
            glitch::scene::ISceneNode* body;
            if (strstr(node->getParent()->getName(), pivotName)) {
                body = GS3DStuff::FindNodeByName(
                    GS3DStuff::FindNodeByName(node->getParent()->getParent(), planeNodeName), meshName);
                if (!body)
                    body = GS3DStuff::FindNodeByName(
                        GS3DStuff::FindNodeByName(node->getParent()->getParent(), lowerPlaneNodeName), meshName);
            } else {
                body = GS3DStuff::FindNodeByName(
                    GS3DStuff::FindNodeByName(node->getParent(), planeNodeName), meshName);
                if (!body)
                    body = GS3DStuff::FindNodeByName(
                        GS3DStuff::FindNodeByName(node->getParent(), lowerPlaneNodeName), meshName);
            }
            if (body)
                extension->body = reinterpret_cast<CollisionBodyDef*>(CreateStaticBodies(body, segment));
        }
    } else if (strstr(node->getName(), coverName) || strstr(node->getName(), lowerCoverName)) {
        SSegmentExt* extension = new SSegmentExt;
        segmentExtension(mesh, index) = extension;
        if (extension->type == 3) {
            extension->type = 5;
        } else {
            extension->type = 4;
            glitch::scene::ISceneNode* body;
            if (strstr(node->getParent()->getName(), pivotName)) {
                body = GS3DStuff::FindNodeByName(
                    GS3DStuff::FindNodeByName(node->getParent()->getParent(), planeNodeName), meshName);
                if (!body)
                    body = GS3DStuff::FindNodeByName(
                        GS3DStuff::FindNodeByName(node->getParent()->getParent(), lowerPlaneNodeName), meshName);
            } else {
                body = GS3DStuff::FindNodeByName(
                    GS3DStuff::FindNodeByName(node->getParent(), planeNodeName), meshName);
                if (!body)
                    body = GS3DStuff::FindNodeByName(
                        GS3DStuff::FindNodeByName(node->getParent(), lowerPlaneNodeName), meshName);
            }
            if (body)
                extension->body = reinterpret_cast<CollisionBodyDef*>(CreateStaticBodies(body, segment));
        }
    } else if (strstr(node->getName(), planeNodeName) || strstr(node->getName(), jumpNodeName)
               || strstr(node->getName(), lowerPlaneNodeName) || strstr(node->getName(), lowerJumpNodeName)) {
        // A helper below a prop, billboard or cover belongs to that node's body.
        bool owned = false;
        glitch::scene::ISceneNode* parent = node;
        while (parent && !owned) {
            owned = strstr(parent->getName(), upperPropName) || strstr(parent->getName(), propName)
                || strstr(parent->getName(), billboardName) || strstr(parent->getName(), lowerBillboardName)
                || strstr(parent->getName(), coverName) || strstr(parent->getName(), lowerCoverName);
            parent = parent->getParent();
        }
        if (owned) {
            segmentExtension(mesh, index) = 0;
        } else {
            SSegmentExt* extension = new SSegmentExt;
            segmentExtension(mesh, index) = extension;
            extension->type = 1;
            extension->body = reinterpret_cast<CollisionBodyDef*>(CreateStaticBodies(node, reinterpret_cast<void*>(-1)));
        }
        mesh->getCompiledSegment(index)->active = false;
    } else if (strstr(node->getName(), billboardName) || strstr(node->getName(), lowerBillboardName)) {
        SSegmentExt* extension = new SSegmentExt;
        segmentExtension(mesh, index) = extension;
        extension->type = 2;
        glitch::scene::ISceneNode* body;
        if (strstr(node->getParent()->getName(), pivotName)) {
            body = GS3DStuff::FindNodeByName(
                GS3DStuff::FindNodeByName(node->getParent()->getParent(), planeNodeName), meshName);
            if (!body)
                body = GS3DStuff::FindNodeByName(
                    GS3DStuff::FindNodeByName(node->getParent()->getParent(), lowerPlaneNodeName), meshName);
        } else {
            body = GS3DStuff::FindNodeByName(
                GS3DStuff::FindNodeByName(node->getParent(), planeNodeName), meshName);
            if (!body)
                body = GS3DStuff::FindNodeByName(
                    GS3DStuff::FindNodeByName(node->getParent(), lowerPlaneNodeName), meshName);
        }
        if (body)
            extension->body = reinterpret_cast<CollisionBodyDef*>(CreateStaticBodies(body, segment));
    } else if (strstr(node->getName(), cappingName) || strstr(node->getName(), lowerCappingName)) {
        ++g_numCapping;
        SSegmentExt* extension = ::new (gs3dStuffSource, 4642, 0) SSegmentExt;
        segmentExtension(mesh, index) = extension;
        extension->type = 6;
        extension->body = new (gs3dStuffSource, 4645, 0) CollisionBodyDef;
        glitch::scene::CBatchMesh::SSegment* compiled = mesh->getCompiledSegment(index);
        CCustomBatchGridSceneNode::CreateCollisionsList(info, compiled, extension,
                                                        node->getAbsoluteTransformation());
        compiled->active = true;
    } else if (strstr(node->getName(), hiddencapName) || strstr(node->getName(), lowerHiddencapName)) {
        ++g_numCapping;
        SSegmentExt* extension = ::new (gs3dStuffSource, 4657, 0) SSegmentExt;
        segmentExtension(mesh, index) = extension;
        extension->type = 9;
        extension->body = new (gs3dStuffSource, 4660, 0) CollisionBodyDef;
        glitch::scene::CBatchMesh::SSegment* compiled = mesh->getCompiledSegment(index);
        CCustomBatchGridSceneNode::CreateCollisionsList(info, compiled, extension,
                                                        node->getAbsoluteTransformation());
        compiled->active = false;
    } else if (strstr(node->getName(), colimaconName) || strstr(node->getName(), lowerColimaconName)) {
        ++g_numCapping;
        SSegmentExt* extension = ::new (gs3dStuffSource, 4671, 0) SSegmentExt;
        segmentExtension(mesh, index) = extension;
        extension->type = 9;
        extension->body = new (gs3dStuffSource, 4674, 0) CollisionBodyDef;
        glitch::scene::CBatchMesh::SSegment* compiled = mesh->getCompiledSegment(index);
        CCustomBatchGridSceneNode::CreateCollisionsList(info, compiled, extension,
                                                        node->getAbsoluteTransformation());
        compiled->active = true;
    } else if (strstr(node->getName(), swimmingName) || strstr(node->getName(), lowerSwimmingName)) {
        ++g_numCapping;
        SSegmentExt* extension = ::new (gs3dStuffSource, 4685, 0) SSegmentExt;
        segmentExtension(mesh, index) = extension;
        extension->type = 10;
        extension->body = new (gs3dStuffSource, 4688, 0) CollisionBodyDef;
        glitch::scene::CBatchMesh::SSegment* compiled = mesh->getCompiledSegment(index);
        CCustomBatchGridSceneNode::CreateCollisionsList(info, compiled, extension,
                                                        node->getAbsoluteTransformation());
        compiled->active = false;
    } else if ((strstr(node->getName(), neonName) || strstr(node->getName(), lamppostName)
                || strstr(name, lampostName) || strstr(node->getName(), lightName))
               && strstr(node->getName(), meshSuffix)) {
        SSegmentExt* extension = ::new (gs3dStuffSource, 4699, 0) SSegmentExt;
        segmentExtension(mesh, index) = extension;
        if (strstr(node->getName(), neonName))
            extension->type = 7;
        else
            extension->type = 8;
        const char* sourceName = node->getName();
        if ((strstr(node->getName(), neonName) || strstr(node->getName(), lamppostName)
                || strstr(sourceName, lampostName) || strstr(node->getName(), lightName))
               && strstr(node->getName(), meshSuffix)) {
            if (node->getParent() && node->getParent()->getParent()
                && node->getParent()->getParent()->getParent()) {
                glitch::scene::ISceneNode* parent = node->getParent();
                const char* targetName = parent->getName();
                while (targetName && !strstr(targetName, propPrefix)) {
                    if (!parent)
                        break;
                    parent = parent->getParent();
                    if (parent)
                        targetName = parent->getName();
                    else
                        targetName = 0;
                }
                if (targetName) {
                    targetName = 0;
                    const glitch::scene::SChildList& children = parent->getChildren();
                    for (glitch::scene::SChildIterator it = children.begin(); it != children.end(); ++it) {
                        if (strstr((*it)->getName(), propName)) {
                            targetName = (*it)->getName();
                            break;
                        }
                    }
                }
                if (targetName)
                    g_neonSourceTarget[targetName] = sourceName;
            }
        }
    } else {
        segmentExtension(mesh, index) = 0;
    }
}

// ---------------------------------------------------------------------------
// Views used only by GS3DStuff::load.

// STLport string stream: the constructor and operator<< for a C string are
// inlined into load, the rest is called.
namespace std {
template <class C, class Traits> class basic_streambuf;
class locale {
public:
    locale();
    void* impl;
};
class ios_base {
public:
    enum { left = 1, adjustfield = 7, unitbuf = 0x2000 };
    enum { goodbit = 0, badbit = 1, failbit = 4 };
    ios_base();
    virtual ~ios_base();
    int flags() const { return _M_fmtflags; }
    int width() const { return _M_width; }
    void width(int value) { _M_width = value; }
    int rdstate() const { return _M_iostate; }

protected:
    void _M_check_exception_mask()
    {
        if (_M_iostate & _M_exception_mask)
            _M_throw_failure();
    }
    void _M_throw_failure() __attribute__((noreturn));
    int _M_fmtflags;          // +4
    int _M_iostate;           // +8
    int _M_openmode;          // +12
    int _M_seekdir;           // +16
    int _M_exception_mask;    // +20
    int _M_precision;         // +24
    int _M_width;             // +28
    locale _M_locale;         // +32
    int unknown36[15];
};
template <class C, class Traits>
class basic_ios : public ios_base {
public:
    basic_ios() : _M_fill(C()), _M_streambuf(0), _M_tied_ostream(0) {}
    virtual ~basic_ios();
    basic_streambuf<C, Traits>* rdbuf() const { return _M_streambuf; }
    signed char fill() const { return _M_fill; }
    void clear(int state)
    {
        _M_iostate = rdbuf() ? state : (state | badbit);
        _M_check_exception_mask();
    }
    void setstate(int state) { clear(rdstate() | state); }

protected:
    void init(basic_streambuf<C, Traits>* buffer);
    signed char _M_fill;                       // +96
    basic_streambuf<C, Traits>* _M_streambuf; // +100
    void* _M_tied_ostream;                    // +104
};
template <class C, class Traits>
class basic_streambuf {
public:
    virtual ~basic_streambuf();
    virtual void slot2(); virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8(); virtual void slot9();
    virtual void slot10();
    virtual int xsputn(const C* text, int count);      // slot 11 (+44)
    virtual int _M_xsputnc(signed char character, int count);    // slot 12 (+48)
    int sputn(const C* text, int count) { return xsputn(text, count); }
    int _M_sputnc(signed char character, int count) { return _M_xsputnc(character, count); }

protected:
    basic_streambuf()
        : _M_gbegin(0), _M_gnext(0), _M_gend(0), _M_pbegin(0), _M_pnext(0), _M_pend(0) {}
    C* _M_gbegin;
    C* _M_gnext;
    C* _M_gend;
    C* _M_pbegin;
    C* _M_pnext;
    C* _M_pend;
    locale _M_locale;
};
template <class C, class Traits, class A>
class basic_stringbuf : public basic_streambuf<C, Traits> {
public:
    explicit basic_stringbuf(int mode) : _M_mode(mode) {}
    virtual ~basic_stringbuf();

private:
    int _M_mode;                         // +32
    basic_string<C, Traits, A> _M_str;   // +36
    C _M_Buf[8];
};
template <class C, class Traits> class basic_ostream;
}  // namespace std
namespace stlp_priv {
template <class C, class Traits> bool __init_bostr(std::basic_ostream<C, Traits>& stream);
template <class C, class Traits, class Number>
std::basic_ostream<C, Traits>& __put_num(std::basic_ostream<C, Traits>& stream, Number value);
}  // namespace stlp_priv
namespace std {
template <class C, class Traits>
class basic_istream : virtual public basic_ios<C, Traits> {
public:
    virtual ~basic_istream();

protected:
    explicit basic_istream(basic_streambuf<C, Traits>* buffer) : _M_gcount(0) { this->init(buffer); }
    int _M_gcount;
};
template <class C, class Traits>
class basic_ostream : virtual public basic_ios<C, Traits> {
public:
    class sentry {
    public:
        explicit sentry(basic_ostream& stream)
            : _M_str(stream), _M_ok(stlp_priv::__init_bostr(stream)) {}
        ~sentry()
        {
            if (_M_str.flags() & ios_base::unitbuf)
                _M_str.flush();
        }
        operator bool() const { return _M_ok; }

    private:
        basic_ostream& _M_str;
        bool _M_ok;
    };
    virtual ~basic_ostream();
    basic_ostream& operator<<(int value)
    {
        return stlp_priv::__put_num(*this, static_cast<long>(value));
    }
    basic_ostream& flush();
    void _M_put_nowiden(const C* text)
    {
        sentry guard(*this);
        if (guard) {
            bool failed = true;
            int count = strlen(text);
            int padding = this->width() > count ? this->width() - count : 0;
            if (padding == 0) {
                failed = this->rdbuf()->sputn(text, count) != count;
            } else if ((this->flags() & ios_base::adjustfield) == ios_base::left) {
                failed = this->rdbuf()->sputn(text, count) != count;
                failed = failed || this->rdbuf()->_M_xsputnc(this->fill(), padding) != padding;
            } else {
                failed = this->rdbuf()->_M_xsputnc(this->fill(), padding) != padding;
                failed = failed || this->rdbuf()->sputn(text, count) != count;
            }
            this->width(0);
            if (failed)
                this->setstate(ios_base::failbit);
        }
    }

protected:
    explicit basic_ostream(basic_streambuf<C, Traits>* buffer) { this->init(buffer); }
};
template <class Traits>
inline basic_ostream<char, Traits>& operator<<(basic_ostream<char, Traits>& stream, const char* text)
{
    stream._M_put_nowiden(text);
    return stream;
}
template <class C, class Traits, class A>
basic_ostream<C, Traits>& operator<<(basic_ostream<C, Traits>& stream,
                                     const basic_string<C, Traits, A>& text);
// Retail calls GCC's clone of basic_iostream(basic_streambuf*) for the null buffer
// that basic_stringstream passes (0x29756c). Here the constructor is written for
// that argument and kept out of line. Declared in local_extras.
template <class C, class Traits>
class basic_iostream : public basic_istream<C, Traits>, public basic_ostream<C, Traits> {
public:
    virtual ~basic_iostream();

protected:
    __attribute__((noinline)) basic_iostream()
        : basic_istream<C, Traits>(0), basic_ostream<C, Traits>(0)
    {
        this->init(0);
    }
};
template <class C, class Traits, class A>
class basic_stringstream : public basic_iostream<C, Traits> {
public:
    explicit basic_stringstream(int mode = 0x18) : _M_buf(mode) { this->init(&_M_buf); }
    virtual ~basic_stringstream();
    basic_string<C, Traits, A> str() const;

private:
    basic_stringbuf<C, Traits, A> _M_buf;
};
typedef basic_stringstream<char, char_traits<char>, allocator<char> > stringstream;
}  // namespace std
extern template class std::basic_ios<char, std::char_traits<char> >;
extern template class std::basic_streambuf<char, std::char_traits<char> >;
extern template class std::basic_stringbuf<char, std::char_traits<char>, std::allocator<char> >;
extern template class std::basic_istream<char, std::char_traits<char> >;
extern template class std::basic_ostream<char, std::char_traits<char> >;
extern template class std::basic_stringstream<char, std::char_traits<char>, std::allocator<char> >;

class CGameFactory : public glitch::collada::CColladaFactory {
public:
    static CGameFactory* getInstance();
};
class CLightFactory : public glitch::collada::CColladaFactory {
public:
    static CLightFactory* getInstance();
};
class WorldDescriptor {
public:
    explicit WorldDescriptor(const char* name);
    ~WorldDescriptor();
    int flags;
    char* names[3];
    int unknown16;
    char* unknown20;
};
class BulletTraceManager {
public:
    BulletTraceManager();
    unsigned char storage[0x308];
};
class CustomSkyBoxSceneNode {
public:
    CustomSkyBoxSceneNode(const char* texture, int id);
    unsigned char storage[0x594];
};
// Only the slot that load calls after reading a compiled batch.
class LoadedBatchView {
public:
    virtual void s0();  virtual void s1();  virtual void s2();  virtual void s3();
    virtual void s4();  virtual void s5();  virtual void s6();  virtual void s7();
    virtual void s8();  virtual void s9();  virtual void s10(); virtual void s11();
    virtual void s12(); virtual void s13(); virtual void s14(); virtual void s15();
    virtual void s16(); virtual void s17(); virtual void s18(); virtual void s19();
    virtual void s20(); virtual void s21(); virtual void s22(); virtual void s23();
    virtual void s24(); virtual void s25(); virtual void s26(); virtual void s27();
    virtual void s28(); virtual void s29(); virtual void s30(); virtual void s31();
    virtual void s32(); virtual void s33(); virtual void s34(); virtual void s35();
    virtual void s36(); virtual void s37(); virtual void s38(); virtual void s39();
    virtual void s40(); virtual void s41(); virtual void s42(); virtual void s43();
    virtual void s44(); virtual void s45(); virtual void s46(); virtual void s47();
    virtual void s48(); virtual void s49(); virtual void s50(); virtual void s51();
    virtual void s52(); virtual void s53(); virtual void s54(); virtual void s55();
    virtual void s56(); virtual void s57(); virtual void s58(); virtual void s59();
    virtual void s60(); virtual void s61(); virtual void s62(); virtual void s63();
    virtual void onLoaded();             // slot 64 (+0x100)
};
class Weapon;
class WeaponManager {
public:
    void init();
    void unlimitedAmmo(WeaponInfos& infos, bool unlimited);
    void addWeapon(Weapon* weapon, WeaponInfos& infos);
    static WeaponManager* const s_weaponManager;
};
class GSLoading { public: static void setGameLoaded(bool loaded); };
struct MemBlock;
MemBlock* StartBlock(unsigned int size, char* buffer);
void EndBlock(MemBlock* block);
void PrintMemStats();
float GetLowResFarPlane();
void PostBatchCompilationStep(boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh);
extern int LoadingPercents[16];
extern bool gUseBatching;
extern bool gUseDynamicLights;
extern bool gDrawWaterNear;
extern bool g_loadBatch;
extern bool g_isLoadingBatch;
extern bool g_useMetro;
extern const char* g_batchFileName;
// Layouts read from the stack offsets and allocation sizes in retail load.
typedef char BasicIosSize[sizeof(std::basic_ios<char, std::char_traits<char> >) == 0x6c ? 1 : -1];
typedef char StringStreamSize[sizeof(std::stringstream) == 0xbc ? 1 : -1];
typedef char CustomBatchMeshSize[sizeof(CCustomBatchMeshExt) == 0x88 ? 1 : -1];
typedef char TrailMgrSize[sizeof(TrailMgr) == 0x174 ? 1 : -1];
typedef char CustomResFactorySize[sizeof(CCustomResFactory) == 4 ? 1 : -1];
template <class T> inline void SafeDeleteArray(T*& pointer)
{
    if (pointer)
        delete[] pointer;
    pointer = 0;
}

// Names and files used by load. Each string has its own section because the linker
// pooled three of them into other files.
static const char waterSceneFile[]
    __attribute__((section(".rodata._ZL14waterSceneFile"))) = "./miami_water.bdae";
static const char oceanSceneFile[] __attribute__((section(".rodata._ZL14oceanSceneFile"))) = "./ocean.bdae";
static const char oceanMeshName[] __attribute__((section(".rodata._ZL13oceanMeshName"))) = "ocean_lo-mesh";
static const char citySceneFile[] __attribute__((section(".rodata._ZL13citySceneFile"))) = "./miami.bdae";
static const char sunSceneFile[] __attribute__((section(".rodata._ZL12sunSceneFile"))) = "sun.bdae";
static const char sunDummyName[] __attribute__((section(".rodata._ZL12sunDummyName"))) = "sun_dummy-node";
static const char moonDummyName[] __attribute__((section(".rodata._ZL13moonDummyName"))) = "moon_dummy-node";
static const char nameSeparator[] __attribute__((section(".rodata._ZL13nameSeparator"))) = "_";
static const char litTexturedName[]
    __attribute__((section(".rodata._ZL15litTexturedName"))) = "LIT_TEXTURED_BACKFACE_CULLING";
static const char alphaAtlasName[] __attribute__((section(".rodata._ZL14alphaAtlasName"))) = "alpha_atlas";
static const char vegetationName[] __attribute__((section(".rodata._ZL14vegetationName"))) = "vegetation";
static const char glowEffectName[] __attribute__((section(".rodata._ZL14glowEffectName"))) = "gloweffect";
static const char fenceName[] __attribute__((section(".rodata._ZL9fenceName"))) = "fence02";
static const char metroMoverName[] __attribute__((section(".rodata._ZL14metroMoverName"))) = "MetroMover_00";
static const char lowResCityFile[]
    __attribute__((section(".rodata._ZL14lowResCityFile"))) = "./miami_lod.bdae";
static const char navMeshFile[]
    __attribute__((section(".rodata._ZL11navMeshFile"))) = "./nav_mesh_arrays.bin";
static const char skyBackgroundFile[]
    __attribute__((section(".rodata._ZL17skyBackgroundFile"))) = "./backgroundtex.tga";
static const char sunGlowFile[] __attribute__((section(".rodata._ZL11sunGlowFile"))) = "./add-glow.tga";
static const char moonGlowFile[]
    __attribute__((section(".rodata._ZL12moonGlowFile"))) = "./add-glow-moon.tga";
static const char playerObjectName[] __attribute__((section(".rodata._ZL16playerObjectName"))) = "Johnny_00";
static const char missionsFile[] __attribute__((section(".rodata._ZL12missionsFile"))) = "./Missions.gmap";
static const char highlightsFile[]
    __attribute__((section(".rodata._ZL14highlightsFile"))) = "./Highlights.array";
static const char bloodPuddleFile[]
    __attribute__((section(".rodata._ZL15bloodPuddleFile"))) = "./blood_puddle.bdae";
static const char bloodParticlesFile[]
    __attribute__((section(".rodata._ZL18bloodParticlesFile"))) = "./p_blood_00.bdae";
static const char waterParticlesFile[]
    __attribute__((section(".rodata._ZL18waterParticlesFile"))) = "./p_water_00.bdae";

// Runs one step of the loading sequence and returns the next one.
int GS3DStuff::load(int step, int& percent)
{
    using namespace glitch;
    Application* application = Application::GetInstance();
    DeviceView* device = application->device;
    video::IVideoDriver* driver = device->driver;
    CCustomSceneManager* scene = device->sceneManager;
    if (step == 0)
        PrintMemStats();
    if (step > 0) {
        percent += LoadingPercents[step - 1];
        LoadingPercents[step - 1] = 0;
    }
    CHudManager* hud = CHudManager::s_hudManager;
    hud->showRetro(false);
    switch (step) {
    case 0:
        SceneNodeManager::getInstance()->setup();
        return 1;
    case 1:
        driver->setOption(0x100, true);
        driver->setOption(0x10, true);
        driver->textureManager->flags &= ~1u;
        s_customResFactory = new (gs3dStuffSource, 0x557, 1) CCustomResFactory;
        collada::CResFileManager::Inst->factory = s_customResFactory;
        s_lastTime = device->timer->getTime();
        application->targetFrameRate = 100;
        return 2;
    case 2:
        GameObjectManager::Setup();
        LevelObject::setup();
        s_cityPartsNum = loadCityDesc(s_cityParts);
        s_curCityPart = 0;
        s_curCityStep = 0;
        city = 0;
        return 3;
    case 3: {
        WorldDescriptor world(s_cityParts[s_curCityPart]);
        if (s_curCityStep == 0) {
            loadCityVisual(world);
            ++s_curCityPart;
        } else {
            loadCityGameObjects(world, true);
            ++s_curCityPart;
        }
        if (s_curCityPart >= s_cityPartsNum) {
            s_curCityPart = 0;
            ++s_curCityStep;
        }
        if (s_curCityPart < s_cityPartsNum && s_curCityStep <= 1)
            return 3;
        return 4;
    }
    case 4: {
        CameraManager::getInstance();
        CameraManager::getInstance()->camera->setFarValue(static_cast<float>(gPhonePerf.value12));
        CStreamTextureManager::Get()->Init();
        PrintMemStats();
        gWaterScene = collada::CColladaDatabase::constructScene(driver, waterSceneFile,
                                                                CLightFactory::getInstance());
        if (gWaterScene)
            scene->root->addChild(gWaterScene);
        gOceanScene = collada::CColladaDatabase::constructScene(driver, oceanSceneFile,
                                                                CGameFactory::getInstance());
        {
            SceneNodeVector nodes;
            gOceanScene->getSceneNodesFromType(scene::ESNT_COLLADA_MESH, nodes);
            for (unsigned int i = 0; i < nodes.size(); ++i) {
                boost::intrusive_ptr<video::CMaterial> material =
                    reinterpret_cast<collada::CMeshSceneNode*>(nodes[i])->getMaterial(0);
                const unsigned char technique = material->getTechnique();
                video::SRenderPass* pass = material->getMaterialRenderer()->techniques[technique].passes;
                const unsigned int state = pass->state;
                pass->state = state & ~0x1000000u;
                if (state & 0x1000000u)
                    pass->dirty = true;
            }
            scene::ISceneNode* ocean = gOceanScene->getSceneNodeFromUID(oceanMeshName);
            if (ocean) {
                boost::intrusive_ptr<video::CMaterial> material =
                    reinterpret_cast<collada::CMeshSceneNode*>(ocean)->getMaterial(0);
                ocean->setAutomaticCulling(0x8c);
                gOceanScene2 = collada::CColladaDatabase::constructScene(driver, oceanSceneFile,
                                                                         CGameFactory::getInstance());
                scene->root->addChild(gOceanScene2);
                gDrawWaterNear = false;
                ocean = gOceanScene2->getSceneNodeFromUID(oceanMeshName);
                material = reinterpret_cast<collada::CMeshSceneNode*>(ocean)->getMaterial(0);
                ocean->setAutomaticCulling(0x8c);
            }
        }
        if (!g_loadBatch) {
            city = collada::CColladaDatabase::constructScene(driver, citySceneFile,
                                                             CGameFactory::getInstance());
            SceneNodeVector lights;
            city->getSceneNodesFromType(scene::ESNT_LIGHT, lights);
            for (int i = 0; static_cast<unsigned int>(i) < lights.size(); ++i)
                lights[i]->setVisible(false);
        }
        sunNode = reinterpret_cast<scene::ISceneNode*>(
            new (gs3dStuffSource, 0x5e5, 1) scene::CDummyTransformationSceneNode(0));
        moonNode = reinterpret_cast<scene::ISceneNode*>(
            new (gs3dStuffSource, 0x5e6, 1) scene::CDummyTransformationSceneNode(0));
        scene::ISceneNode* sun = 0;
        scene::ISceneNode* moon = 0;
        if (gUseDynamicLights) {
            lightNode = collada::CColladaDatabase::constructScene(driver, sunSceneFile, true,
                                                                  CLightFactory::getInstance());
            usedLightNode = reinterpret_cast<scene::ISceneNode*>(
                new (gs3dStuffSource, 0x5ec, 1) scene::CLightSceneNode(true));
            scene->root->addChild(lightNode);
            scene->root->addChild(usedLightNode);
            sun = lightNode->getSceneNodeFromUID(sunDummyName);
            moon = lightNode->getSceneNodeFromUID(moonDummyName);
        } else if (!g_loadBatch) {
            sun = city->getSceneNodeFromUID(sunDummyName);
            moon = city->getSceneNodeFromUID(moonDummyName);
        }
        if (sun)
            sun->addChild(sunNode);
        if (moon)
            moon->addChild(moonNode);
        DayTime::init();
        return 5;
    }
    case 5:
        if (gUseBatching) {
            s_batchMesh = new (gs3dStuffSource, 0x616, 1) CCustomBatchMeshExt(0x30);
            boost::intrusive_ptr<scene::CBatchMesh> batchMesh(s_batchMesh);
            const core::dimension2d<unsigned int> cellSize(48, 48);
            s_batchSceneNode = new (gs3dStuffSource, 0x618, 1)
                CCustomBatchGridSceneNode(cellSize, 2, -1, batchMesh);
            scene->root->addChild(reinterpret_cast<scene::ISceneNode*>(s_batchSceneNode));
            if (g_loadBatch) {
                io::IReadFile* file = device->fileSystem->createAndOpenFile(g_batchFileName);
                g_isLoadingBatch = true;
                s_batchMesh->load(file, driver, device->fileSystem, 0, CGameFactory::getInstance());
                g_isLoadingBatch = false;
                // Every textured material gets a renderer named after its texture.
                for (int i = 0; static_cast<unsigned int>(i) < s_batchMesh->getMaterialCount(); ++i) {
                    video::CMaterial* material = s_batchMesh->getMaterial(i).get();
                    boost::intrusive_ptr<video::ITexture> texture;
                    material->getParameter(
                        material->getMaterialRenderer()->getParameterID(video::ESPT_TEXTURE, 0), 0, texture);
                    if (texture) {
                        std::string name(GetVideoDriver()->textureManager->getName(texture->id));
                        std::stringstream stream;
                        stream << name << nameSeparator << i;
                        const unsigned int id = CreateMaterialRenderer(litTexturedName,
                                                                       ECMT_LIT_TEXTURED_BACKFACE_CULLING);
                        boost::intrusive_ptr<video::CMaterial> replacement = video::CMaterial::allocate(
                            Application::GetInstance()->device->driver->materialRendererManager
                                ->getMaterialRenderer(id), 0, 0);
                        replacement->setParameter(
                            replacement->getMaterialRenderer()->getParameterID(video::ESPT_COLOR, 0), 0,
                            video::SColor(255, 255, 255, 255));
                        replacement->setParameter(
                            replacement->getMaterialRenderer()->getParameterID(
                                static_cast<video::E_SHADER_PARAMETER_TYPE>(5), 0), 0,
                            video::SColor(255, 255, 255, 255));
                        replacement->setParameter(
                            replacement->getMaterialRenderer()->getParameterID(video::ESPT_TEXTURE, 0), 0,
                            texture);
                        if (!strstr(stream.str().c_str(), alphaAtlasName)
                            && !strstr(stream.str().c_str(), vegetationName)
                            && !strstr(stream.str().c_str(), glowEffectName)
                            && !strstr(stream.str().c_str(), fenceName)
                            && !strstr(stream.str().c_str(), metroMoverName)) {
                            s_batchMesh->setMaterial(
                                i, replacement, boost::intrusive_ptr<video::CMaterialVertexAttributeMap>());
                            const unsigned char technique = replacement->getTechnique();
                            video::SRenderPass* pass =
                                replacement->getMaterialRenderer()->techniques[technique].passes;
                            const unsigned int state = pass->state;
                            pass->state = state | 0x200000;
                            if (!(state & 0x200000))
                                pass->dirty = true;
                        }
                    }
                }
                // The file stores each neon target as a compile segment index.
                char* it = s_batchMesh->segments;
                const int stride = s_batchMesh->segmentStride;
                for (; it != s_batchMesh->getSegmentsEnd(); it += stride) {
                    const scene::CBatchMesh::SSegment* segment =
                        reinterpret_cast<const scene::CBatchMesh::SSegment*>(it);
                    boost::intrusive_ptr<IReferenceCounted> buffer(
                        s_batchMesh->batches[(*segment->compileSegments)[segment->index].batch].buffer);
                    boost::intrusive_ptr<video::CMaterial> material =
                        s_batchMesh->getMaterial((*segment->compileSegments)[segment->index].batch);
                    boost::intrusive_ptr<video::CMaterialRenderer> renderer = material->getMaterialRenderer();
                    scene::CBatchMesh* mesh = s_batchMesh.get();
                    const int offset = mesh->segmentStride * segment->index;
                    SSegmentExt* extension = *reinterpret_cast<SSegmentExt**>(mesh->segments + offset + 44);
                    if (extension) {
                        const int target = reinterpret_cast<int>(extension->target);
                        if (target)
                            extension->target = mesh->getCompiledSegment(target);
                    }
                }
                reinterpret_cast<IReferenceCounted*>(file)->drop();
            }
            if (g_loadBatch) {
                reinterpret_cast<LoadedBatchView*>(s_batchSceneNode)->onLoaded();
                reinterpret_cast<scene::ISceneNode*>(s_batchSceneNode)->drop();
            } else {
                reinterpret_cast<scene::ISceneNode*>(s_batchSceneNode)->drop();
                SCustomBatchCompileCallback callback(reinterpret_cast<scene::CSceneManager*>(scene));
                scene->cullBatch = false;
                scene->root->addChild(city);
                city->drop();
                scene->compileBatch(scene->root, reinterpret_cast<scene::ISceneNode*>(s_batchSceneNode), 0,
                                    &callback, 0);
                PostBatchCompilationStep(s_batchMesh);
                s_batchMesh->quantizeComponents(false, false, driver);
                scene->cullBatch = true;
                city->remove();
            }
            s_batchSceneNode->buildMaterialList();
            StreamTextureList& textures = CStreamTextureManager::Get()->getPoolableTextures();
            for (int i = 0; static_cast<unsigned int>(i) < textures.size(); ++i) {
                for (int j = 0; static_cast<unsigned int>(j) < s_batchMesh->getMaterialCount(); ++j) {
                    video::CMaterial* material = s_batchMesh->getMaterial(j).get();
                    boost::intrusive_ptr<video::ITexture> texture;
                    material->getParameter(
                        material->getMaterialRenderer()->getParameterID(video::ESPT_TEXTURE, 0), 0, texture);
                    if (textures[i]->getPoolTexture() == texture.get()) {
                        textures[i]->setPoolMaterial(material);
                        textures[i]->setPoolMaterialID(j);
                        break;
                    }
                }
            }
        } else {
            scene->root->addChild(city);
        }
        return 6;
    case 6:
        city = collada::CColladaDatabase::constructScene(driver, lowResCityFile,
                                                         CGameFactory::getInstance());
        scene->setLowResCity(city);
        scene->getLowResCitySceneManager()->setNearPlane(GetLowResFarPlane());
        scene->setOcean(gOceanScene);
        PrintMemStats();
        return 7;
    case 7:
        PhysicAttributes::LoadArrays(navMeshFile);
        PhysicAttributes::InitWorld();
        m_envZoneMgr = new (gs3dStuffSource, 0x715, 1) EnvZoneMgr();
        EnvZoneMgr::Get()->StartAmbientSound();
        WeaponManager::s_weaponManager->init();
        BehaviorManager::setup();
        Character::loadAnimationFiles();
        gom = GameObjectManager::s_gom;
        for (int i = 0; i < s_cityPartsNum; ++i) {
            WorldDescriptor world(s_cityParts[i]);
            loadCityGameObjects(world, false);
            SafeDeleteArray(s_cityParts[i]);
        }
        SafeDeleteArray(s_cityParts);
        SpawnPoint::CreateAllSpawnInstances();
        SideMissionManager::init();
        return 8;
    case 8:
        SpawnZone::PostLoadAll();
        return 9;
    case 9:
        driver->setOption(0x10, false);
        skyBox = reinterpret_cast<scene::ISceneNode*>(
            new (gs3dStuffSource, 0x763, 1) CustomSkyBoxSceneNode(skyBackgroundFile, 0));
        scene->root->addChild(skyBox);
        driver->setOption(0x10, true);
        return 10;
    case 10:
        sunGlow = SunMoonSetup(reinterpret_cast<scene::CSceneManager*>(scene), sunNode, sunGlowFile);
        moonGlow = SunMoonSetup(reinterpret_cast<scene::CSceneManager*>(scene), moonNode,
                                moonGlowFile);
        return 11;
    case 11: {
        Player* player = static_cast<Player*>(
            reinterpret_cast<LevelObject*>(ScriptManager::getInstance()->findObject(playerObjectName)));
        player->p4();
        player->getController()->setBehavior(BehaviorManager::PLAYER);
        Player::s_player = player;
        Player::s_defaultPlayer = player;
        WeaponManager::s_weaponManager->unlimitedAmmo(player->getWeaponInfos(), false);
        GameObjectManager::s_gom->AddGameObject(Player::s_player);
        LevelObject* followed = Player::s_player;
        MiniMap* map = hud->miniMap;
        if (map)
            map->setFollowedObject(followed);
        return 12;
    }
    case 12: {
        for (int list = 0; list < 3; ++list) {
            for (LevelObject* object = gom->GetFirst(list); object; object = object->m_next) {
                switch (object->getType()) {
                case 7:
                    WeaponManager::s_weaponManager->addWeapon(reinterpret_cast<Weapon*>(object),
                                       Player::s_player->getWeaponInfos());
                    break;
                case 8:
                    object->unknownVirtual44();
                    break;
                case 24:
                    if (object->value80 == 5) {
                        MiniMap* map = hud->miniMap;
                        if (map)
                            map->registerForMapTracking(object, false);
                    }
                    break;
                }
                CleanNode(object->sceneNode);
            }
        }
        return 13;
    }
    case 13: {
        GSLoading::setGameLoaded(true);
        ScriptManager* scripts = ScriptManager::getInstance();
        ScriptManager::debugOn = false;
        static bool sAlreadyLoaded = false;
        if (!sAlreadyLoaded) {
            static char sStoryBuffer[768000];
            MemBlock* block = StartBlock(sizeof(sStoryBuffer), sStoryBuffer);
            StoryManager::getInstance()->state->load(missionsFile);
            scripts->loadScripts();
            scripts->loadDialogSounds();
            if (block)
                EndBlock(block);
            scripts->loadProps();
            sAlreadyLoaded = true;
        }
        LevelObject::loadHighlights(highlightsFile);
        Character::loadBloodObjects(bloodPuddleFile, bloodParticlesFile);
        Character::loadWaterObjects(waterParticlesFile, waterParticlesFile);
        CameraManager::getInstance();
        BehaviorManager::getInstance()->resolveScripts();
        return 14;
    }
    case 14:
        s_bulletManager = new (gs3dStuffSource, 0x7f2, 1) BulletTraceManager();
        scene->root->addChild(reinterpret_cast<scene::ISceneNode*>(s_bulletManager));
        reinterpret_cast<scene::ISceneNode*>(s_bulletManager)->drop();
        s_TrailMgr = new (gs3dStuffSource, 0x7f5, 1) TrailMgr();
        s_TrailMgr->Init(4, 60, 0, 600, 25.0f, 0.15f);
        WantedLevelManager::getInstance();
        return 15;
    case 15: {
        if (!ScriptManager::getInstance()->isInCinematic())
            hud->activateScreen();
        else
            hud->deactivateScreen();
        application->SetDrawAll(true);
        CControlManager* controls = Application::GetInstance()->controlManager;
        controls->init();
        if (controls->isLocked())
            controls->unlock();
        const int playlist = MenuManager::getInstance()->getPlaylist();
        if (playlist >= -1) {
            SoundManager::getInstance()->useIPodRadio();
            SoundManager::getInstance()->setPlaylist(playlist);
        }
        if (g_useMetro) {
            m_metroMgr = new (gs3dStuffSource, 0x83b, 1) MetroManager();
            m_metroMgr->init();
        }
        hud->enable();
        return 16;
    }
    }
    return 16;
}

// Uncredited stand-in (local_extras) for the vector's out-of-line growth, the
// retail LOCAL IPA-CP clone of _M_insert_overflow at 0x293b74 (86 bytes). The
// retail body is not reproduced.
void insertSceneNodeOverflow(NodeVector*, glitch::scene::ISceneNode**,
                             glitch::scene::ISceneNode* const&)
{
}

// Uncredited stand-in (local_extras) for the clone of the body vector's sized constructor.
BodyVector* constructEmptyBodyVector(BodyVector* vector)
{
    vector->first = 0;
    vector->last = 0;
    vector->limit = 0;
    b2Body** storage = static_cast<b2Body**>(CustomAlloc(0));
    vector->first = storage;
    vector->last = storage;
    vector->limit = storage;
    return vector;
}

// Uncredited stand-ins (local_extras) for the growth clones of the line buffers. The
// retail bodies are not reproduced.
void insertPositionOverflow(glitch::core::vector3d<float>*, const glitch::core::vector3d<float>&,
                            unsigned int, bool)
{
}

void insertColorOverflow(glitch::video::SColor*, const glitch::video::SColor&, unsigned int, bool)
{
}

void insertIndexOverflow(unsigned short*, const unsigned short&, unsigned int, bool)
{
}

// Finds the configuration of ./PhonePerformanceSelector.array that lists the
// phone name (compared without case) and stores its index in s_perfConfig, or 0.
void GS3DStuff::setPerformanceType(const char* phone)
{
    ResStream buffer(phonePerformanceFile, 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    const int configCount = stream.ReadInt();
    s_perfConfig = 0;
    for (int config = 0; config < configCount; ++config) {
        bool found = false;
        const int phoneCount = stream.ReadInt();
        for (int i = 0;; ++i) {
            if (i >= phoneCount)
                break;
            char* name = stream.ReadAndAllocateString();
            if (glf::Stricmp(phone, name) == 0) {
                s_perfConfig = config;
                delete[] name;
                found = true;
                break;
            }
            delete[] name;
        }
        if (found)
            break;
    }
    stream.Close();
    buffer.Close();
}

// ---------------------------------------------------------------------------
// Data of this file, in retail .bss order. Its initialised data follows.
// Types of variables that no function here uses are taken from their size.

bool gUseCustomLights;
bool gDebugCharacter;
bool gDebugPlayer;
bool gDebugTestRay;
bool gDebugPathFinding;
bool gDebugNPCAttackRange;
bool gDebugGuard;
bool gDebugPlayerCover;
bool gDebugNPCCover;
bool gDebugCollision;
bool gDebugBoundingBoxes;
BulletTraceManager* GS3DStuff::s_bulletManager;
TrailMgr* GS3DStuff::s_TrailMgr;
GameObjectManager* GS3DStuff::gom;
unsigned int GS3DStuff::s_lastTime;
unsigned int GS3DStuff::s_dt;
glitch::scene::CBillboardSceneNode* GS3DStuff::sunGlow;
glitch::scene::CBillboardSceneNode* GS3DStuff::moonGlow;
glitch::scene::ISceneNode* GS3DStuff::sunNode;
glitch::scene::ISceneNode* GS3DStuff::moonNode;
glitch::scene::ISceneNode* GS3DStuff::lightNode;
glitch::scene::ISceneNode* GS3DStuff::usedLightNode;
glitch::scene::ISceneNode* GS3DStuff::skyBox;
glitch::video::ITexture* GS3DStuff::skyBoxTexture;
NodeVector GS3DStuff::lightsNodes;
std::vector<glitch::core::vector3d<float>, GameAllocator<glitch::core::vector3d<float> > >
    GS3DStuff::BufferedLinePositions;
std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > GS3DStuff::BufferedLineColor;
std::vector<unsigned short, GameAllocator<unsigned short> > GS3DStuff::BufferedLineIndexes;
glitch::scene::ISceneNode* GS3DStuff::city;
glitch::scene::ISceneNode* gWaterScene;
glitch::scene::ISceneNode* gOceanScene;
glitch::scene::ISceneNode* gOceanScene2;
char** GS3DStuff::s_cityParts;
int GS3DStuff::s_curCityPart;
int GS3DStuff::s_cityPartsNum;
int GS3DStuff::s_curCityStep;
int GS3DStuff::s_perfConfig;
bool GS3DStuff::s_streamingDoneAlreadyCalled;
float gTimeAccumulator;
int gNumPhysicIteration;
PhonePerf gPhonePerf;
bool GS3DStuff::b_isAutoOri;
boost::intrusive_ptr<CCustomBatchMeshExt> GS3DStuff::s_batchMesh;
CCustomBatchGridSceneNode* GS3DStuff::s_batchSceneNode;
CCustomResFactory* GS3DStuff::s_customResFactory;
std::vector<Vehicle*, GameAllocator<Vehicle*> > GS3DStuff::s_vehicles;
std::vector<NPC*, GameAllocator<NPC*> > GS3DStuff::s_npcs;
std::vector<Player*, GameAllocator<Player*> > GS3DStuff::s_players;
glitch::scene::ISceneNode* gMiamiAnimScene;
std::map<std::string, unsigned int> g_neonNameMap;
std::map<std::string, std::string> g_neonSourceTarget;
MetroManager* GS3DStuff::m_metroMgr;
EnvZoneMgr* GS3DStuff::m_envZoneMgr;
int GS3DStuff::s_streamingState;
int GS3DStuff::s_streamingTimer;
int GS3DStuff::s_streamingDuration;
int GS3DStuff::s_streamingElapsed;
int Box2DUserInfo::sOffset;
int Box2DUserInfo::sWatermark;
char Box2DUserInfo::sBuffer[15000 * sizeof(Box2DUserInfo)];
int CollisionBodyDef::sOffset;
int CollisionBodyDef::sWatermark;
char CollisionBodyDef::sBuffer[15000 * sizeof(CollisionBodyDef)];
int SSegmentExt::sOffset;
int SSegmentExt::sWatermark;
char SSegmentExt::sBuffer[15000 * sizeof(SSegmentExt)];
int gNumCallAllStreamingDone;
bool g_isLoadingBatch;
bool gPayFine;
std::vector<SpawnZone*, GameAllocator<SpawnZone*> > gVisibleSpawnZones;
int g_numCapping;
int g_numSavedCapping;
int g_numLoadedCapping;
int gSegmentUid;
int gNumSegments;
int gMaxTarget;

// Initialised data, in retail order. The unit is built with -fno-data-sections, so each object names the
// section that places it at its retail address.
#define DATA_SECTION(mangled) __attribute__((section(".data." #mangled)))
#define RODATA_SECTION(mangled) __attribute__((section(".rodata." #mangled)))
bool gUseBatching DATA_SECTION(gUseBatching) = true;
bool gUseDynamicLights DATA_SECTION(gUseDynamicLights) = true;
float g_collisionFrontDistance DATA_SECTION(g_collisionFrontDistance) = 75.0f;
float g_collisionUpperDistance DATA_SECTION(g_collisionUpperDistance) = 125.0f;
int GS3DStuff::s_orientation DATA_SECTION(_ZN9GS3DStuff13s_orientationE) = 3;
// Share of the loading bar that each loading step adds, in percent.
int LoadingPercents[16] DATA_SECTION(LoadingPercents) = {5, 5, 10, 10, 10, 10, 8, 7, 7, 7, 7, 7, 7, 7, 7, 7};

const int Box2DUserInfo::sNum RODATA_SECTION(_ZN13Box2DUserInfo4sNumE) = 15000;
const int Box2DUserInfo::sSizeOfOne RODATA_SECTION(_ZN13Box2DUserInfo10sSizeOfOneE) = sizeof(Box2DUserInfo);
const int Box2DUserInfo::sBufferSize RODATA_SECTION(_ZN13Box2DUserInfo11sBufferSizeE) = sNum * sSizeOfOne;
char* Box2DUserInfo::sEndBuffer DATA_SECTION(_ZN13Box2DUserInfo10sEndBufferE) = sBuffer + sBufferSize;
const int CollisionBodyDef::sNum RODATA_SECTION(_ZN16CollisionBodyDef4sNumE) = 15000;
const int CollisionBodyDef::sSizeOfOne RODATA_SECTION(_ZN16CollisionBodyDef10sSizeOfOneE) = sizeof(CollisionBodyDef);
const int CollisionBodyDef::sBufferSize RODATA_SECTION(_ZN16CollisionBodyDef11sBufferSizeE) = sNum * sSizeOfOne;
char* CollisionBodyDef::sEndBuffer DATA_SECTION(_ZN16CollisionBodyDef10sEndBufferE) = sBuffer + sBufferSize;
const int SSegmentExt::sNum RODATA_SECTION(_ZN11SSegmentExt4sNumE) = 15000;
const int SSegmentExt::sSizeOfOne RODATA_SECTION(_ZN11SSegmentExt10sSizeOfOneE) = sizeof(SSegmentExt);
const int SSegmentExt::sBufferSize RODATA_SECTION(_ZN11SSegmentExt11sBufferSizeE) = sNum * sSizeOfOne;
char* SSegmentExt::sEndBuffer DATA_SECTION(_ZN11SSegmentExt10sEndBufferE) = sBuffer + sBufferSize;

static const float physicsStep = 1.0f / 60.0f;

// Advances the world by the time since the last frame: managers, objects by
// kind, physics in fixed steps, then streaming.
void GS3DStuff::update(StateMachine* machine)
{
    using glitch::core::vector3d;
    Application* app = Application::GetInstance();
    b2World* world = PhysicAttributes::s_world;
    const unsigned int time = app->device->timer->getTime();
    s_dt = time - s_lastTime;
    if (s_streamingState)
        streamingUpdate(s_dt);
    DayTime::s_dayTime.update(s_dt);
    CHudManager* hud = CHudManager::s_hudManager;
    hud->screen->setupScreenZones();
    hud->showRetro(true);

    if (!ScriptManager::getInstance()->isInCinematic()) {
        if (StoryManager::getInstance()->s_bribeTimer != -9999) {
            if (StoryManager::getInstance()->s_bribeTimer > 0) {
                StoryManager::getInstance()->s_bribeTimer -= s_dt;
            } else {
                StateMachine::getInstance()->pushState<GSBustedMenu>();
                StoryManager::getInstance()->s_bribeTimer = -9999;
            }
        }
    }
    if (!ScriptManager::getInstance()->isInCinematic() && !StoryManager::getInstance()->state->flag32
        && IsAllStreamingDone()) {
        if (Player::s_player->isRichAsCroesus()) {
            GSFailure::s_bustedFineTimer = -9999;
            GSFailure::s_deadFineTimer = -9999;
        } else if (GSFailure::s_bustedFineTimer != -9999) {
            if (GSFailure::s_bustedFineTimer < 1700) {
                if (!gPayFine) {
                    Player::s_player->subCash(GSFailure::s_fine);
                    gPayFine = true;
                }
                if (!hud->isAnyMessageDisplayed())
                    hud->message196->setMessage(0x306f, 4000, MenuManager::TEXT_9);
            }
            GSFailure::s_bustedFineTimer -= s_dt;
            if (GSFailure::s_bustedFineTimer < 0) {
                GSFailure::s_bustedFineTimer = -9999;
                gPayFine = false;
            }
        } else if (GSFailure::s_deadFineTimer != -9999) {
            if (GSFailure::s_deadFineTimer < 1700) {
                if (!gPayFine) {
                    Player::s_player->subCash(GSFailure::s_fine);
                    gPayFine = true;
                }
                if (!hud->isAnyMessageDisplayed())
                    hud->message196->setMessage(0x306c, 4000, MenuManager::TEXT_9);
            }
            GSFailure::s_deadFineTimer -= s_dt;
            if (GSFailure::s_deadFineTimer < 0) {
                GSFailure::s_deadFineTimer = -9999;
                gPayFine = false;
            }
        }
    }

    SceneNodeManager::getInstance()->update(static_cast<int>(machine->getTimeStamp()));
    CameraManager::getInstance();
    EnvZoneMgr::Get()->Update(s_dt, CameraManager::getInstance()->getPosition());
    for (LevelObject* object = gom->GetFirst(1); object; object = object->m_next)
        object->update(s_dt);

    s_vehicles.eraseTail(s_vehicles._M_start, s_vehicles._M_finish);
    s_npcs.eraseTail(s_npcs._M_start, s_npcs._M_finish);
    s_players.eraseTail(s_players._M_start, s_players._M_finish);
    LevelObject* object = gom->GetFirst(0);
    while (object) {
        LevelObject* alive = checkForDespawn(object);
        if (!alive)
            break;
        if (alive != object) {
            object = alive;
            continue;
        }
        LevelObject* next = object->m_next;
        if (object->isVisible()
            || (GameObjectManager::isCharacter(object)
                && reinterpret_cast<Character*>(object)->isInAVehicle())) {
            if (GameObjectManager::isVehicle(object))
                s_vehicles.push_back(reinterpret_cast<Vehicle*>(object));
            else if (GameObjectManager::isCharacter(object)
                     && !reinterpret_cast<Character*>(object)->isPlayer())
                s_npcs.push_back(reinterpret_cast<NPC*>(object));
            else if (GameObjectManager::isCharacter(object)
                     && reinterpret_cast<Character*>(object)->isPlayer())
                s_players.push_back(
                    reinterpret_cast<Player*>(reinterpret_cast<char*>(object) - 4));
            else
                object->update(s_dt);
        }
        object = next;
    }

    for (int i = 0; static_cast<unsigned int>(i) < s_npcs.size(); ++i)
        reinterpret_cast<LevelObject*>(s_npcs[i])->update(s_dt);
    for (int i = 0; static_cast<unsigned int>(i) < s_players.size(); ++i)
        s_players[i]->update(s_dt);
    if (!StateMachine::s_isInMainMenu)
        Player::s_player->update(s_dt);
    if (Player::s_player->isDriving()) {
        const int type =
            reinterpret_cast<LevelObject*>(Player::s_player->getVehicle())->GetMetatype();
        if (type == 5 || type == 74 || type == 242)
            SideMissionManager::update(s_dt);
    }
    for (int i = 0; static_cast<unsigned int>(i) < s_vehicles.size(); ++i)
        reinterpret_cast<LevelObject*>(s_vehicles[i])->update(s_dt);

    if (g_useMetro)
        MetroManager::getInstance()->updatePrePhysics();
    gNumPhysicIteration = 0;
    unsigned int elapsed = s_dt;
    if (elapsed > gPhonePerf.value24)
        elapsed = gPhonePerf.value24;
    gTimeAccumulator += elapsed / 1000.0f;
    PhysicAttributes::s_waterDt += physicsStep;
    while (gTimeAccumulator >= physicsStep) {
        for (int i = 0; static_cast<unsigned int>(i) < s_vehicles.size(); ++i)
            s_vehicles[i]->updatePrePhysics(physicsStep);
        world->Step(physicsStep, 10);
        for (int i = 0; static_cast<unsigned int>(i) < s_vehicles.size(); ++i)
            s_vehicles[i]->updatePostStep();
        gTimeAccumulator -= physicsStep;
        ++gNumPhysicIteration;
    }

    for (int i = 0; static_cast<unsigned int>(i) < s_npcs.size(); ++i) {
        if (s_npcs[i] && reinterpret_cast<LevelObject*>(s_npcs[i])->isEnabled()
            && !s_npcs[i]->isInAVehicle() && !s_npcs[i]->hasFlag(0x10000) && s_npcs[i]->sceneNode) {
            s_npcs[i]->updateSceneNode();
            s_npcs[i]->physics->ResetPlaneGrounds();
        }
    }
    for (int i = 0; static_cast<unsigned int>(i) < s_players.size(); ++i) {
        if (s_players[i] && reinterpret_cast<LevelObject*>(s_players[i]->character())->isEnabled()
            && !s_players[i]->character()->isInAVehicle()
            && !s_players[i]->hasFlag(0x10000) && s_players[i]->sceneNode) {
            s_players[i]->character()->updateSceneNode();
            s_players[i]->physics->ResetPlaneGrounds();
        }
    }
    if (!Player::s_player->character()->isInAVehicle() && !Player::s_player->hasFlag(0x10000)) {
        Player::s_player->character()->updateSceneNode();
        Player::s_player->physics->ResetPlaneGrounds();
    }
    for (int i = 0; static_cast<unsigned int>(i) < s_vehicles.size(); ++i) {
        s_vehicles[i]->updatePostPhysics();
        s_vehicles[i]->physics->ResetPlaneGrounds();
    }
    if (g_useMetro)
        MetroManager::getInstance()->updatePostPhysics();

    if (!Player::s_player->character()->isInAVehicle())
        checkVehicleProximity(s_vehicles);
    checkPickableProximity();
    ScriptManager::getInstance()->update(s_dt);
    CameraManager::getInstance()->update(s_dt);
    WantedLevelManager::getInstance()->update(s_dt);
    s_TrailMgr->Update();
    SpawnPoint::UpdateSpawnCenters(s_dt);
    updateVisibility(s_dt);
    Lock::getInstance()->update();
    // The unsigned element count matters: its conversions decide the operand order of an earlier loop test.
    for (int i = 0; i < sizeof(PhysicAttributes::s_destructibleInfos) / sizeof(DestructibleInfo); ++i)
        PhysicAttributes::s_destructibleInfos[i].update(s_dt);

    if (!m_drawable) {
        if (m_value20 > 0) {
            m_drawable = true;
            EventManager::s_eventManager->attach(4, this);
        }
        ++m_value20;
    }

    // The first frame streams around the start position, with a larger budget.
    static bool isFirstFrame = true;
    vector3d<float> position = isFirstFrame
        ? vector3d<float>(63400.0f, 19300.0f, 0.0f)
        : app->device->sceneManager->activeCamera->getPosition();
    vector3d<float> direction = isFirstFrame
        ? vector3d<float>(63400.0f, 19300.0f, 0.0f)
        : app->device->sceneManager->activeCamera->getTarget();
    const glitch::scene::SViewFrustum* frustum =
        app->device->sceneManager->activeCamera->getViewFrustum();
    direction.normalize();
    direction *= 5000.0f;
    if (gUseBatching)
        updateStreaming(frustum, position);
    if (CStreamTextureManager::Get()->isActive())
        CStreamTextureManager::Get()->Update(isFirstFrame ? 5000000 : 5000);
    PhysicAttributes::UpdateManagedBroadPhase();
    isFirstFrame = false;
    s_lastTime = time;
    s_streamingDoneAlreadyCalled = false;
}
