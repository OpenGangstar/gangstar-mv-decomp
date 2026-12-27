// Vehicle.cpp: one source for the retail translation unit Vehicle.cpp (STT_FILE #14083),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the bodies of the former
// per-function units (VehicleAccelerateVelocity.cpp ... VehicleWheelEffects.cpp and
// EvVehicleDestroyed.cpp) on one class view. Functions appear in retail address order.
// Not selected here yet: Vehicle::WarmUp (still owned by the closed warmup-family
// profile) and the eleven retail-WEAK copies (the 2-byte Vehicle virtual stubs and the
// EvVehicleDestroyed/EvVehicleDeactivated D0/D1), which no matched code calls directly.
//
// Reconstructed from Miami retail assembly. Where an operation matches, names and
// shapes follow gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984
// (src/game/vehicles/Vehicle.cpp and the LevelObject declarations); the WCH MIT
// notice is retained at src/game/world/WCH-LICENSE.txt. Most bodies have no WCH
// counterpart and follow the Miami listing alone.
//
// Class view: one LevelObject (44 bytes, retail 52-slot vtable), one Vehicle
// (LevelObject + marker base at +44; virtual slots in retail _ZTV7Vehicle order) and
// one VehicleWheel (72 bytes). Offsets are those of the retail loads and stores; gaps
// are unobserved padding. Only consumed members are declared; no complete object size
// is claimed. grabSceneNode is declared first among Vehicle's virtuals: it is the key
// function, so this file emits _ZTV7Vehicle, as retail does.
//
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 vector3d, aabbox3d, matrix4 and color interfaces:
// partial value interfaces only, in the Miami glitch namespace.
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

extern "C" void* memcpy(void* destination, const void* source, unsigned int size);
extern "C" long lrand48();
extern "C" double sqrt(double);
extern "C" float sinf(float);
extern "C" void* memmove(void*, const void*, unsigned int);
extern "C" int strcmp(const char* a, const char* b);
extern "C" float __aeabi_fmul(float, float) __attribute__((const));

static inline int rand()
{
    return (int)lrand48();
}

class CCarMorphingMesh;

template<class T> inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
template<class T> inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template<class T> inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}

void* CustomAlloc(unsigned int size, const char* file, int line, int category);
void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int pool);
void operator delete(void*) throw();
void operator delete[](void*) throw();
inline void* operator new(unsigned int, void* where) { return where; }

// ---------------------------------------------------------------------------
// glitch (Miami's Irrlicht derivative): partial value types and node interfaces.

namespace boost {
template<bool B, class T = void> struct enable_if_c { typedef T type; };
template<class T> struct enable_if_c<false, T> {};
template<class Cond, class T = void> struct enable_if : public enable_if_c<Cond::value, T> {};
}

namespace glitch {
namespace core {
template<class T> class vector3d {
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
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    vector3d<T> operator/(T v) const
    {
        T i = (T)1.0 / v;
        return vector3d<T>(X * i, Y * i, Z * i);
    }
    T dotProduct(const vector3d<T>& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d<T> operator*(T v) const { return vector3d<T>(X * v, Y * v, Z * v); }
    vector3d<T>& normalize();
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
    void rotateXYBy(double degrees, const vector3d<T>& center);
    void rotateXZBy(double degrees, const vector3d<T>& center);
    void rotateYZBy(double degrees, const vector3d<T>& center);

    T X;
    T Y;
    T Z;
};

template<class T> struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
    bool isPointInside(const vector3d<T>& p) const
    {
        return p.X >= MinEdge.X && p.X <= MaxEdge.X && p.Y >= MinEdge.Y && p.Y <= MaxEdge.Y
            && p.Z >= MinEdge.Z && p.Z <= MaxEdge.Z;
    }
};

template<class T> class CMatrix4 {
public:
    CMatrix4(const CMatrix4<T>& other) : definitelyIdentityMatrix(false) { *this = other; }
    CMatrix4<T>& operator=(const CMatrix4<T>& other)
    {
        memcpy(M, other.M, 16 * sizeof(T) + 1);
        return *this;
    }
    const T& operator[](unsigned int index) const { return M[index]; }

    T M[16];
    bool definitelyIdentityMatrix;
};
typedef CMatrix4<float> matrix4;

class quaternion {
public:
    void toEulerDegree(vector3d<float>& euler) const;
};

// STLport-style list with a sentinel node; size() walks the list.
template<class T> struct list_node {
    list_node* next;
    list_node* prev;
    T value;
};

template<class T> class list {
public:
    const list_node<T>* begin() const { return head.next; }
    const list_node<T>* end() const { return reinterpret_cast<const list_node<T>*>(&head); }
    int size() const
    {
        int count = 0;
        const list_node<T>* node = begin();
        const list_node<T>* last = end();
        while (node != last) {
            node = node->next;
            ++count;
        }
        return count;
    }
    T front() const { return head.next->value; }

private:
    struct sentinel {
        list_node<T>* next;
        list_node<T>* prev;
    };
    sentinel head;
};
} // namespace core

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
}

namespace video {
class IVideoDriver;

class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : b(blue), g(green), r(red), a(alpha) {}

    unsigned char b, g, r, a;
};
} // namespace video

template<class T> class ISharedMemoryBlockHeader;

namespace core {
struct SSharedStringData {
    int referenceCount;
    char text[1];                           // +0x04
};
inline const char* c_str(const SSharedStringData* data) { return data ? data->text : 0; }
}

// Non-polymorphic here, with the vtable word spelled out: the retail virtual-base
// adjustment reads the vbase offset at vptr-12 (no vcall offset precedes it).
class IReferenceCounted {
public:
    bool drop() const;

    void* vtable;
    int referenceCount;    // +0x04
};

namespace video {
enum E_BUFFER_MAP_ACCESS { EBMA_READ = 3, EBMA_WRITE = 4 };

class IBuffer {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void commitMapped();            // +0x24

    void* map(E_BUFFER_MAP_ACCESS access);
    void unmap()
    {
        unsigned int count = mapState & 0x1f;
        if (count > 1) {
            mapState = (mapState & ~0x1f) | (count - 1);
            return;
        }
        if (flags & 0x20)
            commitMapped();
        mapState = 0;
    }

    int referenceCount;                     // +0x04
    unsigned char unobserved08[0x16 - 0x08];
    unsigned char flags;                    // +0x16
    unsigned char mapState;                 // +0x17, low 5 bits: map count
};

struct SVertexStream {
    template<class T> const T& getElement(const void* data, unsigned int index) const
    {
        return *reinterpret_cast<const T*>(static_cast<const char*>(data) + index * stride);
    }

    IBuffer* buffer;                        // +0x00
    int offset;                             // +0x04
    unsigned char unobserved08[0x0e - 0x08];
    unsigned short stride;                  // +0x0e
};

struct CVertexStreams {
    // The streams follow the header: position, texture coordinates, spare coordinates.
    SVertexStream* getStreams() { return reinterpret_cast<SVertexStream*>(this + 1); }
    SVertexStream* getStream(unsigned int index) { return getStreams() + index; }

    unsigned char unobserved0[8];
    unsigned int vertexCount;               // +0x08
    unsigned char streamCount;              // +0x0c
    unsigned char unobserved0d[0x14 - 0x0d];
};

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
    unsigned char unobserved4[0x10 - 0x04];
};

class CMaterialRenderer {
public:
    const SShaderParameterDef* getParameterDef(unsigned short index) const
    {
        return index < parameterCount ? &parameterDefs[index] : 0;
    }

    unsigned char unobserved0[0x0e];
    unsigned short parameterCount;          // +0x0e
    unsigned char unobserved10[0x20 - 0x10];
    SShaderParameterDef* parameterDefs;     // +0x20
};

// Not reference-counted through IReferenceCounted: retail keeps the count at +0.
class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    int referenceCount;
    CMaterialRenderer* renderer;            // +0x04
    unsigned char unobserved8[0x10 - 0x08];
    core::SSharedStringData* name;          // +0x10
};
}

namespace scene {
class IMesh;
class IMeshBuffer;
}

inline void intrusive_ptr_release(IReferenceCounted* object)
{
    object->drop();
}

inline void intrusive_ptr_release(video::IBuffer* buffer)
{
    reinterpret_cast<IReferenceCounted*>(buffer)->drop();
}

inline void intrusive_ptr_release(scene::IMeshBuffer* buffer)
{
    reinterpret_cast<IReferenceCounted*>(buffer)->drop();
}

inline void intrusive_ptr_release(scene::IMesh* mesh)
{
    reinterpret_cast<IReferenceCounted*>(mesh)->drop();
}
} // namespace glitch

namespace boost {
template<class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            ++px->referenceCount;
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            glitch::intrusive_ptr_release(px);
    }
    intrusive_ptr& operator=(const intrusive_ptr& rhs);
    intrusive_ptr& operator=(T* rhs)
    {
        intrusive_ptr(rhs).swap(*this);
        return *this;
    }
    T* get() const { return px; }
    T* operator->() const { return px; }
    void swap(intrusive_ptr& rhs)
    {
        T* tmp = px;
        px = rhs.px;
        rhs.px = tmp;
    }
    // Drops the held reference and clears the pointer (scene-node release order).
    void clear()
    {
        T* old = px;
        px = 0;
        if (old)
            old->drop();
    }

private:
    T* px;
};

// Material handles are released out of line (the retail copy lives in another TU).
template<> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
} // namespace boost

namespace glitch {
namespace video {
class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char* name, const char* group);
};

class IVideoDriver {
public:
    unsigned char unobserved0[0xe0];
    CTextureManager* textureManager;        // +0xe0
};

// Keeps a buffer mapped for the lifetime of the object.
template<E_BUFFER_MAP_ACCESS Access> class SMapBuffer {
public:
    explicit SMapBuffer(IBuffer* const& source) : buffer(source), data(source->map(Access)) {}
    ~SMapBuffer()
    {
        if (data)
            buffer.get()->unmap();
    }
    void* get() const { return data; }

private:
    boost::intrusive_ptr<IBuffer> buffer;
    void* data;
};
}

namespace scene {
class IMeshBuffer {
public:
    void* vtable;
    int referenceCount;                     // +0x04
    video::CVertexStreams* streams;         // +0x08
};

class IMesh {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual int getMeshBufferCount() const;                                  // +0x10
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(int index) const; // +0x14

    int referenceCount;                     // +0x04
};
}

namespace scene {
class ISceneNode;

class ITimelineController {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void setCurrentTime(int time);                     // +0x0c
    virtual void setClip(int index);                           // +0x10
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual int getCurrentClipIndex();                         // +0x38
    virtual void slot15();
    virtual void setLoop(bool loop);                           // +0x40
    virtual void slot17();
    virtual void setSpeed(float speed);                        // +0x48

    int unknown4;                                              // +0x04
    void (*callback)(ITimelineController*, void*);             // +0x08
    void* userData;                                            // +0x0c
    int startTime;                                             // +0x10
    int endTime;                                               // +0x14
};

class ISceneNodeAnimator : public virtual IReferenceCounted {
public:
    virtual void animateNode(ISceneNode* node, unsigned int timeMs);
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void setAnimationClip(int index);                  // +0x30
    virtual void slot13();
    virtual int getAnimationClipIndex(const char* name);       // +0x38
    virtual void slot15();
    virtual void slot16();
    virtual ITimelineController* getTimelineCtrl();            // +0x44
};

typedef core::list<ISceneNodeAnimator*> ISceneNodeAnimatorList;

class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void*);
    virtual unsigned int getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const core::aabbox3d<float>& getBoundingBox() const;             // +0x30
    virtual const core::aabbox3d<float>& getTransformedBoundingBox() const;   // +0x34
    virtual const core::matrix4& getAbsoluteTransformation() const;          // +0x38
    virtual void setAbsoluteTransformation(core::matrix4&);
    virtual core::matrix4 getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::matrix4&);
    virtual void setVisible(bool visible);                                   // +0x48
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char* getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(ISceneNode* child);                                // +0x5c
    virtual bool removeChild(ISceneNode* child);                             // +0x60
    virtual void slot25();
    virtual void slot26();
    virtual void addAnimator(ISceneNodeAnimator* animator);                  // +0x6c
    virtual void removeAnimator(ISceneNodeAnimator* animator);               // +0x70
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);   // +0x84
    virtual unsigned int getMaterialCount() const;                           // +0x88
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual int getType() const;                                             // +0xbc
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void setRenderingLayer(int layer);                               // +0xd4
    virtual void slot54();
    virtual void slot55();
    virtual void resetTransform(bool recursive);                             // +0xe0
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual boost::intrusive_ptr<IMesh> getMesh() const;                     // +0xf8

    core::vector3d<float> getAbsolutePosition() const;
    ISceneNode* getSceneNodeFromUID(const char* uid);
    const ISceneNodeAnimatorList& getAnimators() const;

    // The child list links the hook at +4 of each node.
    ISceneNode* getFirstChild() const
    {
        if (!firstChildHook)
            return 0;
        return reinterpret_cast<ISceneNode*>(firstChildHook - 4);
    }

    unsigned char unobserved4[0xf4 - 4];
    char* firstChildHook;                                                    // +0xf4
    unsigned char unobservedf8[0x11c - 0xf8];
    unsigned int flags;                                                      // +0x11c, bit 0 visible
};
} // namespace scene

namespace collada {
class CColladaFactory;

class CAnimator : public scene::ISceneNodeAnimator {};

// Iterator of the root node's list of morphing meshes. The constructor is written out: inlined, it
// ends the basic block, and the node pointer is loaded before the address of the result.
struct MorphingMeshIterator {
    explicit MorphingMeshIterator(const core::list_node<CCarMorphingMesh*>* node) : node(node) {}
    CCarMorphingMesh* operator*() const { return node->value; }

    const core::list_node<CCarMorphingMesh*>* node;
};

class CRootSceneNode : public scene::ISceneNode {
public:
    unsigned char unobserved120[0x164 - 0x120];
    CCarMorphingMesh* getMorphingMesh() const { return *MorphingMeshIterator(morphingMeshes.begin()); }

    core::list<CCarMorphingMesh*> morphingMeshes;  // +0x164, the body's mesh is the first
};

struct SMaterialImage {
    unsigned char unobserved0[16];
    IReferenceCounted* texture;                // +0x10, an ITexture, held here by its base
};
struct SMaterialSampler {
    SMaterialImage* image;                     // +0x00
};
struct SMaterialParameter {
    unsigned char unobserved0[8];
    int type;                                  // +0x08
    unsigned char unobserved0c[8];
    SMaterialSampler** sampler;                // +0x14
};
struct SMaterial {
    unsigned char unobserved0[16];
    int parameterCount;                        // +0x10
    SMaterialParameter* parameters;            // +0x14
};

class CColladaDatabase {
public:
    static CAnimator* constructAnimator(const char* name, CColladaFactory* factory);
    static CColladaFactory DefaultFactory;
    const SMaterial* getMaterial(const char* name) const;
};

class CSkinnedMeshSceneNode : public scene::ISceneNode {
public:
    void setIsSkinningEnabled(bool enabled);
};
} // namespace collada
} // namespace glitch

// Shared header statics; their dynamic initialisation is the TU's static initializer. Retail keeps
// them and their tables in the plain .bss and .rodata sections, one block with shared anchors each,
// so they are placed there explicitly; the rest of the file is built with -fdata-sections.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf __attribute__((section(".bss")))(0.5f, 0.5f, 0.5f);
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

static const int civ_vehicle_trans[] __attribute__((section(".rodata"))) = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] __attribute__((section(".rodata"))) = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] __attribute__((section(".rodata"))) = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle __attribute__((section(".bss")))(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle __attribute__((section(".bss")))(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle __attribute__((section(".bss")))(scripted_vehicle_trans, 18);

}
}

// Shared header statics: the gearbox profiles (engine pitch range, shift speeds and gear powers).
namespace gameloft {
namespace vehicle {
namespace gear_profiles {

struct GearProfile {
    GearProfile(unsigned int gearCount, float minPitch, float maxPitch,
                const float* shiftSpeeds, const float* gearRatios)
        : gearCount(gearCount), minPitch(minPitch), maxPitch(maxPitch),
          shiftPitch(minPitch + (maxPitch - minPitch) * 0.2f),
          shiftSpeeds(shiftSpeeds), gearRatios(gearRatios) {}

    unsigned int gearCount;    // +0
    float minPitch;            // +4
    float maxPitch;            // +8
    float shiftPitch;          // +12
    const float* shiftSpeeds;  // +16
    const float* gearRatios;   // +20
};

static const float car0_gearChangeSpeeds[] __attribute__((section(".rodata"))) = { 0.35f, 0.55f, 0.8f, 0.91f, 1.0f };
static const float car0_gearPowers[] __attribute__((section(".rodata"))) = { 2.2f, 1.35f, 0.9f, 0.3f, 0.15f };
static const float car1_gearChangeSpeeds[] __attribute__((section(".rodata"))) = { 0.4f, 0.6f, 0.8f, 0.92f, 1.0f };
static const float car1_gearPowers[] __attribute__((section(".rodata"))) = { 1.5f, 1.2f, 0.8f, 0.6f, 0.1f };
static const float car2_gearChangeSpeeds[] __attribute__((section(".rodata"))) = { 0.5f, 0.6f, 0.74f, 0.84f, 0.95f, 1.0f };
static const float car2_gearPowers[] __attribute__((section(".rodata"))) = { 1.5f, 1.2f, 0.7f, 0.5f, 0.2f, 0.01f };
static const float truck1_gearChangeSpeeds[] __attribute__((section(".rodata"))) = { 0.34f, 0.47f, 0.65f, 0.85f, 1.0f };
static const float truck1_gearPowers[] __attribute__((section(".rodata"))) = { 1.5f, 1.3f, 0.9f, 0.5f, 0.15f };
static const float boat1_gearPowers[] __attribute__((section(".rodata"))) = { 1.0f };
static const float boat2_gearChangeSpeeds[] __attribute__((section(".rodata"))) = { 0.34f, 0.65f, 1.0f };
static const float boat2_gearPowers[] __attribute__((section(".rodata"))) = { 1.5f, 1.3f, 0.9f };
static const float bike2_gearChangeSpeeds[] __attribute__((section(".rodata"))) = { 0.5f, 0.75f, 0.88f, 1.0f };
static const float bike2_gearPowers[] __attribute__((section(".rodata"))) = { 1.3f, 0.8f, 0.5f, 0.2f };

static const GearProfile car0 __attribute__((section(".bss")))(5, 0.28f, 1.2f, car0_gearChangeSpeeds, car0_gearPowers);
static const GearProfile car1 __attribute__((section(".bss")))(5, 0.28f, 1.0f, car1_gearChangeSpeeds, car1_gearPowers);
static const GearProfile car2 __attribute__((section(".bss")))(6, 0.28f, 1.0f, car2_gearChangeSpeeds, car2_gearPowers);
static const GearProfile truck1 __attribute__((section(".bss")))(5, 0.28f, 1.0f, truck1_gearChangeSpeeds, truck1_gearPowers);
static const GearProfile boat1 __attribute__((section(".bss")))(1, 0.28f, 2.0f, 0, boat1_gearPowers);
static const GearProfile boat2 __attribute__((section(".bss")))(3, 0.28f, 2.0f, boat2_gearChangeSpeeds, boat2_gearPowers);
static const GearProfile bike2 __attribute__((section(".bss")))(4, 0.28f, 1.0f, bike2_gearChangeSpeeds, bike2_gearPowers);
static const GearProfile profiles[] __attribute__((section(".bss"))) = { car0, car1, car2, truck1, boat1, boat2, bike2 };

}
}
}

typedef glitch::core::vector3d<float> Vector3;
typedef glitch::scene::ISceneNode SceneNode;

// ---------------------------------------------------------------------------
// STLport vector and the game's custom vector (destructor and clear only).

namespace std {
template<class T> class allocator {
public:
    T* allocate(unsigned int count, unsigned int& allocated);
    void deallocate(T* pointer, unsigned int count);
};

template<class T> inline const T& (max)(const T& a, const T& b) { return a < b ? b : a; }

template<class T> inline T* __ucopy_trivial(const T* first, const T* last, T* result)
{
    const unsigned int bytes = reinterpret_cast<const char*>(last) - reinterpret_cast<const char*>(first);
    if (__builtin_expect(bytes != 0, 1))
        return reinterpret_cast<T*>(static_cast<char*>(memmove(result, first, bytes)) + bytes);
    return result;
}

template<class T> class vector {
public:
    vector() : start(0), finish(0) { storage.data = 0; }
    ~vector()
    {
        if (start)
            storage.deallocate(start, storage.data - start);
    }

    bool empty() const { return start == finish; }
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int n) { return start[n]; }
    void clear()
    {
        if (start != finish)
            finish = start;
    }

    void push_back(const T& value)
    {
        Proxy& end = storage;
        if (finish == end.data) {
            insertOverflow(end, finish, value, 1);
        } else {
            *finish = value;
            ++finish;
        }
    }

private:
    // STLport 5.1: the allocator proxy holds the end-of-storage pointer.
    struct Proxy : public allocator<T> {
        T* data;
    };

    // The at-end form of STLport's trivial-copy overflow path.
    void insertOverflow(Proxy& end, T* position, const T& value, unsigned int fillLength)
    {
        const unsigned int oldSize = size();
        unsigned int length = oldSize + (max)(oldSize, fillLength);
        T* newStart = end.allocate(length, length);
        T* newFinish = __ucopy_trivial(start, position, newStart);
        for (; fillLength > 0; --fillLength, ++newFinish)
            *newFinish = value;
        end.deallocate(start, end.data - start);
        set(newStart, newFinish, newStart + length);
    }

    void set(T* newStart, T* newFinish, T* newEnd)
    {
        start = newStart;
        finish = newFinish;
        storage.data = newEnd;
    }

    T* start;
    T* finish;
    Proxy storage;
};
} // namespace std

struct TrueType {};

template<class T> class GameAllocator {
public:
    // Written out in the source: the inlined constructor ends the basic block.
    GameAllocator() {}
    T* allocate(unsigned int count, unsigned int& allocated)
    {
        T* result = static_cast<T*>(CustomAlloc(count * sizeof(T)));
        allocated = count;
        return result;
    }
    void deallocate(T* pointer, unsigned int) { CustomFree(pointer, 0); }
};

template<class T> class CustomVector {
public:
    CustomVector() : start(0), finish(0), endOfStorage(0) {}
    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            insertOverflow(finish, value, TrueType(), 1, true);
        }
    }
    ~CustomVector()
    {
        if (start)
            CustomFree(start, 0);
    }

    void clear()
    {
        if (start != finish)
            finish = start;
    }

private:
    void insertOverflow(T* position, const T& value, const TrueType&, unsigned int fillLength, bool atEnd);

    T* start;
    T* finish;
    T* endOfStorage;
};

template<class T> inline T* copyTrivial(const T* first, const T* last, T* result)
{
    const unsigned int bytes = reinterpret_cast<const char*>(last) - reinterpret_cast<const char*>(first);
    return bytes == 0 ? result : reinterpret_cast<T*>(static_cast<char*>(memmove(result, first, bytes)) + bytes);
}

// Keeps the copy a call until the branches are estimated; it is inlined afterwards.
extern template int* copyTrivial(const int* first, const int* last, int* result);

// STLport's _M_insert_overflow for trivially copyable elements. It is not inline, so GCC still sees a call when it
// estimates the branch probabilities of push_back and moves the growth path out of line.
template<class T>
void CustomVector<T>::insertOverflow(T* position, const T& value, const TrueType&, unsigned int fillLength, bool atEnd)
{
    const unsigned int oldSize = finish - start;
    unsigned int length = oldSize + max_(oldSize, fillLength);
    T* newStart = GameAllocator<T>().allocate(length, length);
    T* newFinish = copyTrivial(start, position, newStart);
    for (unsigned int n = fillLength; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = copyTrivial(position, finish, newFinish);
    GameAllocator<T>().deallocate(start, endOfStorage - start);
    start = newStart;
    finish = newFinish;
    endOfStorage = newStart + length;
}

// ---------------------------------------------------------------------------
// Box2D (partial).

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x_, float y_) : x(x_), y(y_) {}
    float x;
    float y;
};

struct b2Mat22 {
    b2Vec2 col1;
    b2Vec2 col2;
};

struct b2MassData {
    float mass;    // +0
    b2Vec2 center; // +4
    float I;       // +12
};

struct b2BodyDef {
    b2BodyDef()
    {
        massData.center.x = 0.0f;
        massData.center.y = 0.0f;
        massData.mass = 0.0f;
        massData.I = 0.0f;
        userData = 0;
        position.x = 0.0f;
        position.y = 0.0f;
        angle = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        isSleeping = false;
        fixedRotation = false;
        isBullet = false;
    }
    b2MassData massData;
    void* userData;
    b2Vec2 position;
    float angle;
    float linearDamping;
    float angularDamping;
    bool allowSleep;
    bool isSleeping;
    bool fixedRotation;
    bool isBullet;
};

struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

enum b2ShapeType {
    e_unknownShape = -1,
    e_circleShape,
    e_polygonShape,
    e_forceWordSize = 0x7fffffff // the ARM EABI toolchain uses short enums
};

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
    b2ShapeType type;      // +0x04
    void* userData;        // +0x08
    float friction;        // +0x0c
    float restitution;     // +0x10
    float density;         // +0x14
    bool isSensor;         // +0x18
    b2FilterData filter;   // +0x1a
};

struct b2CircleDef : public b2ShapeDef {
    b2CircleDef()
    {
        type = e_circleShape;
        localPosition.x = 0.0f;
        localPosition.y = 0.0f;
        radius = 1.0f;
    }
    virtual void keyFunction();   // placeholder, defined elsewhere
    b2Vec2 localPosition;  // +0x20
    float radius;          // +0x28
};

struct b2PolygonDef : public b2ShapeDef {
    b2PolygonDef()
    {
        type = e_polygonShape;
        vertexCount = 0;
    }
    virtual void keyFunction();   // placeholder, defined elsewhere
    void SetAsBox(float hx, float hy, const b2Vec2& center, float angle);
    b2Vec2 vertices[4];    // +0x20
    int vertexCount;       // +0x40
};

class b2Body;

class b2Shape {
public:
    b2Body* GetBody() { return m_body; }

    unsigned char unknown0[8];
    b2Shape* next;           // +0x08
    b2Body* m_body;          // +0x0c
    unsigned char unknown10[0x22 - 0x10];
    b2FilterData filter;     // +0x22
};

class b2Body {
public:
    enum { e_sleepFlag = 0x0008 };
    b2Shape* CreateShape(b2ShapeDef* def);
    void SetMassFromShapes();
    void SetMass(const b2MassData* massData);
    bool SetXForm(const b2Vec2& position, float angle);
    void WakeUp()
    {
        m_flags &= ~e_sleepFlag;
        m_sleepTime = 0.0f;
    }
    void* GetUserData() { return userData; }

    unsigned short m_flags;           // +0x00
    unsigned char unknown2[2];
    b2Vec2 position;                  // +0x04
    b2Mat22 R;                        // +0x0c
    unsigned char unknown1c[0x38 - 0x1c];
    float m_angle;                    // +0x38
    unsigned char unknown3c[4];
    b2Vec2 linearVelocity;            // +0x40
    float angularVelocity;            // +0x48
    unsigned char unknown4c[0x64 - 0x4c];
    b2Shape* shapeList;               // +0x64
    unsigned char unknown68[0x7c - 0x68];
    float m_I;                        // +0x7c
    unsigned char unknown80[0x8c - 0x80];
    float m_sleepTime;                // +0x8c
    void* userData;                   // +0x90
};

class b2World {
public:
    b2Body* CreateBody(const b2BodyDef* def);
    void DestroyBody(b2Body* body);
    void Refilter(b2Shape* shape);
};

// Raw b2Body component access: the retail code reads these floats without a
// visible member structure (linear velocity +64/+68, rotation column +12/+16).
static inline float bodyFloat(const b2Body* body, unsigned int offset)
{
    return *reinterpret_cast<const float*>(reinterpret_cast<const unsigned char*>(body) + offset);
}
static inline void setBodyFloat(b2Body* body, unsigned int offset, float value)
{
    *reinterpret_cast<float*>(reinterpret_cast<unsigned char*>(body) + offset) = value;
}

// ---------------------------------------------------------------------------
// Game services (partial interfaces).

class LevelObject;
class Character;
class Vehicle;
class Trail;
class TireSmoke;
class IMesh;
class Box2DUserInfo;
namespace Structs {
struct GameObjectBasic {
    unsigned char unobserved0[0x10];
    int value16;                            // +0x10
    unsigned char unobserved14[0x40 - 0x14];
};

struct Vehicle : public GameObjectBasic {
    int controlType;                        // +0x40
    int value68;                            // +0x44
    int reverseForce;                       // +0x48
    float reverseScale;                     // +0x4c
    int achievementId;                      // +0x50
    int vehicleIndex;                       // +0x54
    int value88;                            // +0x58
    int value92;                            // +0x5c
    int radioStation;                       // +0x60
    int valueCount;                         // +0x64
    int* values;                            // +0x68
    float value108;                         // +0x6c
    int value112;                           // +0x70
    float value116;                         // +0x74
    float doorAnimSpeed;                    // +0x78
    int value124;                           // +0x7c
    float value128;                         // +0x80
    int value132;                           // +0x84
    int health;                             // +0x88
    char* enterAnim;                        // +0x8c
    float value144;                         // +0x90
    float value148;                         // +0x94
    bool lowVehicle;                        // +0x98
    unsigned char unobserved99[0x9c - 0x99];
    unsigned int mass;                      // +0x9c
    float value160;                         // +0xa0
    int maxHealth;                          // +0xa4
    int maxSpeed;                           // +0xa8
    float value172;                         // +0xac
    int npcEngineType;                      // +0xb0
    int forwardForce;                       // +0xb4
    char* exitAnim;                         // +0xb8
    unsigned int engineType;                // +0xbc
    float value192;                         // +0xc0
    float value196;                         // +0xc4
    float value200;                         // +0xc8
    float value204;                         // +0xcc
    float value208;                         // +0xd0
    float value212;                         // +0xd4
    float skidThreshold;                    // +0xd8
    float damageFactor;                     // +0xdc
    int value224;                           // +0xe0
    int value228;                           // +0xe4
    unsigned int trailWidth;                // +0xe8
};
}

struct PhysicMaterial {
    unsigned short type;
    unsigned short triangle;                    // +0x02
    unsigned char unobserved4[0x56 - 4];
    unsigned short lane;                        // +0x56
    unsigned char unobserved58[208 - 0x58];
};

struct HeightmapVertex {
    short x;
    short y;
    short z;
};

class PhysicAttributes {
public:
    PhysicAttributes(int type, b2Body* body, bool simulated);
    void SetIsOnGround(int index, bool onGround);
    ~PhysicAttributes();
    float GetWaterHeight(const Vector3& position);
    void Update(int elapsed);

    static b2World* s_world;
    static int MATERIAL_TYPE_WATER;
    static unsigned char** s_neighborsWrongWay;
    static unsigned short** s_heightmapIndex;
    static HeightmapVertex* s_heightmapPosition;

    int index;                // +0x00
    unsigned char unknown4[0x30 - 4];
    PhysicMaterial* material; // +0x30
    unsigned char unknown34[0x58 - 0x34];
};

class Box2DUserInfo {
public:
    Box2DUserInfo(LevelObject* owner, float, float, float, float, bool, void*, float, float);
    ~Box2DUserInfo();
    static void Free(void* storage);
    static void operator delete(void* p) { Free(p); }

    int unknown0[9];
};

class CollisionMesh {
public:
    CollisionMesh();
    ~CollisionMesh();
    const glitch::core::aabbox3d<float>& getAABB() const;
    void transform(const glitch::core::CMatrix4<float>& matrix);

    void* mesh;
};

struct CarSoundParameters {
    CarSoundParameters();
    ~CarSoundParameters();

    int mode;           // +0x00
    bool trigger;       // +0x04
    unsigned char unknown5[3];
    int rpm;            // +0x08
    int load;           // +0x0c
    unsigned int gear;  // +0x10
    float scale;        // +0x14
    int rpmCopyA;       // +0x18
    int rpmCopyB;       // +0x1c
};

struct CarSoundCallbacks {
    CarSoundCallbacks();
    ~CarSoundCallbacks();

    bool (*isSoundPlaying)(int, int);
    void (*playSound)(int, bool, float, float);
    void (*stopSound)(int, int);
    void (*setPitch)(int, int, float);
    void (*setVolume)(int, int, float);
};

// Layout follows src/game/audio/CarSoundsInit.cpp; the filter fields sit at +0x2e8/+0x2ec.
struct CarSoundSettings
{
    CarSoundSettings();
    ~CarSoundSettings();

    int maximumRpm;
    int initialRpm;
    int initialLoad;
    unsigned int initialGear;
    unsigned int unknownGear16;
    unsigned int unknownGear20;
    unsigned char unobserved24[324];

    int onEngineCount;
    int onEngineIds[8];
    float onEngineGain;
    int onEngineReferenceRpm[8];
    int onEngineLowerRpm[8];
    int onEngineUpperRpm[8];

    int offEngineCount;
    int offEngineIds[8];
    float offEngineGain;
    int offEngineReferenceRpm[8];
    int offEngineLowerRpm[8];
    int offEngineUpperRpm[8];

    bool rumbleEnabled;
    bool rumbleOffThrottleOnly;
    bool rumbleVariablePitch;
    unsigned char unobserved623;
    int rumbleSoundId;
    float rumbleVolume;
    int rumbleReferenceRpm;
    int rumbleRampEndRpm;
    int rumbleMinimumRpm;
    int rumbleMaximumRpm;

    bool startupEnabled;
    unsigned char unobserved649[3];
    int startupSound;
    float startupGain;

    bool clutchEnabled;
    unsigned char unobserved661[3];
    int clutchSoundId;
    float clutchVolume;

    bool turboEnabled;
    bool useRpmCopyB;
    unsigned char unobserved674[2];
    int turboInitialRpm;
    bool useRpmCopyA;
    unsigned char unobserved681[3];
    int secondaryTurboInitialRpm;
    int turboSoundId;
    float turboBasePitch;
    int turboReferenceRpm;
    float turboGain;
    int turboMaximumRpm;
    int turboMinimumRpm;
    int secondaryTurboSoundId;
    float secondaryTurboGain;
    int secondaryTurboMaximumRpm;
    int secondaryTurboMinimumRpm;
    int auxiliaryTurboCount;
    int* auxiliaryTurboIds;
    int* auxiliaryTurboThresholds;
    float auxiliaryTurboGain;
    bool filterRpm;
    unsigned char unobserved745[3];
    float filterFrequency;
};

class CarSounds {
public:
    CarSounds();
    ~CarSounds();
    void Init(CarSoundSettings* settings);
    void Update(CarSoundParameters* parameters);
    static void RegisterCallbacks(const CarSoundCallbacks& callbacks);
    static void UnregisterCallbacks();
};

class CCarMorphingMesh {
public:
    struct Weight {
        unsigned char unobserved0[8];
    };

    int getWeightCount() const { return lastWeight - firstWeight; }
    void addFrontWeight(float amount);
    void addBackWeight(float amount);
    float getFrontWeight();
    float getBackWeight();
    void setFrontWeight(float weight);
    void setBackWeight(float weight);

private:
    unsigned char unobserved0[0x24];
    Weight* firstWeight;        // +0x24
    Weight* lastWeight;         // +0x28
};

class Trail {
public:
    void SetColor(unsigned char alpha)
    {
        color[3] = alpha;
        color[0] = color[1] = color[2] = 0;
    }
    void Update(Vector3& position, Vector3& up, bool restart);

private:
    unsigned char unobserved0[0x40];
    unsigned char color[4];     // +0x40, alpha last
};

class TrailMgr {
public:
    Trail* AllocTrail();
    void SetSegmentWidth(float width);
    void FreeTrail(Trail* trail);
};

class GS3DStuff {
public:
    enum eColorType { Color0, Color1, Color2, Color3 };
    static void SetColor(glitch::scene::ISceneNode* node, glitch::video::SColor color, eColorType type);
    static void draw3DLineBuffered(const Vector3& start, const Vector3& end, glitch::video::SColor color);
    static void SetVisibility(glitch::scene::ISceneNode* node, bool visible);
    static void forceDespawn(LevelObject* object);
    static TrailMgr* GetTrailMgr();
    static void SetAlpha(glitch::scene::ISceneNode* node, unsigned char alpha, eColorType type);
    static void ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial>& material,
                                      boost::intrusive_ptr<glitch::video::ITexture>& texture);
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int sound, int handle, float fade);
    void playRadio(int station);
    void stopRadio();
    void fireAndForget(int id, const Vector3* position, bool loop, int flags);
    void fireAndForget(int sound, const Vector3& position)
    {
        fireAndForget(sound, &position, false, 0);
    }
    int playEx(int id, const Vector3* position, bool, float volume, int fadeMs, bool, float pitch,
               void (*callback)());
    int play3D(int id, const Vector3& position, bool loop, bool restart, int fadeMs)
    {
        positionalOverride = true;
        const int handle = playEx(id, &position, loop, 1.0f, fadeMs, restart, 1.0f, 0);
        positionalOverride = false;
        return handle;
    }
    bool isSoundPlaying(int id, int channel);
    float getSfxVolume() const;
    void setPitch(int id, int handle, float pitch);
    void setVolume(int id, int handle, float volume);
    void setSourcePos(int id, int handle, const Vector3& position);
    void setVelocity(int id, int handle, const Vector3& velocity);
    static bool isSoundPlayingCallback(int, int);
    static void playSoundCallback(int, bool, float, float);
    static void stopSoundCallback(int, int);
    static void setPitchCallback(int, int, float);
    static void setVolumeCallback(int, int, float);

    unsigned char unknown0[0x22c];
    int radioStation;           // +0x22c
    unsigned char unknown230[0x27c - 0x230];
    bool positionalOverride;    // +0x27c
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void setLockedVehicle(Vehicle* vehicle);
    void taggedKilled();
    bool isInCinematic() const;
    bool areBlockingCommandsSkipped() const;

    unsigned char unknown0[0x328];
    Vehicle* lockedVehicle;     // +0x328
};

class MiniMap {
public:
    void setFollowedObject(Character* object) { m_followed = object; }

    char m_pad0[0x64];
    Character* m_followed;      // +0x64
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    static void displayOnMinimap(LevelObject* object, bool show, bool force);
    void pokeCarBar(bool flag);
    void hide();
    void show();

    char m_pad0[0x9c];
    MiniMap* m_minimap;         // +0x9c
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void enterMode(int mode, LevelObject* target, float blend, int instant);
};

class AchievementManager {
public:
    void recordDestroyedVehicle(const Vehicle& vehicle);
    void recordDamage(int damage);
    void recordVehicleSpeed(int speed);

    static AchievementManager* s_achievementManager;
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void incrementMayhemPoints(int points);
};

class Explosion {
public:
    static void drawExplosion(int type, const Vector3& position, Vector3 scale);
    static void applyExplosionDamage(LevelObject* source, LevelObject* attacker,
                                     Vector3 position, float radius, int damage, bool flag);
};

class Lock {
public:
    static Lock* getInstance();
    void setTarget(LevelObject* object);
    void animate();

    unsigned char unobserved0[4];
    LevelObject* target;        // +0x04
};

struct PhonePerf {
    bool npcEngineSounds;       // +0x00
    unsigned char unobserved1[8 - 1];
    bool shadows;               // +0x08
};
extern PhonePerf gPhonePerf;
extern bool gTweakEnableShadow;

namespace glf {
struct Calendar {
    int seconds;
    int minutes;
    int hours;                  // +0x08
    int unobserved0c[6];
};
}

class DayTime {
public:
    static DayTime s_dayTime;
    void getTime(glf::Calendar& calendar) const;
    int getHour() const;
};

class IEvent {
public:
    explicit IEvent(int id) : eventID(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int eventID;
};

class EvVehicleDestroyed : public IEvent {
public:
    explicit EvVehicleDestroyed(Vehicle* destroyed) : IEvent(21), vehicle(destroyed) {}

private:
    Vehicle* vehicle;
};

class EvVehicleDeactivated : public IEvent {
public:
    explicit EvVehicleDeactivated(Vehicle* deactivated) : IEvent(22), vehicle(deactivated) {}

private:
    Vehicle* vehicle;
};

class EventManager {
public:
    void raise(const IEvent& event);
    static EventManager* s_eventManager;
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    glitch::scene::ISceneNode* grab(int pool, LevelObject* owner, int, void*** data);
    int findOrCreatePool(const char* file, int count, glitch::collada::CColladaFactory* factory);
    bool drop(int pool, glitch::scene::ISceneNode* node);
    bool manage(int poolID, LevelObject* owner, int category);
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    LevelObject* GetFirst(int list);
    static bool isVehicle(const LevelObject* object);
    static bool isBoat(LevelObject* object);
    static bool isCharacter(const LevelObject* object);
    static bool isCop(LevelObject* object);
    static bool isCop(const Character* character);
    void despawn(LevelObject* object);
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    bool isFriendly(int a, int b);
};

class ITimer {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual unsigned int getRealTime(); // +0x0c
    virtual int getTime(); // +0x10
};

struct SceneManager {
    int unobserved0;
    glitch::scene::ISceneNode* root;    // +4
};

struct Device {
    unsigned char unobserved0[28];
    SceneManager* sceneManager;         // +28
    ITimer* timer;                      // +32
};

glitch::video::IVideoDriver* GetVideoDriver();

class Application {
public:
    static Application* GetInstance();
    Device* GetDevice() { return device; }

    unsigned char unobserved0[0x179bc];
    Device* device;                     // +0x179bc
};

struct FlickerInterval {
    int enabled;        // 0x00
    int offTime;        // 0x04
    int flicker;        // 0x08
    int onTime;         // 0x0c
};

extern FlickerInterval gFlickerIntervals[];

// ---------------------------------------------------------------------------
// LevelObject: the retail 52-slot vtable (WCH declaration order) and the fields
// the Vehicle code reads (44 bytes).

class LevelObject {
public:
    LevelObject();
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);       // 0
    virtual void dropSceneNode();
    virtual void* setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);                               // 5
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;                             // 10
    virtual void aiSetVehicle(LevelObject*);
    virtual Vehicle* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vector3 getTargetingOffset() const;                           // 15
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();                                           // 20
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector3 GetPosition() const;                                  // 23 (+0x5c)
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vector3 GetRight() const;                                     // 25
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3&);
    virtual void SetRotation(const Vector3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);                                    // 30
    virtual b2Body* getBody() const;
    virtual int getMaxHealth() const;                                     // 32 (+0x80)
    virtual int getHealth() const;
    virtual bool isDead() const;                                          // 34 (+0x88)
    virtual float getSpeed() const;                                       // 35
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);                                             // 40
    virtual void Stop();                                                  // 41 (+0xa4)
    virtual void enable();
    virtual void disable();
    virtual void init();                                                  // 44 (+0xb0)
    virtual void clean();                                                 // 45
    virtual bool applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);                     // 50
    virtual void playSFX(int);                                            // 51 (+0xcc)

    // Retail callers test the full 32-bit result; the original type is unknown.
    int isEnabled() const;
    bool TestRay(const Vector3& from, const Vector3& to, bool a, bool b, bool c, Vector3* hitPoint,
                 Vector3* hitNormal, b2Shape** hitShape, Vector3* hitOther);
    void showHighlight(int highlight);
    int GetMetatype();
    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);
    bool hasSceneNodePool() const { return s_nodePoolID[objectType] != 255; }

    static unsigned char s_nodePoolID[256];
    static signed char s_type[];

    unsigned short flags4;                          // +0x04
    unsigned char unobserved6[0x0c - 0x06];
    LevelObject* next;                              // +0x0c
    union {
        glitch::scene::ISceneNode* sceneNode;       // +0x10
        IMesh* mesh;
    };
    unsigned char unobserved14[0x18 - 0x14];
    PhysicAttributes* physics;                      // +0x18
    void* attachedBody;                             // +0x1c, only tested against null
    unsigned char unobserved20[0x24 - 0x20];
    unsigned char objectType;                       // +0x24, index into s_nodePoolID / s_type
    unsigned char unobserved25[0x2c - 0x25];
};

// ---------------------------------------------------------------------------
// Character (partial): slots 66/67 vehicle link, 87/88 show/hide.

class Character : public LevelObject {
public:
    virtual void c52();
    virtual void c53();
    virtual void c54();
    virtual void c55();
    virtual void c56();
    virtual void c57();
    virtual void c58();
    virtual void c59();
    virtual void c60();
    virtual void die(bool, bool);                   // 61 (+0xf4)
    virtual void c62();
    virtual void c63();
    virtual void c64();
    virtual void c65();
    virtual void setVehicle(Vehicle* vehicle);      // 66 (+0x108)
    virtual Vehicle* getVehicle();                  // 67 (+0x10c)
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
    virtual void show(bool force = false);          // 87 (+0x15c)
    virtual void hide();                            // 88 (+0x160)
    virtual void c89();
    virtual void c90();
    virtual void c91();
    virtual void c92();
    virtual void c93();
    virtual void c94();
    virtual void c95();
    virtual void c96();
    virtual void c97();
    virtual void setAnimation(int anim, float speed, bool loop, int blend, int priority, bool force); // 98 (+0x188)

    bool isVisible() const { return sceneNode && (sceneNode->flags & 1); }
    bool isCurrentPlayer() const;
    bool isInAVehicle() const;
    void reparentToWorld();
    void onVehicleBumped();
    void setTaggedVehicle(Vehicle* vehicle);
    void stopRiding();
    bool hasFlag(unsigned int flag) const { return (stateFlags & flag) == flag; }
    bool isDriving() { return hasFlag(0x400) && getVehicle(); }

    unsigned char unobserved2c[0x42c - 0x2c];
    b2Shape* groundShape;                           // +0x42c
    unsigned char unobserved430[0x454 - 0x430];
    bool canDriveAway;                              // +0x454
    unsigned char unobserved455[0x460 - 0x455];
    unsigned int drivingFlags;                      // +0x460
    unsigned char unobserved464[0x4bc - 0x464];
    Vehicle* ridingVehicle;                         // +0x4bc
    unsigned char unobserved4c0[0x560 - 0x4c0];
    LevelObject* lastHitVehicle;                    // +0x560
    unsigned char unobserved564[0x578 - 0x564];
    int health;                                     // +0x578
    unsigned char unobserved57c[0x584 - 0x57c];
    unsigned int stateFlags;                        // +0x584
    unsigned char unobserved588[0x598 - 0x588];
    int faction;                                    // +0x598
    unsigned char unobserved59c[0x64c - 0x59c];
    LevelObject* chaseVehicle;                      // +0x64c
    unsigned char unobserved650[0x6f1 - 0x650];
    bool riding;                                    // +0x6f1
    unsigned char unobserved6f2[0x6f4 - 0x6f2];
};

// Secondary base at +44 holding only getMarkerType (Player has the same base as its
// primary). Its real name is not recovered.
class MarkerInterface {
public:
    // Retail has no _ZTV15MarkerInterface. Declared without "= 0" so that this is the key
    // function and the constructor of Vehicle does not make this file emit that vtable.
    virtual int getMarkerType();
};

class Player : public MarkerInterface, public Character {
public:
    virtual ~Player();
    virtual void Load();
    virtual void enable();
    virtual bool isInSnipingHUD();
    virtual void leaveCombat();
    virtual void Update(int);
    virtual void Stop();
    virtual void setVehicle(Vehicle*);
    virtual void move(float, float);
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual void show(bool);
    virtual void hide();
    virtual bool applyDamage(int, int, LevelObject*);
    virtual void startDriving();
    virtual Vehicle* getVehicle() const;                // 17 (+0x44)
    virtual void p18();
    virtual void p19();
    virtual void p20();
    virtual void p21();
    virtual void p22();
    virtual void p23();
    virtual void exitVehicle(bool instant);             // 24 (+0x60)

    void _SetTarget(LevelObject* target, bool force);
    void stopDriving(bool);
    void setLastUsedVehicle(Vehicle*);
    void initMoveTo(const Vehicle*);

    Vehicle* getMoveTarget() const { return moveTarget; }
    Character* asCharacter() { return this; }

    static Player* GetPlayer() { return s_player; }

    static Player* s_player;

    unsigned char unobserved6f8[0x704 - 0x6f8];
    union {
        int drivingState;               // +0x704
        Vehicle* stealVehicle;
    };
    LevelObject* lastUsedVehicle;       // +0x708
    unsigned char unobserved70c[4];
    Vehicle* moveTarget;                // +0x710
};

// ---------------------------------------------------------------------------
// Vehicle.

struct VehicleWheel {
    glitch::scene::ISceneNode* node;            // +0x00
    union {
        glitch::scene::ISceneNode* tireNode;    // +0x04
        TireSmoke* tireSmoke;
    };
    unsigned char unobserved08[0x0c - 0x08];
    Vector3 position;                           // +0x0c (+0x14 is the wheel height)
    unsigned char unobserved18[0x24 - 0x18];
    float squishHeight;                         // +0x24
    unsigned char unobserved28[0x34 - 0x28];
    bool onGround;                              // +0x34
    unsigned char unobserved35[0x38 - 0x35];
    b2Vec2 load;                                // +0x38, x is a quarter of the vehicle's mass
    unsigned char unobserved40[0x44 - 0x40];
    Trail* trail;                               // +0x44
};

extern int gNumPooledSmoke;
extern int gNumPooledFire;

class Vehicle : public LevelObject, public MarkerInterface {
public:
    // Declared first: the key function. Its definition below makes this file
    // emit _ZTV7Vehicle (retail keeps it at 0x64fe30).
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual ~Vehicle();
    virtual void setProperty(int, int);
    // LevelObject overrides that retail _ZTV7Vehicle holds. Several are retail-WEAK
    // copies kept from other translation units; they are declared out of line here so
    // this file does not emit them.
    virtual void* setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual int getProperty(int) const;
    virtual Vector3 getTargetingOffset() const;
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual void SetPosition(const Vector3&);
    virtual b2Body* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);
    virtual void disable();
    virtual bool applyDamage(int, int, LevelObject*);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void SetRotation(const glitch::core::quaternion& rotation);
    virtual void Stop();
    virtual void enable();
    virtual void init();
    virtual void clean();
    virtual void debug(glitch::video::IVideoDriver* driver);

    // Vehicle's own slots, retail order from 52 (+0xd0).
    virtual void UpdateCarSounds();                         // 52
    virtual int getSmallImpactSound();
    virtual int getMediumImpactSound();
    virtual int getHardImpactSound();                       // 55
    virtual void menuCleanup();
    virtual void Load(const Structs::Vehicle&);
    virtual void loadExtraNodeElements() {}
    virtual int getClosestEntryPoint(const Character&);
    virtual void startDriving();                            // 60
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int) {}
    virtual int getLeftEnterAnimation() const = 0;
    virtual int getRightEnterAnimation() const = 0;
    virtual int getLeftExitAnimation() const = 0;           // 65
    virtual int getRightExitAnimation() const = 0;
    virtual void spinWheels(float) {}
    virtual void turn(bool left, float amount);
    virtual void motionPitch(float);
    virtual void step() {}                                  // 70
    virtual void stepPhysic() {}
    virtual void CreateWheels(Box2DUserInfo*) {}
    virtual void DestroyWheels();
    virtual void ResetBodyPosition() {}
    virtual int isDoorClear(bool leftDoor, b2Body* body);   // 75
    virtual void cleanTargets();
    virtual bool hasDoors() const = 0;
    virtual bool hasWheels() const;
    virtual bool shouldOverrideCharacterTurn() const;
    virtual bool shouldOverrideCharacterLean() const;       // 80
    virtual float getTurnIntensity() const;
    virtual bool turningRight() const;
    virtual void _processAccel(int);
    virtual void _processBrake(int time);
    virtual void _processReverse(int);                      // 85
    virtual void _applyStopCondition();
    virtual void _handleDestruction(int);
    virtual void _setFire(int);
    virtual void loadExplosion() = 0;
    virtual void UpdatePhysic(float) = 0;                   // 90
    virtual void UpdateCarTireTrails(int, int);
    virtual Trail** getTrails() const;
    virtual TireSmoke** getTireSmoke() const;
    virtual int getMarkerType();
    virtual bool isDoorOpened(bool left) const;             // 95
    virtual bool isDoorOpening(bool left) const;
    virtual void collision(Vector3, int, Vehicle*);
    virtual int getImpactSound(float force, int material, Vehicle* other);
    virtual void respondToCollision(const Vector3&, float) = 0;
    virtual float getMaxSpeed() const;                      // 100

    struct LightNodeInfo {
        LightNodeInfo();
        bool HasDummies();
        void SetVisible(bool visible);
        void SetVisible(bool first, bool second);
        bool IsVisible() const;
        void UpdateVisible(int dt, float health);
        void ResetAnim();
        void StartAnim(bool loop);

        int pool;                                   // +0x00
        glitch::scene::ISceneNode* firstNode;       // +0x04
        glitch::scene::ISceneNode* secondNode;      // +0x08
        glitch::scene::ISceneNode* firstDummy;      // +0x0c
        glitch::scene::ISceneNode* secondDummy;     // +0x10
        // +0x14: flicker state, constructed before the constructor body runs.
        struct AnimState {
            AnimState() : flickerOff(false), on(true), timer(0), side(-1), shift(4) {}
            bool flickerOff;                        // +0x14
            bool on;                                // +0x15
            int timer;                              // +0x18
            int side;                               // +0x1c
            int shift;                              // +0x20
        } state;
    };

    struct SavedMass : public b2MassData {
        SavedMass()
        {
            mass = 0.0f;
            center.x = 0.0f;
            center.y = 0.0f;
            I = 0.0f;
        }
    };

    Vehicle();

    static bool s_radioOn;
    static const int s_smallImpactSounds[3];
    static const int s_mediumImpactSounds[3];
    static const int s_hardImpactSounds[3];
    static const int s_splashSounds[2];
    static float getSpawnInitialSpeed(int spawnType);

    void _shiftWeight(Vector3& weight, float amount);
    IMesh* getMesh();
    void removePassenger(Character* passenger);
    void accelerate(float amount);
    void brake(float amount);
    void reverse(float amount);
    float _calculatePercentSkid(float amount);
    void _adjustTraction(b2Body* body, float amount);
    bool isStopped() const;
    void toggleInterior(bool visible);
    void removeWheelCollisions();
    void showOccupants();
    void hideOccupants();
    void startAnim(glitch::scene::ISceneNodeAnimator* animator, bool loop);
    bool isLeftDoor(const glitch::scene::ISceneNode* node) const;
    bool isLeftDoor(int door) const;
    bool isLowVehicle() const;
    bool isHiVehicle() const;
    bool isDoorClosed(bool left) const;
    void setDoorAnim(const char* name, bool left);
    void closeDoor(bool left);
    void closeAllDoors();
    bool isDoorAnim(const char* name, bool left) const;
    void enableBackfaceCulling(bool enable);
    int getLeftCloseDoorFromInsideAnimation();
    int getRightCloseDoorFromInsideAnimation();
    int getLeftEjectAnimation();
    int getRightEjectAnimation();
    bool isAirborne() const;
    bool isCompletelyGrounded() const;
    bool hasAWheelDown() const;
    VehicleWheel* getWheel(int index);
    bool isOnWater() const;
    void adjustPosForSquishedPedestrian(const glitch::core::aabbox3d<float>& box);
    void setDriver(Character* driver);
    void initializeDriver();
    void AddTurboSounds();
    void Init4CylTurboSounds();
    void InitNPCEngineSounds(int type);
    void resetPreviousPos();
    void resetVehicle();
    const glitch::core::aabbox3d<float>& GetMeshBoundingBox(const glitch::scene::ISceneNode* node) const;
    void setHasBeenStolen();
    bool getHasBeenStolen();
    void playHorn();
    int getUniqueId();
    int getcarAchievementID();
    float _accelerateVelocity(float current, float target, float rate, float dt) const;
    void _resetLights();
    int getOpenedDoors() const;
    glitch::scene::ISceneNode* getDoorDummy(int door) const;
    void stopChase();
    bool canBeEntered(Character* character);
    Vector3 getDoorPosition(int door) const;
    glitch::scene::ISceneNode* getNearestDoorDummy(Vector3 point);
    void rent(bool rented);
    void tagForKill(bool tagged);
    void UnRegisterCarSoundsCallbacks();
    bool isCurrentAnim(const char* name);
    glitch::scene::ITimelineController* getTimeline(glitch::scene::ISceneNode* node);
    void playCurAnimFromStart();
    void setTransitionCallback(glitch::scene::ISceneNode* node);
    void setAnim(const char* name, bool loop, float scale);
    bool isInWater() const;
    void immobilize();
    void mobilize();
    void loadExplosion(const char* animation);
    void showWheels();
    void hideWheels();
    void postExplosion();
    void persistCollision(int flags);
    void setFireSwitch(bool enabled);
    void resetCollisions();
    void enableSkinning(bool enabled);
    void _yaw(float radians);
    void _setYaw(float radians);
    void _roll(float radians);
    void _setRoll(float radians);
    void _pitch(float radians);
    void _setPitch(float radians);
    Vector3 getDoorFront(int door) const;
    void InitRUFSounds();
    void InitF450Sounds();
    void InitV8Z06Sounds();
    void InitV6TurboSounds();
    void InitV6naSounds();
    void InitV12LamborghiniSounds();
    void InitSuperbikeSounds();
    void InitMotocrossSounds();
    void InitHeliSounds();
    void InitSwampBoatSounds();
    void InitSpeedBoatSounds();
    void InitBoatSounds();
    void Init4CylNaSounds();
    void startChase(LevelObject* target);
    void onCameraEnter();
    static void RegisterCarSoundsCallbacks();
    void _cleanupSounds(bool all);
    void stopSiren();
    void clearOnAlert();
    void onDoorClosed();
    void openDoorFromInside(bool left);
    void openDoor(bool left);
    int getVelDirec();
    void playSiren();
    void repair(bool silent);
    void HandleLights(float dt);
    void _updateNPCEngine(const Vector3& position, int elapsed);
    void explode(bool playSound, bool visible);
    void addPassenger(Character* passenger);
    Character* getDriver() const { return driver; }
    // By value: the copies decide the stack slots in collision().
    Vector3 getVelocity() const { return velocity; }
    LevelObject* getTaggedBy() const { return field114; }

    float _adjustEnginePitch(unsigned int speed);
    void _shiftGears(unsigned int speed);
    // Defined in other units.
    void CreateBody();
    void SetUv(bool enable);
    void changeEnvMapTex(bool day);
    void getCollisionRect(Vector3* corners, float margin);
    void notifyCharactersOfDespawn();
    void setSpeed();
    void setTargetSpeed(float speed)
    {
        if (!(flags & 0x20000000))
            targetSpeed29c = speed;
        flags |= 0x1000;
    }

    Vector3 basis30;                                // +0x30
    Vector3 basisY;                                 // +0x3c
    Vector3 basisX;                                 // +0x48
    Vector3 basisZ;                                 // +0x54
    float impactForce;                              // +0x60
    int driveState;                                 // +0x64, control mode / drive state
    int init68;                                     // +0x68
    bool isPlayerVehicle;                           // +0x6c
    unsigned char unobserved6d[0x70 - 0x6d];
    float init70;                                   // +0x70
    LevelObject* aiTarget;                          // +0x74
    float rotationZ;                                // +0x78
    float rotationX;                                // +0x7c
    float rotationY;                                // +0x80
    int wheelCount;                                 // +0x84
    VehicleWheel* wheels;                           // +0x88
    float init8c;                                   // +0x8c
    float forwardForce;                             // +0x90 (also the reverse speed base)
    float reverseForce;                             // +0x94
    unsigned int init98;                            // +0x98
    float skidThreshold;                            // +0x9c
    float inita0;                                   // +0xa0
    float inita4;                                   // +0xa4
    float inita8;                                   // +0xa8
    float initac;                                   // +0xac
    int initb0;                                     // +0xb0
    float initb4;                                   // +0xb4
    float initb8;                                   // +0xb8
    bool initbc;                                    // +0xbc
    unsigned char unobservedbd[0xc0 - 0xbd];
    float initc0;                                   // +0xc0
    float initc4;                                   // +0xc4
    int radioStation;                               // +0xc8
    int engineSound;                                // +0xcc
    int engineSound2;                               // +0xd0
    int engineHandle;                               // +0xd4
    int engineHandle2;                              // +0xd8
    int engineFadeTime;                             // +0xdc
    int engineCycleTime;                            // +0xe0
    bool engineLoadFlag;                            // +0xe4
    unsigned char unobservede5[0xe8 - 0xe5];
    float inite8;                                   // +0xe8
    float initec;                                   // +0xec
    float initf0;                                   // +0xf0
    float initf4;                                   // +0xf4
    unsigned int trailWidth;                        // +0xf8
    int initfc;                                     // +0xfc
    int fireStartTime;                              // +0x100
    int fireTime;                                   // +0x104
    float init108;                                  // +0x108
    float init10c;                                  // +0x10c
    int controlType;                                // +0x110
    LevelObject* field114;                          // +0x114, the character that tagged the vehicle
    int init118;                                    // +0x118
    float init11c;                                  // +0x11c
    int defaultRadioStation;                        // +0x120
    bool boatFlag;                                  // +0x124
    bool field125;                                  // +0x125
    bool lowVehicle;                                // +0x126
    unsigned char unobserved127[0x128 - 0x127];
    Vector3 vector128;                              // +0x128
    Vector3 velocity;                               // +0x134
    bool init140;                                   // +0x140
    unsigned char unobserved141[0x144 - 0x141];
    int init144;                                    // +0x144
    float init148;                                  // +0x148
    float doorAnimSpeed;                            // +0x14c
    glitch::scene::ISceneNode* leftDoorDummy;       // +0x150
    glitch::scene::ISceneNode* rightDoorDummy;      // +0x154
    glitch::scene::ISceneNode* node158;             // +0x158
    glitch::scene::ISceneNode* node15c;             // +0x15c
    glitch::collada::CSkinnedMeshSceneNode* skinMesh;   // +0x160
    glitch::scene::ISceneNode* interior;            // +0x164
    unsigned char unobserved168[0x174 - 0x168];
    bool turnLeft;                                  // +0x174
    unsigned char unobserved175[0x178 - 0x175];
    float turnAmount;                               // +0x178
    float pitch;                                    // +0x17c
    unsigned int flags;                             // +0x180
    int init184;                                    // +0x184
    float init188;                                  // +0x188
    float accelerationAmount;                       // +0x18c
    float brakeAmount;                              // +0x190, also brake/reverse scale
    int gear;                                       // +0x194
    Vector3 impactFront;                            // +0x198
    unsigned char unobserved1a4[0x1a8 - 0x1a4];
    bool field1a8;                                  // +0x1a8
    bool field1a9;                                  // +0x1a9
    unsigned char unobserved1aa[0x1ac - 0x1aa];
    float targetSpeed;                              // +0x1ac
    float minBrakeSpeed;                            // +0x1b0
    int init1b4;                                    // +0x1b4
    int init1b8;                                    // +0x1b8
    boost::intrusive_ptr<glitch::video::ITexture> repairTexture;     // +0x1bc
    boost::intrusive_ptr<glitch::video::ITexture> damageTexture;     // +0x1c0
    glitch::scene::ISceneNode* repairMaterialNode;  // +0x1c4
    bool repairMaterialPending;                     // +0x1c8
    bool explosionFlag;                             // +0x1c9
    unsigned char unobserved1ca[0x1cc - 0x1ca];
    int vehicleIndex;                               // +0x1cc
    CarSounds* carSounds;                           // +0x1d0
    CarSoundParameters* carSoundParameters;         // +0x1d4
    int maxRpm;                                     // +0x1d8
    unsigned char unobserved1dc[0x1e0 - 0x1dc];
    int rpm;                                        // +0x1e0
    int carSoundMode;                               // +0x1e4
    bool carSoundTrigger;                           // +0x1e8
    unsigned char unobserved1e9[0x1ec - 0x1e9];
    int idleRpm;                                    // +0x1ec
    int rpmRange;                                   // +0x1f0
    float init1f4;                                  // +0x1f4
    float enginePitchSpeed;                         // +0x1f8
    float soundMaximumSpeed;                        // +0x1fc
    int load;                                       // +0x200
    int loadDuration;                               // +0x204
    int loadCountdown;                              // +0x208
    float gearFloat;                                // +0x20c
    Vector3 previousPosition;                       // +0x210
    bool hasBeenStolen;                             // +0x21c
    bool init21d;                                   // +0x21d
    unsigned char unobserved21e[0x220 - 0x21e];
    LevelObject* destination;                       // +0x220
    bool init224;                                   // +0x224
    union {
        bool field225;                              // +0x225
        unsigned char impactFlags;
        struct {
            unsigned char keepEngine : 1;
            unsigned char unobserved225 : 7;
        };
    };
    unsigned char collisionFlags;                   // +0x226
    unsigned char unobserved227[0x228 - 0x227];
    int collisionTime;                              // +0x228
    Vector3 vector22c;                              // +0x22c
    Vector3 bodyOffset;                             // +0x238
    Vector3 transformedOffset;                      // +0x244
    b2Body* body;                                   // +0x250
    SavedMass savedMass;                            // +0x254
    float field264;                                 // +0x264
    float init268;                                  // +0x268
    float groundOffset;                             // +0x26c
    glitch::scene::ISceneNode* enabledSceneNode;    // +0x270
    glitch::scene::ISceneNode* shadowNode;          // +0x274
    glitch::scene::ISceneNode* skinNode;            // +0x278
    glitch::scene::ISceneNode* beaconNode;          // +0x27c
    Character* driver;                              // +0x280
    float init284;                                  // +0x284
    float init288;                                  // +0x288
    glitch::scene::ISceneNodeAnimator* leftDoorAnimator;    // +0x28c
    glitch::scene::ISceneNodeAnimator* rightDoorAnimator;   // +0x290
    unsigned char* enterAnim;                       // +0x294
    unsigned char* exitAnim;                        // +0x298
    float targetSpeed29c;                           // +0x29c
    float maxSpeed2a0;                              // +0x2a0
    int field2a4;                                   // +0x2a4
    int spawnType;                                  // +0x2a8
    bool hornPlaying;                               // +0x2ac
    unsigned char unobserved2ad[0x2b0 - 0x2ad];
    int skidHandle;                                 // +0x2b0
    bool skidPlaying;                               // +0x2b4
    unsigned char unobserved2b5[0x2b8 - 0x2b5];
    int firstPool;                                  // +0x2b8
    glitch::scene::ISceneNode* firstPooledNode;     // +0x2bc (damage node A)
    glitch::scene::ISceneNode* node2c0;             // +0x2c0 (parent of nodes A and B)
    int secondPool;                                 // +0x2c4
    glitch::scene::ISceneNode* secondPooledNode;    // +0x2c8 (damage node B)
    // brake +0x2cc, head +0x2f0, reverse +0x314
    LightNodeInfo lights[3];                        // +0x2cc
    CustomVector<int> customVector;                 // +0x338
    void* collisionMeshData;                        // +0x344
    CollisionMesh collisionMesh;                    // +0x348
    unsigned char unobserved34c[0x384 - 0x34c];
    bool exploding;                                 // +0x384
    bool explosionFinished;                         // +0x385
    bool fireSwitch;                                // +0x386
    unsigned char unobserved387[0x388 - 0x387];
    int doorSoundSuppression;                       // +0x388
    CCarMorphingMesh* morphingMesh;                 // +0x38c
    bool field390;                                  // +0x390
    bool field391;                                  // +0x391
    unsigned char unobserved392[0x394 - 0x392];
    float damageFactor;                             // +0x394
    int maxHealth;                                  // +0x398
    int health;                                     // +0x39c
    int achievementId;                              // +0x3a0
    int field3a4;                                   // +0x3a4
    int init3a8;                                    // +0x3a8
    int sirenChannel;                               // +0x3ac
    float init3b0;                                  // +0x3b0
    float init3b4;                                  // +0x3b4
    float init3b8;                                  // +0x3b8
    float init3bc;                                  // +0x3bc
    float init3c0;                                  // +0x3c0
    glitch::scene::ISceneNodeAnimator* explosionAnimator;   // +0x3c4
    glitch::scene::ITimelineController* explosionTimeline;  // +0x3c8
    int field3cc;                                   // +0x3cc
    int animationClipIndex;                         // +0x3d0
    float speed;                                    // +0x3d4
    float init3d8;                                  // +0x3d8
    union {
        float field3dc;                             // +0x3dc
        int field3dcWord;
    };
    union {
        float field3e0;                             // +0x3e0
        int field3e0Word;
    };
    float field3e4;                                 // +0x3e4
    union {
        float field3e8Float;                        // +0x3e8
        int field3e8;
    };
    bool dayEnvMap;                                 // +0x3ec, set again when the node is dropped
    unsigned char unobserved3ed;
    b2FilterData collisionFilter;                   // +0x3ee
    bool leftDoorClosed;                            // +0x3f4
    bool rightDoorClosed;                           // +0x3f5
    bool leftDoorClosing;                           // +0x3f6
    bool rightDoorClosing;                          // +0x3f7
    bool leftDoorOpening;                           // +0x3f8
    bool rightDoorOpening;                          // +0x3f9
    bool field3fa;                                  // +0x3fa
    bool immobilized;                               // +0x3fb
    float init3fc;                                  // +0x3fc
    unsigned char unobserved400[0x410 - 0x400];
    std::vector<Character*> passengers;             // +0x410
};
// ---------------------------------------------------------------------------
// Definitions, in retail address order.

static const char s_carCloseDoor[] = "car_close_door";
static const char s_carExitCar[] = "car_exit_car";
static const char s_carOpenDoor[] = "car_open_door";
static const char s_closedIdleAnimation[] = "car_closed_idle";
static const char s_openedIdleAnimation[] = "car_opened_idle";
static const char s_playerCloseDoorLeft[] = "fo__player__car_close_door_left";
static const char s_playerCloseDoorRight[] = "fo__player__car_close_door_right";
static const char s_exitCarLowLeft[] = "car_exit_car_low_left";
static const char s_exitCarLowRight[] = "car_exit_car_low_right";
static const char s_exitCarHighLeft[] = "car_exit_car_hi_left";
static const char s_exitCarHighRight[] = "car_exit_car_hi_right";

void doorTransitionCallback(glitch::scene::ITimelineController* controller, void* userData);
void aTransitionCallback(glitch::scene::ITimelineController* timeline, void* data);

Vehicle::LightNodeInfo::LightNodeInfo()
{
    secondNode = 0;
    firstNode = 0;
    secondDummy = 0;
    firstDummy = 0;
    pool = -1;
}

template<class T> static inline const T& smaller(const T& a, const T& b) { return a < b ? a : b; }

static inline Vector3 heightmapVertex(int region, int index)
{
    const HeightmapVertex& vertex = PhysicAttributes::s_heightmapPosition[PhysicAttributes::s_heightmapIndex[region][index]];
    return Vector3((float)(vertex.x * 4), (float)(vertex.y * 4), (float)vertex.z);
}

// Gives a spawned vehicle its speed along its front and finds the lane of the road it is on.
void Vehicle::setSpeed()
{
    if (immobilized)
        return;
    const PhysicMaterial* current = physics->material;
    int lanes = static_cast<unsigned int>(
        PhysicAttributes::s_neighborsWrongWay[current->type][static_cast<unsigned short>(current->triangle / 3)]) >> 6;
    if (lanes != 0) {
        // Keep the number from the road data. The order of the two arms decides the block layout.
    } else {
        lanes = 1;
    }
    const Vector3 front = GetFront();
    if (controlType == 6) {
        speed = 0.0f;
    } else {
        const float spawnSpeed = getSpawnInitialSpeed(0);
        if (!(flags & 0x20000000))
            targetSpeed29c = spawnSpeed;
        speed = targetSpeed29c;
    }
    const b2Vec2 startVelocity(speed * front.X, speed * front.Y);
    body->linearVelocity = startVelocity;
    const b2Vec2 bodyVelocity(body->linearVelocity.x, body->linearVelocity.y);
    velocity.X = bodyVelocity.x;
    velocity.Y = bodyVelocity.y;
    if (!physics)
        return;

    const PhysicMaterial* road = physics->material;
    const unsigned short region = road->type;
    const unsigned char neighbors =
        PhysicAttributes::s_neighborsWrongWay[region][static_cast<unsigned short>(road->triangle / 3)];
    const unsigned short triangle = road->triangle;
    const int wrongWay = (neighbors >> 4) & 3;
    int edge;
    if (wrongWay) {
        edge = wrongWay % 3;
    } else {
        edge = ((neighbors & 3) + 1) % 3;
        if (edge < 0)
            return;
    }
    Vector3 direction(0.0f, 0.0f, 0.0f);
    Vector3 offset;
    if (wrongWay) {
        const Vector3 first = heightmapVertex(region, triangle + edge);
        edge = (edge + 1) % 3;
        const Vector3 second = heightmapVertex(region, triangle + edge);
        direction = first - second;
        offset = GetPosition() - heightmapVertex(region, triangle + edge);
    } else {
        const Vector3 first = heightmapVertex(region, triangle + (edge + 1) % 3);
        const Vector3 second = heightmapVertex(region, triangle + edge);
        direction = first - second;
        offset = GetPosition() - heightmapVertex(region, triangle + edge);
    }
    direction.normalize();
    physics->material->lane = static_cast<unsigned short>(offset.dotProduct(direction) / 500.0f + 1.0f);
    int lane = physics->material->lane;
    if (lane == 0)
        lane = 1;
    physics->material->lane = smaller(lanes, lane);
}

bool Vehicle::LightNodeInfo::HasDummies()
{
    return firstDummy != 0 || secondDummy != 0;
}

void Vehicle::LightNodeInfo::SetVisible(bool visible)
{
    if (firstNode)
        firstNode->setVisible(visible);
    if (secondNode)
        secondNode->setVisible(visible);
}

void Vehicle::LightNodeInfo::SetVisible(bool first, bool second)
{
    if (firstNode)
        firstNode->setVisible(first);
    if (secondNode)
        secondNode->setVisible(second);
}

bool Vehicle::LightNodeInfo::IsVisible() const
{
    if (firstNode)
        return firstNode->flags & 1;
    if (secondNode)
        return secondNode->flags & 1;
    return false;
}

void Vehicle::DestroyWheels() {}

IMesh* Vehicle::getMesh() { return mesh; }

void Vehicle::removePassenger(Character* passenger)
{
    if (passengers.empty())
        return;
    for (int i = 0; i < passengers.size(); ++i) {
        if (passengers[i] == passenger)
            passengers[i] = 0;
    }
}

// Sets the progress within the current gear and the engine pitch from it. The first use of the
// profiles is here, which gives them their place at the start of the file's .bss block.
float Vehicle::_adjustEnginePitch(unsigned int speed)
{
    using namespace gameloft::vehicle::gear_profiles;
    const GearProfile& profile = profiles[init118];
    const float range = profile.maxPitch - profile.minPitch;
    const float speedValue = (float)speed;
    float pitch;
    float weight;
    const float normalised = speedValue / soundMaximumSpeed;
    if (profile.gearCount <= 1) {
        init11c = (velocity.X * velocity.X + velocity.Y * velocity.Y + velocity.Z * velocity.Z)
            / (maxSpeed2a0 * maxSpeed2a0);
        pitch = range * init11c + profile.minPitch;
        weight = 0.0f;
    } else if (gear == 1 || gear == -1) {
        weight = init11c = normalised / profile.shiftSpeeds[0];
        pitch = range * weight + profile.minPitch;
        if (gear == -1 && profile.shiftSpeeds[0] < normalised)
            pitch = profile.maxPitch;
    } else {
        const float lower = profile.shiftSpeeds[gear - 2];
        init11c = (normalised - lower) / (profile.shiftSpeeds[gear - 1] - lower);
        pitch = profile.shiftPitch + profile.minPitch + init11c * (range - profile.shiftPitch);
        weight = 1.0f;
    }

    init11c = clamp(init11c, 0.0f, 1.0f);

    enginePitchSpeed = speedValue * 0.2f + pitch * soundMaximumSpeed * 0.75 * 0.8f;
    if (enginePitchSpeed < 0.0f)
        enginePitchSpeed = 0.0f;
    return 1.0f - weight;
}

void Vehicle::accelerate(float amount)
{
    accelerationAmount = amount;
    flags |= 1u;
    flags &= ~10u;
}

void Vehicle::brake(float amount)
{
    brakeAmount = amount;
    flags |= 2u;
    flags &= ~9u;
}

void Vehicle::reverse(float amount)
{
    brakeAmount = amount;
    flags |= 8u;
    flags &= ~3u;
}

const unsigned int TurningFlag = 4u;

void Vehicle::turn(bool left, float amount)
{
    turnLeft = left;
    turnAmount = amount;
    flags |= TurningFlag;
}

float Vehicle::_calculatePercentSkid(float amount)
{
    const float threshold = skidThreshold;
    if (threshold * 15.0f < amount) {
        const float upper = threshold * 35.0f;
        if (upper <= amount)
            return turnAmount * 0.6f;
        const float offset = threshold * -15.0f;
        return ((amount + offset) / (upper + offset)) * turnAmount * 0.6f;
    }
    return 0.0f;
}

void Vehicle::_shiftWeight(glitch::core::vector3d<float>&, float) {}

void Vehicle::_adjustTraction(b2Body* body, float amount)
{
    const float velocityY = bodyFloat(body,68);
    const float lateralY = bodyFloat(body,16);
    const float velocityX = bodyFloat(body,64);
    const float lateralX = bodyFloat(body,12);
    const float correction = __aeabi_fmul(amount, velocityX * lateralX + velocityY * lateralY);
    setBodyFloat(body,68, velocityY - correction * lateralY);
    setBodyFloat(body,64, velocityX - correction * lateralX);
}

// Sets the wanted speed from the gear powers: the progress through the current gear blends
// the power of this gear into the next one.
void Vehicle::_processAccel(int time)
{
    using namespace gameloft::vehicle::gear_profiles;
    if (driveState == 3) {
        targetSpeed = reverseForce * accelerationAmount;
    } else {
        const GearProfile& profile = profiles[init118];
        float low;
        float high;
        float progress;
        if (profile.gearCount > 1) {
            low = init8c * profile.gearRatios[gear - 1];
            high = init8c * profile.gearRatios[gear];
            if (gear != 1) {
                const float lower = profile.shiftSpeeds[gear - 2];
                progress = (speed / 1000.0f * 3600.0f / soundMaximumSpeed - lower)
                    / (profile.shiftSpeeds[gear - 1] - lower);
            } else {
                progress = speed / 1000.0f * 3600.0f / soundMaximumSpeed / profile.shiftSpeeds[0];
            }
        } else {
            high = init8c * profile.gearRatios[gear - 1];
            low = 0.0f;
            progress = 1.0f;
        }
        progress = clamp(progress, 0.0f, 1.0f);
        targetSpeed = ((high - low) * progress + low) * accelerationAmount;
    }
    minBrakeSpeed += static_cast<float>(time) / -100.0f;
    if (minBrakeSpeed < 0.0f)
        minBrakeSpeed = 0.0f;
    body->WakeUp();
}

void Vehicle::_processReverse(int)
{
    targetSpeed = -forwardForce * brakeAmount;
}

void Vehicle::_applyStopCondition()
{
    if (!keepEngine && speed <= 0.5f && field1a9)
        Stop();
}

static inline bool equalsTolerance(float a, float b, float tolerance = 0.000001f)
{
    return (a + tolerance >= b) && (a - tolerance <= b);
}

bool Vehicle::isStopped() const
{
    return equalsTolerance(velocity.X, 0.0f) && equalsTolerance(velocity.Y, 0.0f)
        && equalsTolerance(velocity.Z, 0.0f);
}

void Vehicle::toggleInterior(bool visible)
{
    if (interior)
        interior->setVisible(visible);
}

void Vehicle::removeWheelCollisions() {}

void Vehicle::showOccupants()
{
    if (driver && !driver->isVisible())
        driver->show();
    if (!passengers.empty()) {
        for (int i = 0; static_cast<unsigned int>(i) < passengers.size(); ++i) {
            Character* passenger = passengers[i];
            if (passenger && !passenger->isVisible())
                passenger->show();
        }
    }
}

void Vehicle::hideOccupants()
{
    if (driver && driver->isVisible())
        driver->hide();
    if (!passengers.empty()) {
        for (int i = 0; static_cast<unsigned int>(i) < passengers.size(); ++i) {
            Character* passenger = passengers[i];
            if (passenger && passenger->isVisible())
                passenger->hide();
        }
    }
}

void Vehicle::startAnim(glitch::scene::ISceneNodeAnimator* animator, bool loop)
{
    glitch::scene::ITimelineController* timeline = animator->getTimelineCtrl();
    if (timeline) {
        timeline->setLoop(loop);
        timeline->setCurrentTime(timeline->startTime);
    }
}

bool Vehicle::isLeftDoor(const glitch::scene::ISceneNode* node) const { return leftDoorDummy == node; }

bool Vehicle::isLeftDoor(int door) const { return door == 1; }

bool Vehicle::isDoorOpened(bool left) const
{
    return !(left ? leftDoorClosed : rightDoorClosed);
}

bool Vehicle::isDoorOpening(bool left) const
{
    return left ? leftDoorOpening : rightDoorOpening;
}

bool Vehicle::isDoorClosed(bool left) const
{
    return left ? leftDoorClosed : rightDoorClosed;
}

void Vehicle::setDoorAnim(const char* name, bool left)
{
    glitch::scene::ISceneNodeAnimator* node = left ? leftDoorAnimator : rightDoorAnimator;
    if (!node)
        return;
    animationClipIndex = node->getAnimationClipIndex(name);
    node->setAnimationClip(animationClipIndex);
    glitch::scene::ITimelineController* ctrl = node->getTimelineCtrl();
    if (!ctrl)
        return;
    ctrl->setSpeed(doorAnimSpeed);
    ctrl->userData = this;
    ctrl->callback = doorTransitionCallback;
}

void Vehicle::closeDoor(bool left)
{
    if (left)
        leftDoorClosing = true;
    else
        rightDoorClosing = true;
    setDoorAnim(s_carCloseDoor, left);
}

void Vehicle::closeAllDoors()
{
    closeDoor(true);
    closeDoor(false);
}

bool Vehicle::isDoorAnim(const char* name, bool left) const
{
    glitch::scene::ISceneNodeAnimator* animator = left ? leftDoorAnimator : rightDoorAnimator;
    const int clip = animator->getAnimationClipIndex(name);
    glitch::scene::ITimelineController* timeline = animator->getTimelineCtrl();
    return clip == timeline->getCurrentClipIndex();
}

void Vehicle::enableBackfaceCulling(bool) {}

int Vehicle::getImpactSound(float force, int material, Vehicle*)
{
    if (material == 8 || material == 11)
        return getSmallImpactSound();
    if (force > 60.0f)
        return getHardImpactSound();
    if (force > 30.0f)
        return getMediumImpactSound();
    return getSmallImpactSound();
}

float Vehicle::getSpawnInitialSpeed(int spawnType)
{
    return spawnType > 1 ? 20.0f : 8.0f;
}

bool Vehicle::isLowVehicle() const { return lowVehicle; }

bool Vehicle::isHiVehicle() const { return !isLowVehicle(); }

int Vehicle::getLeftCloseDoorFromInsideAnimation() { return 143; }

int Vehicle::getRightCloseDoorFromInsideAnimation() { return 144; }

int Vehicle::getLeftEjectAnimation()
{
    return 147;
}

int Vehicle::getRightEjectAnimation()
{
    return 147;
}

bool Vehicle::isAirborne() const
{
    for (int i = 0; i < wheelCount; ++i) {
        if (wheels[i].onGround)
            return false;
    }
    return true;
}

bool Vehicle::isCompletelyGrounded() const
{
    for (int i = 0; i < wheelCount; ++i) {
        if (!wheels[i].onGround)
            return false;
    }
    return true;
}

bool Vehicle::hasAWheelDown() const
{
    for (int i = 0; i < wheelCount; ++i) {
        if (wheels[i].onGround)
            return true;
    }
    return false;
}

VehicleWheel* Vehicle::getWheel(int index)
{
    if (index < wheelCount)
        return &wheels[index];
    return 0;
}

bool Vehicle::isOnWater() const
{
    return physics->material->type == PhysicAttributes::MATERIAL_TYPE_WATER;
}

void Vehicle::adjustPosForSquishedPedestrian(const glitch::core::aabbox3d<float>& box)
{
    for (int i = 0; i < wheelCount; ++i) {
        VehicleWheel& wheel = wheels[i];
        if (box.isPointInside(wheel.position))
            wheel.squishHeight = box.MaxEdge.Z;
    }
}

void Vehicle::setDriver(Character* character) { driver = character; }

void Vehicle::initializeDriver()
{
    if (driver)
        driver->show(false);
}

void Vehicle::AddTurboSounds() {}

void Vehicle::Init4CylTurboSounds() {}

void Vehicle::InitNPCEngineSounds(int type)
{
    switch (type) {
    case 0:
        engineSound = 125;
        engineSound2 = 126;
        break;
    case 1:
        engineSound = 163;
        engineSound2 = 164;
        break;
    case 2:
        engineSound = 161;
        engineSound2 = 162;
        break;
    case 3:
        engineSound = 165;
        engineSound2 = 166;
        break;
    case 4:
        engineSound = 141;
        engineSound2 = 142;
        break;
    case 5:
        engineSound = 155;
        engineSound2 = 156;
        break;
    case 6:
        engineSound = 157;
        engineSound2 = 158;
        break;
    case 7:
        engineSound = 143;
        engineSound2 = 144;
        break;
    case 8:
        engineSound = 129;
        engineSound2 = 130;
        break;
    case 9:
        engineSound = 133;
        engineSound2 = 134;
        break;
    case 10:
        engineSound = 131;
        engineSound2 = 132;
        break;
    case 11:
        engineSound = 153;
        engineSound2 = 154;
        break;
    case 12:
        engineSound = 127;
        engineSound2 = 128;
        break;
    case 13:
        engineSound = 151;
        engineSound2 = 152;
        break;
    }
}

enum { COLLADA_MESH_NODE = 0x6d656164, COLLADA_SKINNED_MESH_NODE = 0x73656164 };  // "daem", "daes"

// Bounding box of the first COLLADA mesh or skinned mesh below the node (four-character node types).
const glitch::core::aabbox3d<float>& Vehicle::GetMeshBoundingBox(const glitch::scene::ISceneNode* node) const
{
    if (node->getType() == COLLADA_MESH_NODE || node->getType() == COLLADA_SKINNED_MESH_NODE)
        return node->getTransformedBoundingBox();
    return GetMeshBoundingBox(node->getFirstChild());
}

void Vehicle::resetPreviousPos()
{
    const glitch::core::matrix4& transform = sceneNode->getAbsoluteTransformation();
    transformedOffset.X = bodyOffset.X * transform[0] + bodyOffset.Y * transform[4] +
        bodyOffset.Z * transform[8];
    transformedOffset.Y = bodyOffset.X * transform[1] + bodyOffset.Y * transform[5] +
        bodyOffset.Z * transform[9];
    transformedOffset.Z = bodyOffset.X * transform[2] + bodyOffset.Y * transform[6] +
        bodyOffset.Z * transform[10];

    const int count = wheelCount;
    float height = 0.0f;
    for (int i = 0; i < count; i++)
        height += wheels[i].position.Z;

    b2Body* collisionBody = body;
    previousPosition = Vector3(collisionBody->position.x * 100.0f, collisionBody->position.y * 100.0f,
                            height / count - transformedOffset.Z);
}

void Vehicle::resetVehicle()
{
    SetPosition(Vector3(-42205.0f, -27279.0f, 678.0f));
    basisX = Vector3(1.0f, 0.0f, 0.0f);
    basisY = Vector3(0.0f, 1.0f, 0.0f);
    basisZ = Vector3(0.0f, 0.0f, 1.0f);
    rotationZ = 0.0f;
    rotationX = 0.0f;
    rotationY = 0.0f;
    init284 = 0.0f;
    init288 = 0.0f;
    init268 = 0.0f;
    basis30 = Vector3(0.0f, 1.5f, 0.0f);
    resetPreviousPos();
    hasBeenStolen = false;
}

void Vehicle::setHasBeenStolen() { hasBeenStolen = true; }

bool Vehicle::getHasBeenStolen() { return hasBeenStolen; }

void Vehicle::playHorn()
{
    driver->playSFX(0);
    hornPlaying = true;
}

int Vehicle::getUniqueId()
{
    return vehicleIndex - 12327;
}

int Vehicle::getcarAchievementID() { return achievementId; }

float Vehicle::_accelerateVelocity(float current, float target, float rate, float dt) const
{
    float result;
    if (current > target) {
        result = current - rate * dt;
        if (result < target)
            result = target;
    } else {
        result = current;
        if (current < target) {
            const float step = rate * dt;
            result = current + step;
            if (result > target)
                result = target;
        }
    }
    return result;
}

void Vehicle::_resetLights() {}

void Vehicle::setProperty(int property, int value)
{
    switch (property) {
    case 70:
        if (!value)
            flags &= ~0x8000000;
        else
            flags |= 0x8000000;
        break;
    case 144:
        if (hasDoors())
            field3fa = value != 0;
        break;
    }
}

int Vehicle::getOpenedDoors() const
{
    return (!leftDoorClosed ? 1 : 0) | (!rightDoorClosed ? 2 : 0);
}

glitch::scene::ISceneNode* Vehicle::getDoorDummy(int door) const
{
    glitch::scene::ISceneNode* dummy = 0;
    switch (door) {
    case 1:
        dummy = leftDoorDummy;
        break;
    case 2:
        dummy = rightDoorDummy;
        break;
    }
    return dummy;
}

void Vehicle::stopChase() { Stop(); }

bool Vehicle::canBeEntered(Character* character)
{
    if (isDead())
        return false;
    if (GameObjectManager::isBoat(this) && driver
        && !FactionsManager::getInstance()->isFriendly(character->faction, driver->faction))
        return false;
    if (boatFlag && !GameObjectManager::isBoat(this))
        return false;
    if (!driver)
        return true;
    return driver->canDriveAway;
}

TireSmoke** Vehicle::getTireSmoke() const
{
    TireSmoke** smoke = (TireSmoke**)CustomAlloc(wheelCount * sizeof(TireSmoke*),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 1818, 2);
    for (int i = 0; i < wheelCount; ++i)
        smoke[i] = wheels[i].tireSmoke;
    return smoke;
}

Trail** Vehicle::getTrails() const
{
    Trail** trails = (Trail**)CustomAlloc(wheelCount * sizeof(Trail*),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 1806, 2);
    for (int i = 0; i < wheelCount; ++i)
        trails[i] = wheels[i].trail;
    return trails;
}

Vector3 Vehicle::getDoorPosition(int door) const
{
    if (getDoorDummy(door))
        return getDoorDummy(door)->getAbsolutePosition();
    return Vector3(-1.0f, -1.0f, -1.0f);
}

// Returns the door the character can enter by: 1 left, 2 right, 0 none. The nearer clear one wins.
int Vehicle::getClosestEntryPoint(const Character& character)
{
    int result = 0;
    Vector3 position = character.GetPosition();
    if (leftDoorDummy && rightDoorDummy) {
        Vector3 left = leftDoorDummy->getAbsolutePosition();
        Vector3 right = rightDoorDummy->getAbsolutePosition();
        left.Z = 0.0f;
        position.Z = 0.0f;
        right.Z = 0.0f;
        const float leftDistance = position.getDistanceFromSQ(left);
        const float rightDistance = position.getDistanceFromSQ(right);
        const int rightClear = isDoorClear(false, character.getBody());
        result = isDoorClear(true, character.getBody());
        if (rightClear) {
            const bool rightCloser = leftDistance > rightDistance;
            if (rightCloser || !result)
                result = 2;
            else
                result = 1;
        }
    }
    return result;
}

glitch::scene::ISceneNode* Vehicle::getNearestDoorDummy(glitch::core::vector3d<float> point)
{
    point.Z = 0.0f;
    if (!leftDoorDummy)
        return 0;
    glitch::core::vector3d<float> left = leftDoorDummy->getAbsolutePosition();
    left.Z = 0.0f;
    if (!rightDoorDummy)
        return 0;
    glitch::core::vector3d<float> right = rightDoorDummy->getAbsolutePosition();
    right.Z = 0.0f;
    if (point.getDistanceFromSQ(left) < point.getDistanceFromSQ(right))
        return leftDoorDummy;
    return rightDoorDummy;
}

// Property ids 70 and 143 to 150 are vehicle properties. Several queries evaluate their virtual
// call twice and discard the first result, as retail does.
int Vehicle::getProperty(int property) const
{
    switch (property) {
    case 70:
        return (flags >> 27) & 1;
    case 143:
        hasDoors();
        return hasDoors();
    case 144:
        return field3fa;
    case 145:
        getOpenedDoors();
        return getOpenedDoors();
    case 146:
        return driver != 0;
    case 147:
        getSpeed();
        return static_cast<int>(getSpeed());
    case 148:
        if (!secondPooledNode)
            return 0;
        isDead();
        if (!secondPooledNode)
            return 0;
        return isDead();
    case 149:
        return 0;
    case 150:
        if (collisionFlags & 1)
            getSpeed();
        return !immobilized && (collisionFlags & 1) && getSpeed() > 0.0f;
    default:
        return LevelObject::getProperty(property);
    }
}

void Vehicle::rent(bool rented)
{
    int highlight;
    if (!rented) {
        flags &= ~0x10000u;
        highlight = -1;
    } else {
        flags |= 0x10000u;
        highlight = 1;
    }
    showHighlight(highlight);
    CHudManager::displayOnMinimap(this, rented, true);
}

void Vehicle::tagForKill(bool tagged)
{
    const unsigned int killTarget = 1u << 25;
    if (tagged) {
        flags |= killTarget;
        flags4 |= 4u;
        showHighlight(0);
        CHudManager::displayOnMinimap(this, true, true);
    } else {
        flags &= ~killTarget;
        showHighlight(-1);
        CHudManager::displayOnMinimap(this, false, true);
    }
}

void Vehicle::cleanTargets()
{
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next)
    {
        if (LevelObject::s_type[object->objectType] == 8)
        {
            Character* character = static_cast<Character*>(object);
            if (this == static_cast<LevelObject*>(character->chaseVehicle))
                character->chaseVehicle = 0;
            if (this == static_cast<LevelObject*>(character->lastHitVehicle))
                character->lastHitVehicle = 0;
            if (this == character->getVehicle())
                character->setVehicle(0);
            if (this == character->aiGetDestination())
                character->aiSetDestination(0);
        }
        else if (GameObjectManager::isVehicle(object))
        {
            Vehicle* other = static_cast<Vehicle*>(object);
            if (this == static_cast<LevelObject*>(other->aiTarget))
                other->aiTarget = 0;
        }
    }
}

void Vehicle::clean()
{
    if (body)
    {
        DestroyWheels();
        Box2DUserInfo* info = static_cast<Box2DUserInfo*>(body->GetUserData());
        PhysicAttributes::s_world->DestroyBody(body);
        body = 0;
        delete info;
        if (enabledSceneNode)
            enabledSceneNode->setVisible(false);
        if (physics)
        {
            delete physics;
            physics = 0;
        }
        EventManager::s_eventManager->raise(EvVehicleDeactivated(this));
    }
    driver = 0;
    if (ScriptManager::getInstance()->lockedVehicle == this)
        ScriptManager::getInstance()->setLockedVehicle(0);
    field114 = 0;
    field3fa = false;
    flags &= ~0x20000000u;
    lights[1].SetVisible(false);
}

void Vehicle::UpdateCarSounds()
{
    carSoundParameters->mode = carSoundMode;
    const int mode = carSoundMode;

    if (mode == 1) {
        carSoundParameters->rpm =
            static_cast<int>((enginePitchSpeed / soundMaximumSpeed) * rpmRange) + idleRpm;
        carSoundParameters->trigger = carSoundTrigger;
        carSoundParameters->gear = gear;

        if (loadCountdown) {
            carSoundParameters->load = load;
        } else {
            bool throttle;
            switch (driveState) {
            case 1:
                throttle = flags & 1u;
                break;
            case 3:
                throttle = (flags >> 1) & 1u;
                break;
            default:
                throttle = false;
                break;
            }

            if (gearFloat == static_cast<float>(gear) && throttle &&
                carSoundParameters->rpm != 0 && !carSoundTrigger)
                carSoundParameters->load = 1;
            else
                carSoundParameters->load = 0;
            if (load != carSoundParameters->load)
                loadCountdown = loadDuration;
        }
        if (--loadCountdown < 0)
            loadCountdown = 0;

        if (!carSoundTrigger && !engineLoadFlag)
            carSoundParameters->load = 1;

        carSoundParameters->scale = 1.0f;
        carSoundParameters->rpmCopyB = carSoundParameters->rpm;
        carSoundParameters->rpmCopyA = carSoundParameters->rpm;
        carSounds->Update(carSoundParameters);
        gearFloat = static_cast<float>(gear);
        rpm = carSoundParameters->rpm;
        load = carSoundParameters->load;
        if (carSoundTrigger)
            carSoundTrigger = false;
    } else if (mode == 2) {
        carSounds->Update(carSoundParameters);
        carSoundMode = 0;
    }
}

void Vehicle::UnRegisterCarSoundsCallbacks()
{
    CarSounds::UnregisterCallbacks();
}

// Leaves the vehicle the character is on and refilters its collision shapes.
inline void Character::stopRiding()
{
    riding = false;
    ridingVehicle = 0;
    for (b2Shape* shape = getBody()->shapeList; shape; shape = shape->next)
        PhysicAttributes::s_world->Refilter(shape);
}

// Clears every character and player reference to a vehicle that is about to despawn, and refilters the
// collision shapes of characters that were riding it. The setter and getter names follow this file's
// slot names: 9 and 17 of Player, 11 of Character.
void Vehicle::notifyCharactersOfDespawn()
{
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        if (!GameObjectManager::isCharacter(object))
            continue;
        Character* character = static_cast<Character*>(object);
        if (this == character->lastHitVehicle)
            character->lastHitVehicle = 0;
        if (this == character->chaseVehicle)
            character->chaseVehicle = 0;
        if (character->getVehicle() == this)
            character->setVehicle(0);
        if (b2Shape* shape = character->groundShape) {
            if (shape->GetBody() == getBody())
                character->groundShape = 0;
        }
        if (getTaggedBy() == character) {
            character->setTaggedVehicle(0);
            character->aiSetVehicle(0);
        }
        if (character->ridingVehicle == this)
            character->stopRiding();
    }

    Player* player = Player::s_player;
    if (this == player->lastHitVehicle)
        player->lastHitVehicle = 0;
    if (this == player->chaseVehicle) {
        player->chaseVehicle = 0;
        player->_SetTarget(0, true);
    }
    if (player->getVehicle() == this) {
        player->setVehicle(0);
        player->drivingFlags &= ~2u;
    }
    if (player->moveTarget == this)
        player->moveTarget = 0;
    if (player->stealVehicle == this)
        player->stealVehicle = 0;
    if (b2Shape* shape = player->groundShape) {
        if (shape->GetBody() == getBody())
            player->groundShape = 0;
    }
    if (this == player->lastUsedVehicle)
        player->setLastUsedVehicle(0);
    if (player->ridingVehicle == this)
        player->stopRiding();
}

void Vehicle::_processBrake(int)
{
    if (minBrakeSpeed < 80.0f)
        minBrakeSpeed = 80.0f;
    if (driveState == 1) {
        targetSpeed = -reverseForce * brakeAmount;
        return;
    }
    if (driver && driver->isCurrentPlayer()) {
        if (!(flags & 0x40)) {
            targetSpeed = -forwardForce * brakeAmount;
            body->WakeUp();
        }
        return;
    }
    if (!keepEngine)
        Stop();
    flags |= 2;
}

// A door animation of the body ended: go on with the idle animation of the closed or open doors.
void aTransitionCallback(glitch::scene::ITimelineController*, void* data)
{
    Vehicle* vehicle = static_cast<Vehicle*>(data);
    if (vehicle->isCurrentAnim(s_playerCloseDoorLeft) || vehicle->isCurrentAnim(s_playerCloseDoorRight)
        || vehicle->isCurrentAnim(s_exitCarLowLeft) || vehicle->isCurrentAnim(s_exitCarLowRight)
        || vehicle->isCurrentAnim(s_exitCarHighLeft) || vehicle->isCurrentAnim(s_exitCarHighRight))
        vehicle->setAnim(s_closedIdleAnimation, false, 1.0f);
    else if (vehicle->isCurrentAnim(s_carOpenDoor))
        vehicle->setAnim(s_openedIdleAnimation, false, 1.0f);
    vehicle->playCurAnimFromStart();
}

bool Vehicle::isCurrentAnim(const char* name)
{
    glitch::scene::ISceneNodeAnimator* animator = sceneNode->getAnimators().front();
    return animator->getAnimationClipIndex(name) == animationClipIndex;
}

glitch::scene::ITimelineController* Vehicle::getTimeline(glitch::scene::ISceneNode* node)
{
    const glitch::scene::ISceneNodeAnimatorList& animators = node->getAnimators();
    if (animators.size()) {
        glitch::scene::ISceneNodeAnimator* animator = animators.front();
        return animator->getTimelineCtrl();
    }
    return 0;
}

void Vehicle::playCurAnimFromStart()
{
    glitch::scene::ITimelineController* timeline = getTimeline(sceneNode);
    if (timeline)
        timeline->setCurrentTime(timeline->startTime);
}

void Vehicle::setTransitionCallback(glitch::scene::ISceneNode* node)
{
    glitch::scene::ITimelineController* timeline = getTimeline(node);
    if (timeline) {
        timeline->setLoop(false);
        timeline->userData = this;
        timeline->callback = aTransitionCallback;
    }
}

void Vehicle::setAnim(const char* name, bool, float scale)
{
    glitch::scene::ISceneNodeAnimator* animator = sceneNode->getAnimators().front();
    const int clip = animator->getAnimationClipIndex(name);
    if (clip != animationClipIndex) {
        glitch::scene::ITimelineController* timeline = animator->getTimelineCtrl();
        timeline->setSpeed(scale);
        animator->setAnimationClip(clip);
        animationClipIndex = clip;
        setTransitionCallback(sceneNode);
        playCurAnimFromStart();
    }
}

void VehicleCallBack(glitch::scene::ITimelineController*, void* data)
{
    Vehicle* vehicle = (Vehicle*)data;
    vehicle->animationClipIndex = 99999;
    vehicle->setAnim(s_closedIdleAnimation, false, 1.0f);
    vehicle->playCurAnimFromStart();
}

void Vehicle::LightNodeInfo::ResetAnim()
{
    glitch::scene::ISceneNode* nodes[2] = { firstNode, secondNode };
    for (int i = 0; i < 2; ++i) {
        glitch::scene::ISceneNode* node = nodes[i];
        if (node && node->getAnimators().size() > 0) {
            glitch::scene::ITimelineController* timeline =
                node->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setLoop(false);
                timeline->setCurrentTime(timeline->startTime);
                timeline->setSpeed(0.0f);
            }
        }
    }
}

void Vehicle::LightNodeInfo::StartAnim(bool loop)
{
    glitch::scene::ISceneNode* nodes[2] = { firstNode, secondNode };
    for (int i = 0; i < 2; ++i) {
        glitch::scene::ISceneNode* node = nodes[i];
        if (node && node->getAnimators().size() > 0) {
            glitch::scene::ITimelineController* timeline =
                node->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setLoop(loop);
                timeline->setCurrentTime(timeline->startTime);
                timeline->setSpeed(1.0f);
            }
        }
    }
}

bool Vehicle::isInWater() const
{
    const Vector3 position = GetPosition();
    return position.Z < physics->GetWaterHeight(position);
}

void Vehicle::immobilize()
{
    if (immobilized)
        return;
    if (!ScriptManager::getInstance()->areBlockingCommandsSkipped()) {
        b2MassData massData;
        massData.center.x = 0.0f;
        massData.center.y = 0.0f;
        massData.mass = 8388608.0f;
        b2Body* collisionBody = body;
        if (collisionBody) {
            massData.I = massData.mass / savedMass.mass * collisionBody->m_I;
            collisionBody->SetMass(&massData);
        }
        immobilized = true;
    }
    Stop();
}

void Vehicle::mobilize()
{
    if (immobilized) {
        body->SetMass(&savedMass);
        immobilized = false;
        Stop();
    }
}

void Vehicle::loadExplosion(const char* animation)
{
    explosionAnimator = glitch::collada::CColladaDatabase::constructAnimator(animation, &glitch::collada::CColladaDatabase::DefaultFactory);
    if (explosionAnimator)
        explosionTimeline = explosionAnimator->getTimelineCtrl();
}

void Vehicle::showWheels()
{
    for (int i = 0; i < wheelCount; i++)
        GS3DStuff::SetVisibility(wheels[i].node, true);
}

void Vehicle::hideWheels()
{
    for (int i = 0; i < wheelCount; i++)
        GS3DStuff::SetVisibility(wheels[i].node, false);
}

void Vehicle::postExplosion()
{
    exploding = false;
    explosionFinished = true;
    immobilize();
    hideWheels();
}

void VehicleExplosionAnimCallback(glitch::scene::ITimelineController*, void* user)
{
    static_cast<Vehicle*>(user)->postExplosion();
}

void Vehicle::persistCollision(int flags)
{
    collisionFlags |= flags;
    collisionTime = Application::GetInstance()->device->timer->getTime();
}

void Vehicle::setFireSwitch(bool enabled)
{
    fireSwitch = enabled;
    fireStartTime = fireTime = Application::GetInstance()->device->timer->getTime();
}

struct b2CollisionShapeView : b2Shape {
    unsigned char unknown28[0x58 - 0x28];
    b2Vec2 vertices[4];                 // +0x58
};

inline void subtractVector(Vector3& target, const Vector3& value)
{
    target.X -= value.X;
    target.Y -= value.Y;
    target.Z -= value.Z;
}

inline void addVector(Vector3& target, const Vector3& value)
{
    target.X += value.X;
    target.Y += value.Y;
    target.Z += value.Z;
}

inline void multiplyVector(b2Vec2& v, float a)
{
    v.x *= a;
    v.y *= a;
}

void Vehicle::getCollisionRect(Vector3* corners, float margin)
{
    if (!isEnabled())
        return;

    b2Vec2 points[4];
    for (b2Shape* shape = body->shapeList; shape; shape = shape->next) {
        const b2CollisionShapeView* polygon = static_cast<const b2CollisionShapeView*>(shape);
        for (int i = 0; i < 4; ++i) {
            float x = polygon->vertices[i].x * body->R.col1.x + polygon->vertices[i].y * body->R.col2.x;
            float y = polygon->vertices[i].x * body->R.col1.y + polygon->vertices[i].y * body->R.col2.y;
            const float positionX = body->position.x;
            y += body->position.y;
            x += positionX;
            points[i] = b2Vec2(x, y);
            multiplyVector(points[i], 100.0f);
        }
    }
    corners[0] = Vector3(points[0].x, points[0].y, 0.0f);
    corners[1] = Vector3(points[1].x, points[1].y, 0.0f);
    corners[2] = Vector3(points[2].x, points[2].y, 0.0f);
    corners[3] = Vector3(points[3].x, points[3].y, 0.0f);

    Vector3 right = LevelObject::GetRight();
    Vector3 front = LevelObject::GetFront();
    addVector(corners[0], front * margin * 3.0f);
    addVector(corners[0], right * margin);
    addVector(corners[1], front * margin * 3.0f);
    subtractVector(corners[1], right * margin);
    subtractVector(corners[2], front * margin * 3.0f);
    subtractVector(corners[2], right * margin);
    subtractVector(corners[3], front * margin * 3.0f);
    addVector(corners[3], right * margin);
}

void Vehicle::debug(glitch::video::IVideoDriver*)
{
    using glitch::video::SColor;

    Vector3 corners[4];
    getCollisionRect(corners, 50.0f);
    corners[0].Z = GetPosition().Z + 50.0f;
    corners[1].Z = GetPosition().Z + 50.0f;
    corners[2].Z = GetPosition().Z + 50.0f;
    corners[3].Z = GetPosition().Z + 50.0f;

    GS3DStuff::draw3DLineBuffered(corners[0], corners[1], SColor(255, 255, 255, 255));
    GS3DStuff::draw3DLineBuffered(corners[1], corners[2], SColor(255, 255, 255, 255));
    GS3DStuff::draw3DLineBuffered(corners[2], corners[3], SColor(255, 255, 255, 255));
    GS3DStuff::draw3DLineBuffered(corners[3], corners[0], SColor(255, 255, 255, 255));
}

void Vehicle::resetCollisions()
{
    if (isEnabled()) {
        for (b2Shape* shape = body->shapeList; shape; shape = shape->next)
            shape->filter = collisionFilter;
    }
}

void Vehicle::SetPosition(const Vector3& position)
{
    LevelObject::SetPosition(position);
    if (sceneNode)
        collisionMesh.transform(sceneNode->getAbsoluteTransformation());
    if (body) {
        body->SetXForm(b2Vec2(position.X / 100.0f, position.Y / 100.0f), body->m_angle);
        ResetBodyPosition();
        for (b2Shape* shape = body->shapeList; shape; shape = shape->next)
            PhysicAttributes::s_world->Refilter(shape);
    }
}

void Vehicle::enableSkinning(bool)
{
    if (skinMesh)
        skinMesh->setIsSkinningEnabled(true);
}

int Vehicle::isDoorClear(bool leftDoor, b2Body* body)
{
    b2Shape* hitShape = 0;
    bool result = TestRay(GetPosition() + glitch::core::vector3d<float>(0.0f, 0.0f, 50.0f),
        (leftDoor ? leftDoorDummy->getAbsolutePosition() : rightDoorDummy->getAbsolutePosition())
            - GetPosition(),
        false, false, false, 0, 0, &hitShape, 0);
    if (hitShape) {
        b2Body* hitBody = hitShape->GetBody();
        if (!hitBody)
            return false;
        return hitBody == body;
    }
    return result;
}

void Vehicle::_yaw(float radians)
{
    glitch::core::vector3d<float>* first = &basisY;
    const double degrees = radians * 57.2957763671875f;
    first->rotateXYBy(degrees, glitch::core::vector3d<float>());
    basisX.rotateXYBy(degrees, glitch::core::vector3d<float>());
}

void Vehicle::_setYaw(float radians)
{
    basisY.Y = -1.0f;
    basisX.X = -1.0f;
    basisY.X = 0.0f;
    basisY.Z = 0.0f;
    basisX.Y = 0.0f;
    basisX.Z = 0.0f;
    glitch::core::vector3d<float>* first = &basisY;
    const double degrees = radians * -57.2957763671875f;
    first->rotateXYBy(degrees, glitch::core::vector3d<float>());
    basisX.rotateXYBy(degrees, glitch::core::vector3d<float>());
}

void Vehicle::_roll(float radians)
{
    glitch::core::vector3d<float>* first = &basisX;
    const double degrees = radians * 57.2957763671875f;
    first->rotateXZBy(degrees, glitch::core::vector3d<float>());
    basisZ.rotateXZBy(degrees, glitch::core::vector3d<float>());
}

void Vehicle::_setRoll(float radians)
{
    basisX.X = 1.0f;
    basisZ.Z = 1.0f;
    basisX.Y = 0.0f;
    basisX.Z = 0.0f;
    basisZ.X = 0.0f;
    basisZ.Y = 0.0f;
    glitch::core::vector3d<float>* first = &basisX;
    const double degrees = radians * 57.2957763671875f;
    first->rotateXZBy(degrees, glitch::core::vector3d<float>());
    basisZ.rotateXZBy(degrees, glitch::core::vector3d<float>());
}

void Vehicle::_pitch(float radians)
{
    glitch::core::vector3d<float>* first = &basisY;
    const double degrees = radians * 57.2957763671875f;
    first->rotateYZBy(degrees, glitch::core::vector3d<float>());
    basisZ.rotateYZBy(degrees, glitch::core::vector3d<float>());
}

void Vehicle::_setPitch(float radians)
{
    basisY.Y = 1.0f;
    basisZ.Z = 1.0f;
    basisY.X = 0.0f;
    basisY.Z = 0.0f;
    basisZ.X = 0.0f;
    basisZ.Y = 0.0f;
    glitch::core::vector3d<float>* first = &basisY;
    const double degrees = radians * 57.2957763671875f;
    first->rotateYZBy(degrees, glitch::core::vector3d<float>());
    basisZ.rotateYZBy(degrees, glitch::core::vector3d<float>());
}

void Vehicle::Stop()
{
    if (!isEnabled())
        return;

    LevelObject::Stop();
    flags &= ~7u;
    velocity.X = 0.0f;
    velocity.Y = 0.0f;
    velocity.Z = 0.0f;
    b2Body* collisionBody = body;
    collisionBody->linearVelocity.y = 0.0f;
    collisionBody->linearVelocity.x = 0.0f;
    body->angularVelocity = 0.0f;
    _adjustEnginePitch(0);
    field3dc = 0.0f;
    field3e0 = 0.0f;
}

// Leaves a trail behind every wheel on the ground while the vehicle skids or brakes. Adapted
// from the WCH Vehicle.cpp and Trail.h (gangstar-wch-decomp 69988911, see
// src/game/world/WCH-LICENSE.txt).
void Vehicle::UpdateCarTireTrails(int, int alpha)
{
    if (!hasWheels())
        return;

    for (int i = 0; i < wheelCount; i++) {
        if (wheels[i].onGround && (field264 > 0.0f || ((flags & 2u) && driveState == 1))) {
            if (!wheels[i].trail) {
                wheels[i].trail = GS3DStuff::GetTrailMgr()->AllocTrail();
                if (!wheels[i].trail)
                    continue;
            }
            const unsigned char shade = static_cast<unsigned char>(alpha);
            Vector3 up(0.0f, 0.0f, 1.0f);
            wheels[i].trail->SetColor(shade);
            Vector3 position = wheels[i].position + Vector3(0.0f, 0.0f, 3.0f);
            wheels[i].trail->Update(position, up, false);
        }
    }
}

void Vehicle::startDriving()
{
    Character* currentDriver = driver;
    if (Player::s_player == currentDriver)
    {
        flags4 &= ~4;
        carSoundMode = 1;
        rpm = maxRpm;
        carSoundTrigger = true;
    }
    if (flags & 0x10000)
    {
        showHighlight(-1);
        CHudManager::displayOnMinimap(this, false, true);
    }
    flags |= 0x10;
    field225 = false;
    field264 = 0.0f;
    GS3DStuff::GetTrailMgr()->SetSegmentWidth((float)trailWidth);
}

void Vehicle::WarmUp()
{
    LevelObject::WarmUp();
    if (s_nodePoolID[objectType] != 0xff) {
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        manager->manage(s_nodePoolID[objectType], this, 17);
    }
}

Vector3 Vehicle::getDoorFront(int door) const
{
    const glitch::core::matrix4 transform(getDoorDummy(door)->getAbsoluteTransformation());
    const Vector3 front(transform.M[4], transform.M[5], transform.M[6]);
    return -front;
}

void Vehicle::InitRUFSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 6204, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    load = 0;
    idleRpm = 1000;
    maxRpm = 10000;
    rpmRange = 9000;
    settings->maximumRpm = maxRpm;
    rpm = settings->initialRpm = idleRpm;
    settings->unknownGear20 = 1;
    settings->unknownGear16 = -1;
    settings->initialGear = gear;
    gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 5;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1677;
    settings->onEngineIds[1] = 1675;
    settings->onEngineIds[2] = 1676;
    settings->onEngineIds[3] = 1673;
    settings->onEngineIds[4] = 1674;
    settings->onEngineReferenceRpm[0] = 1675;
    settings->onEngineReferenceRpm[1] = 3000;
    settings->onEngineReferenceRpm[2] = 5000;
    settings->onEngineReferenceRpm[3] = 7835;
    settings->onEngineReferenceRpm[4] = 8960;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 2000;
    settings->onEngineLowerRpm[2] = 3500;
    settings->onEngineLowerRpm[3] = 5900;
    settings->onEngineLowerRpm[4] = 8700;
    settings->onEngineUpperRpm[0] = 2800;
    settings->onEngineUpperRpm[1] = 4800;
    settings->onEngineUpperRpm[2] = 7000;
    settings->onEngineUpperRpm[3] = 8750;
    settings->onEngineUpperRpm[4] = maxRpm;

    settings->offEngineCount = 6;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1665;
    settings->offEngineIds[1] = 1672;
    settings->offEngineIds[2] = 1670;
    settings->offEngineIds[3] = 1671;
    settings->offEngineIds[4] = 1666;
    settings->offEngineIds[5] = 1669;
    settings->offEngineReferenceRpm[0] = 1000;
    settings->offEngineReferenceRpm[1] = 1480;
    settings->offEngineReferenceRpm[2] = 2985;
    settings->offEngineReferenceRpm[3] = 5000;
    settings->offEngineReferenceRpm[4] = 7200;
    settings->offEngineReferenceRpm[5] = 8960;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 1100;
    settings->offEngineLowerRpm[2] = 2100;
    settings->offEngineLowerRpm[3] = 3600;
    settings->offEngineLowerRpm[4] = 5200;
    settings->offEngineLowerRpm[5] = 8700;
    settings->offEngineUpperRpm[0] = 1600;
    settings->offEngineUpperRpm[1] = 2600;
    settings->offEngineUpperRpm[2] = 4300;
    settings->offEngineUpperRpm[3] = 6100;
    settings->offEngineUpperRpm[4] = 8750;
    settings->offEngineUpperRpm[5] = maxRpm;

    settings->rumbleEnabled = true;
    settings->rumbleOffThrottleOnly = true;
    settings->rumbleVariablePitch = false;
    settings->rumbleSoundId = 1667;
    settings->rumbleVolume = 50.0f;
    settings->rumbleRampEndRpm = 7000;
    settings->rumbleMinimumRpm = 2000;
    settings->rumbleMaximumRpm = maxRpm;
    settings->clutchEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1678;
    settings->startupGain = 100.0f;
    settings->turboEnabled = false;

    carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitF450Sounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 6067, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    load = 0;
    idleRpm = 1000;
    maxRpm = 5000;
    rpmRange = 4000;
    settings->maximumRpm = maxRpm;
    rpm = settings->initialRpm = idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 4;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1661;
    settings->onEngineIds[1] = 1659;
    settings->onEngineIds[2] = 1660;
    settings->onEngineIds[3] = 1658;
    settings->onEngineReferenceRpm[0] = 1725;
    settings->onEngineReferenceRpm[1] = 2480;
    settings->onEngineReferenceRpm[2] = 4121;
    settings->onEngineReferenceRpm[3] = 7000;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 1500;
    settings->onEngineLowerRpm[2] = 2650;
    settings->onEngineLowerRpm[3] = 4250;
    settings->onEngineUpperRpm[0] = 2150;
    settings->onEngineUpperRpm[1] = 3400;
    settings->onEngineUpperRpm[2] = 5000;
    settings->onEngineUpperRpm[3] = maxRpm;

    settings->offEngineCount = 5;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1653;
    settings->offEngineIds[1] = 1657;
    settings->offEngineIds[2] = 1655;
    settings->offEngineIds[3] = 1656;
    settings->offEngineIds[4] = 1654;
    settings->offEngineReferenceRpm[0] = 1000;
    settings->offEngineReferenceRpm[1] = 1736;
    settings->offEngineReferenceRpm[2] = 2500;
    settings->offEngineReferenceRpm[3] = 3213;
    settings->offEngineReferenceRpm[4] = 7000;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 1000;
    settings->offEngineLowerRpm[2] = 1850;
    settings->offEngineLowerRpm[3] = 2800;
    settings->offEngineLowerRpm[4] = 4000;
    settings->offEngineUpperRpm[0] = 1500;
    settings->offEngineUpperRpm[1] = 2400;
    settings->offEngineUpperRpm[2] = 3300;
    settings->offEngineUpperRpm[3] = 4500;
    settings->offEngineUpperRpm[4] = maxRpm;

    settings->rumbleEnabled = true;
    settings->rumbleOffThrottleOnly = true;
    settings->rumbleVariablePitch = true;
    settings->rumbleSoundId = 1664;
    settings->rumbleVolume = 25.0f;
    settings->rumbleRampEndRpm = 2000;
    settings->rumbleReferenceRpm = 2800;
    settings->rumbleMinimumRpm = 1000;
    settings->rumbleMaximumRpm = 3800;
    settings->startupEnabled = true;
    settings->startupSound = 1662;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitV8Z06Sounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5918, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    load = 0;
    idleRpm = 1000;
    maxRpm = 5000;
    rpmRange = 4000;
    settings->maximumRpm = maxRpm;
    rpm = settings->initialRpm = idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 7;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1727;
    settings->onEngineIds[1] = 1732;
    settings->onEngineIds[2] = 1729;
    settings->onEngineIds[3] = 1730;
    settings->onEngineIds[4] = 1731;
    settings->onEngineIds[5] = 1726;
    settings->onEngineIds[6] = 1728;
    settings->onEngineReferenceRpm[0] = 1500;
    settings->onEngineReferenceRpm[1] = 2314;
    settings->onEngineReferenceRpm[2] = 3360;
    settings->onEngineReferenceRpm[3] = 5168;
    settings->onEngineReferenceRpm[4] = 5868;
    settings->onEngineReferenceRpm[5] = 6208;
    settings->onEngineReferenceRpm[6] = 6210;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 1686;
    settings->onEngineLowerRpm[2] = 2684;
    settings->onEngineLowerRpm[3] = 3701;
    settings->onEngineLowerRpm[4] = 4845;
    settings->onEngineLowerRpm[5] = 5770;
    settings->onEngineLowerRpm[6] = 7000;
    settings->onEngineUpperRpm[0] = 2264;
    settings->onEngineUpperRpm[1] = 3263;
    settings->onEngineUpperRpm[2] = 4321;
    settings->onEngineUpperRpm[3] = 5248;
    settings->onEngineUpperRpm[4] = 6233;
    settings->onEngineUpperRpm[5] = 7200;
    settings->onEngineUpperRpm[6] = maxRpm;

    settings->offEngineCount = 7;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1718;
    settings->offEngineIds[1] = 1720;
    settings->offEngineIds[2] = 1725;
    settings->offEngineIds[3] = 1721;
    settings->offEngineIds[4] = 1722;
    settings->offEngineIds[5] = 1724;
    settings->offEngineIds[6] = 1728;
    settings->offEngineReferenceRpm[0] = 780;
    settings->offEngineReferenceRpm[1] = 3000;
    settings->offEngineReferenceRpm[2] = 3876;
    settings->offEngineReferenceRpm[3] = 4644;
    settings->offEngineReferenceRpm[4] = 5376;
    settings->offEngineReferenceRpm[5] = 6024;
    settings->offEngineReferenceRpm[6] = 6210;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 1266;
    settings->offEngineLowerRpm[2] = 2471;
    settings->offEngineLowerRpm[3] = 3627;
    settings->offEngineLowerRpm[4] = 4575;
    settings->offEngineLowerRpm[5] = 5541;
    settings->offEngineLowerRpm[6] = 6795;
    settings->offEngineUpperRpm[0] = 1759;
    settings->offEngineUpperRpm[1] = 3119;
    settings->offEngineUpperRpm[2] = 4031;
    settings->offEngineUpperRpm[3] = 4991;
    settings->offEngineUpperRpm[4] = 6073;
    settings->offEngineUpperRpm[5] = 7095;
    settings->offEngineUpperRpm[6] = maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1733;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitV6TurboSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5753, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    load = 0;
    idleRpm = 1000;
    maxRpm = 5000;
    rpmRange = 4000;
    settings->maximumRpm = maxRpm;
    rpm = settings->initialRpm = idleRpm;
    settings->unknownGear20 = 1;
    settings->unknownGear16 = -1;
    settings->initialGear = gear;
    gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 6;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1713;
    settings->onEngineIds[1] = 1716;
    settings->onEngineIds[2] = 1714;
    settings->onEngineIds[3] = 1715;
    settings->onEngineIds[4] = 1712;
    settings->onEngineIds[5] = 1707;
    settings->onEngineReferenceRpm[0] = 2000;
    settings->onEngineReferenceRpm[1] = 3000;
    settings->onEngineReferenceRpm[2] = 3944;
    settings->onEngineReferenceRpm[3] = 5000;
    settings->onEngineReferenceRpm[4] = 6500;
    settings->onEngineReferenceRpm[5] = 6580;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 2060;
    settings->onEngineLowerRpm[2] = 3132;
    settings->onEngineLowerRpm[3] = 4311;
    settings->onEngineLowerRpm[4] = 5775;
    settings->onEngineLowerRpm[5] = 7153;
    settings->onEngineUpperRpm[0] = 2662;
    settings->onEngineUpperRpm[1] = 3787;
    settings->onEngineUpperRpm[2] = 4981;
    settings->onEngineUpperRpm[3] = 6703;
    settings->onEngineUpperRpm[4] = 7343;
    settings->onEngineUpperRpm[5] = maxRpm;

    settings->offEngineCount = 6;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1706;
    settings->offEngineIds[1] = 1711;
    settings->offEngineIds[2] = 1709;
    settings->offEngineIds[3] = 1710;
    settings->offEngineIds[4] = 1708;
    settings->offEngineIds[5] = 1707;
    settings->offEngineReferenceRpm[0] = 800;
    settings->offEngineReferenceRpm[1] = 1455;
    settings->offEngineReferenceRpm[2] = 3000;
    settings->offEngineReferenceRpm[3] = 5000;
    settings->offEngineReferenceRpm[4] = 6500;
    settings->offEngineReferenceRpm[5] = 6580;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 852;
    settings->offEngineLowerRpm[2] = 2000;
    settings->offEngineLowerRpm[3] = 3400;
    settings->offEngineLowerRpm[4] = 5363;
    settings->offEngineLowerRpm[5] = 7026;
    settings->offEngineUpperRpm[0] = 1600;
    settings->offEngineUpperRpm[1] = 2600;
    settings->offEngineUpperRpm[2] = 4400;
    settings->offEngineUpperRpm[3] = 6172;
    settings->offEngineUpperRpm[4] = 7276;
    settings->offEngineUpperRpm[5] = maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1717;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitV6naSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5610, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    load = 0;
    idleRpm = 1000;
    maxRpm = 5000;
    rpmRange = 4000;
    settings->maximumRpm = maxRpm;
    rpm = settings->initialRpm = idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 4;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1701;
    settings->onEngineIds[1] = 1704;
    settings->onEngineIds[2] = 1702;
    settings->onEngineIds[3] = 1703;
    settings->onEngineReferenceRpm[0] = 1070;
    settings->onEngineReferenceRpm[1] = 2000;
    settings->onEngineReferenceRpm[2] = 3000;
    settings->onEngineReferenceRpm[3] = 4500;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 1566;
    settings->onEngineLowerRpm[2] = 2777;
    settings->onEngineLowerRpm[3] = 4080;
    settings->onEngineUpperRpm[0] = 2226;
    settings->onEngineUpperRpm[1] = 3352;
    settings->onEngineUpperRpm[2] = 4813;
    settings->onEngineUpperRpm[3] = maxRpm;

    settings->offEngineCount = 4;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1693;
    settings->offEngineIds[1] = 1699;
    settings->offEngineIds[2] = 1696;
    settings->offEngineIds[3] = 1697;
    settings->offEngineReferenceRpm[0] = 900;
    settings->offEngineReferenceRpm[1] = 2400;
    settings->offEngineReferenceRpm[2] = 3000;
    settings->offEngineReferenceRpm[3] = 4500;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 1144;
    settings->offEngineLowerRpm[2] = 2385;
    settings->offEngineLowerRpm[3] = 3407;
    settings->offEngineUpperRpm[0] = 1633;
    settings->offEngineUpperRpm[1] = 2954;
    settings->offEngineUpperRpm[2] = 4116;
    settings->offEngineUpperRpm[3] = maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1705;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitV12LamborghiniSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5464, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    load = 0;
    idleRpm = 1000;
    maxRpm = 5000;
    rpmRange = 4000;
    settings->maximumRpm = maxRpm;
    rpm = settings->initialRpm = idleRpm;
    settings->unknownGear20 = 1;
    settings->unknownGear16 = -1;
    settings->initialGear = gear;
    gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 6;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1679;
    settings->onEngineIds[1] = 1691;
    settings->onEngineIds[2] = 1689;
    settings->onEngineIds[3] = 1690;
    settings->onEngineIds[4] = 1687;
    settings->onEngineIds[5] = 1680;
    settings->onEngineReferenceRpm[0] = 2000;
    settings->onEngineReferenceRpm[1] = 3000;
    settings->onEngineReferenceRpm[2] = 4500;
    settings->onEngineReferenceRpm[3] = 6500;
    settings->onEngineReferenceRpm[4] = 8000;
    settings->onEngineReferenceRpm[5] = 7522;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 1869;
    settings->onEngineLowerRpm[2] = 3287;
    settings->onEngineLowerRpm[3] = 4626;
    settings->onEngineLowerRpm[4] = 6165;
    settings->onEngineLowerRpm[5] = 7810;
    settings->onEngineUpperRpm[0] = 2380;
    settings->onEngineUpperRpm[1] = 3725;
    settings->onEngineUpperRpm[2] = 5326;
    settings->onEngineUpperRpm[3] = 6914;
    settings->onEngineUpperRpm[4] = 7939;
    settings->onEngineUpperRpm[5] = maxRpm;

    settings->offEngineCount = 7;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1679;
    settings->offEngineIds[1] = 1682;
    settings->offEngineIds[2] = 1686;
    settings->offEngineIds[3] = 1683;
    settings->offEngineIds[4] = 1684;
    settings->offEngineIds[5] = 1681;
    settings->offEngineIds[6] = 1680;
    settings->offEngineReferenceRpm[0] = 1000;
    settings->offEngineReferenceRpm[1] = 2335;
    settings->offEngineReferenceRpm[2] = 3000;
    settings->offEngineReferenceRpm[3] = 4500;
    settings->offEngineReferenceRpm[4] = 6500;
    settings->offEngineReferenceRpm[5] = 7522;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 1260;
    settings->offEngineLowerRpm[2] = 2612;
    settings->offEngineLowerRpm[3] = 3382;
    settings->offEngineLowerRpm[4] = 4516;
    settings->offEngineLowerRpm[5] = 6049;
    settings->offEngineLowerRpm[6] = 7560;
    settings->offEngineUpperRpm[0] = 1694;
    settings->offEngineUpperRpm[1] = 2979;
    settings->offEngineUpperRpm[2] = 3768;
    settings->offEngineUpperRpm[3] = 5138;
    settings->offEngineUpperRpm[4] = 6738;
    settings->offEngineUpperRpm[5] = 7774;
    settings->offEngineUpperRpm[6] = maxRpm;

    settings->rumbleEnabled = true;
    settings->rumbleOffThrottleOnly = true;
    settings->rumbleVariablePitch = false;
    settings->rumbleSoundId = 1685;
    settings->rumbleVolume = 50.0f;
    settings->rumbleRampEndRpm = 4514;
    settings->rumbleMinimumRpm = 2985;
    settings->rumbleMaximumRpm = maxRpm;
    settings->startupEnabled = true;
    settings->startupSound = 1692;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitMotocrossSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5355, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    load = 1;
    idleRpm = 3000;
    maxRpm = 13500;
    rpmRange = 10500;
    settings->maximumRpm = maxRpm;
    rpm = settings->initialRpm = idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 2;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1614;
    settings->onEngineIds[1] = 1615;
    settings->onEngineReferenceRpm[0] = 3000;
    settings->onEngineReferenceRpm[1] = 8000;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 3300;
    settings->onEngineUpperRpm[0] = 12000;
    settings->onEngineUpperRpm[1] = 13500;

    settings->offEngineCount = 2;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1614;
    settings->offEngineIds[1] = 1615;
    settings->offEngineReferenceRpm[0] = 3000;
    settings->offEngineReferenceRpm[1] = 8000;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 3300;
    settings->offEngineUpperRpm[0] = 12000;
    settings->offEngineUpperRpm[1] = 13500;

    settings->rumbleEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1616;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitSuperbikeSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5210, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    load = 0;
    idleRpm = 1000;
    maxRpm = 15000;
    rpmRange = 14000;
    settings->maximumRpm = maxRpm;
    rpm = settings->initialRpm = maxRpm;
    settings->unknownGear20 = 1;
    settings->unknownGear16 = -1;
    settings->initialGear = gear;
    gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 6;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1626;
    settings->onEngineIds[1] = 1629;
    settings->onEngineIds[2] = 1627;
    settings->onEngineIds[3] = 1628;
    settings->onEngineIds[4] = 1625;
    settings->onEngineIds[5] = 1618;
    settings->onEngineReferenceRpm[0] = 3000;
    settings->onEngineReferenceRpm[1] = 4000;
    settings->onEngineReferenceRpm[2] = 5500;
    settings->onEngineReferenceRpm[3] = 8500;
    settings->onEngineReferenceRpm[4] = 11500;
    settings->onEngineReferenceRpm[5] = 11500;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 2954;
    settings->onEngineLowerRpm[2] = 4477;
    settings->onEngineLowerRpm[3] = 6569;
    settings->onEngineLowerRpm[4] = 9073;
    settings->onEngineLowerRpm[5] = 12908;
    settings->onEngineUpperRpm[0] = 3843;
    settings->onEngineUpperRpm[1] = 5303;
    settings->onEngineUpperRpm[2] = 7789;
    settings->onEngineUpperRpm[3] = 10394;
    settings->onEngineUpperRpm[4] = 13073;
    settings->onEngineUpperRpm[5] = maxRpm;

    settings->offEngineCount = 7;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1617;
    settings->offEngineIds[1] = 1620;
    settings->offEngineIds[2] = 1624;
    settings->offEngineIds[3] = 1621;
    settings->offEngineIds[4] = 1622;
    settings->offEngineIds[5] = 1619;
    settings->offEngineIds[6] = 1618;
    settings->offEngineReferenceRpm[0] = 1250;
    settings->offEngineReferenceRpm[1] = 3000;
    settings->offEngineReferenceRpm[2] = 4000;
    settings->offEngineReferenceRpm[3] = 5500;
    settings->offEngineReferenceRpm[4] = 8500;
    settings->offEngineReferenceRpm[5] = 11500;
    settings->offEngineReferenceRpm[6] = 11500;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 1541;
    settings->offEngineLowerRpm[2] = 3221;
    settings->offEngineLowerRpm[3] = 4743;
    settings->offEngineLowerRpm[4] = 6674;
    settings->offEngineLowerRpm[5] = 8395;
    settings->offEngineLowerRpm[6] = 12541;
    settings->offEngineUpperRpm[0] = 2098;
    settings->offEngineUpperRpm[1] = 3936;
    settings->offEngineUpperRpm[2] = 5532;
    settings->offEngineUpperRpm[3] = 7732;
    settings->offEngineUpperRpm[4] = 9802;
    settings->offEngineUpperRpm[5] = 12844;
    settings->offEngineUpperRpm[6] = maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1630;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitHeliSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5120, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    load = 0;
    idleRpm = 2500;
    maxRpm = 6000;
    rpmRange = 3500;
    settings->maximumRpm = maxRpm;
    rpm = settings->initialRpm = idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 1;
    settings->onEngineGain = 0.0f;
    settings->onEngineIds[0] = 1734;
    settings->onEngineReferenceRpm[0] = 3000;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineUpperRpm[0] = maxRpm;

    settings->offEngineCount = 1;
    settings->offEngineGain = 0.0f;
    settings->offEngineIds[0] = 1734;
    settings->offEngineReferenceRpm[0] = 3000;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineUpperRpm[0] = maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = false;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitSwampBoatSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5012, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    load = 0;
    idleRpm = 500;
    maxRpm = 3000;
    rpmRange = 3000;
    settings->maximumRpm = maxRpm;
    rpm = settings->initialRpm = idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 3;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1632;
    settings->onEngineIds[1] = 1633;
    settings->onEngineIds[2] = 1631;
    settings->onEngineReferenceRpm[0] = 700;
    settings->onEngineReferenceRpm[1] = 1200;
    settings->onEngineReferenceRpm[2] = 1500;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 800;
    settings->onEngineLowerRpm[2] = 1500;
    settings->onEngineUpperRpm[0] = 1200;
    settings->onEngineUpperRpm[1] = 2200;
    settings->onEngineUpperRpm[2] = maxRpm;

    settings->offEngineCount = 3;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1632;
    settings->offEngineIds[1] = 1633;
    settings->offEngineIds[2] = 1631;
    settings->offEngineReferenceRpm[0] = 700;
    settings->offEngineReferenceRpm[1] = 1200;
    settings->offEngineReferenceRpm[2] = 1500;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 800;
    settings->offEngineLowerRpm[2] = 1500;
    settings->offEngineUpperRpm[0] = 1200;
    settings->offEngineUpperRpm[1] = 2200;
    settings->offEngineUpperRpm[2] = maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1634;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitSpeedBoatSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 4914, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    load = 0;
    idleRpm = 400;
    maxRpm = 2000;
    rpmRange = 1600;
    settings->maximumRpm = maxRpm;
    rpm = settings->initialRpm = idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 2;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1635;
    settings->onEngineIds[1] = 1640;
    settings->onEngineReferenceRpm[0] = 700;
    settings->onEngineReferenceRpm[1] = 1200;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 400;
    settings->onEngineUpperRpm[0] = 1000;
    settings->onEngineUpperRpm[1] = maxRpm;

    settings->offEngineCount = 2;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1635;
    settings->offEngineIds[1] = 1640;
    settings->offEngineReferenceRpm[0] = 700;
    settings->offEngineReferenceRpm[1] = 1200;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 400;
    settings->offEngineUpperRpm[0] = 1000;
    settings->offEngineUpperRpm[1] = maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = false;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitBoatSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 4808, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    load = 0;
    idleRpm = 400;
    maxRpm = 2000;
    rpmRange = 1600;
    settings->maximumRpm = maxRpm;
    rpm = settings->initialRpm = idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 3;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1635;
    settings->onEngineIds[1] = 1636;
    settings->onEngineIds[2] = 1637;
    settings->onEngineReferenceRpm[0] = 700;
    settings->onEngineReferenceRpm[1] = 1500;
    settings->onEngineReferenceRpm[2] = 1650;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 400;
    settings->onEngineLowerRpm[2] = 1600;
    settings->onEngineUpperRpm[0] = 1000;
    settings->onEngineUpperRpm[1] = 1980;
    settings->onEngineUpperRpm[2] = maxRpm;

    settings->offEngineCount = 3;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1635;
    settings->offEngineIds[1] = 1636;
    settings->offEngineIds[2] = 1637;
    settings->offEngineReferenceRpm[0] = 700;
    settings->offEngineReferenceRpm[1] = 1500;
    settings->offEngineReferenceRpm[2] = 1650;
    settings->offEngineLowerRpm[0] = 400;
    settings->offEngineLowerRpm[1] = 400;
    settings->offEngineLowerRpm[2] = 1600;
    settings->offEngineUpperRpm[0] = 1000;
    settings->offEngineUpperRpm[1] = 1980;
    settings->offEngineUpperRpm[2] = maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = false;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    carSounds->Init(settings);
    delete settings;
}

void Vehicle::Init4CylNaSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 4536, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    load = 0;
    idleRpm = 1000;
    maxRpm = 4000;
    rpmRange = 3000;
    settings->maximumRpm = maxRpm;
    rpm = settings->initialRpm = idleRpm;
    settings->unknownGear20 = 1;
    settings->unknownGear16 = -1;
    settings->initialGear = gear;
    gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 6;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1648;
    settings->onEngineIds[1] = 1651;
    settings->onEngineIds[2] = 1649;
    settings->onEngineIds[3] = 1650;
    settings->onEngineIds[4] = 1647;
    settings->onEngineIds[5] = 1642;
    settings->onEngineReferenceRpm[0] = 2000;
    settings->onEngineReferenceRpm[1] = 3000;
    settings->onEngineReferenceRpm[2] = 4500;
    settings->onEngineReferenceRpm[3] = 6500;
    settings->onEngineReferenceRpm[4] = 8018;
    settings->onEngineReferenceRpm[5] = 8725;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 2183;
    settings->onEngineLowerRpm[2] = 3486;
    settings->onEngineLowerRpm[3] = 4960;
    settings->onEngineLowerRpm[4] = 6428;
    settings->onEngineLowerRpm[5] = 7657;
    settings->onEngineUpperRpm[0] = 2803;
    settings->onEngineUpperRpm[1] = 4135;
    settings->onEngineUpperRpm[2] = 5700;
    settings->onEngineUpperRpm[3] = 6985;
    settings->onEngineUpperRpm[4] = 7817;
    settings->onEngineUpperRpm[5] = maxRpm;

    settings->offEngineCount = 6;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1641;
    settings->offEngineIds[1] = 1646;
    settings->offEngineIds[2] = 1644;
    settings->offEngineIds[3] = 1645;
    settings->offEngineIds[4] = 1643;
    settings->offEngineIds[5] = 1642;
    settings->offEngineReferenceRpm[0] = 1000;
    settings->offEngineReferenceRpm[1] = 3000;
    settings->offEngineReferenceRpm[2] = 4500;
    settings->offEngineReferenceRpm[3] = 6500;
    settings->offEngineReferenceRpm[4] = 8000;
    settings->offEngineReferenceRpm[5] = 8725;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 1309;
    settings->offEngineLowerRpm[2] = 2966;
    settings->offEngineLowerRpm[3] = 3847;
    settings->offEngineLowerRpm[4] = 5119;
    settings->offEngineLowerRpm[5] = 7321;
    settings->offEngineUpperRpm[0] = 1908;
    settings->offEngineUpperRpm[1] = 3456;
    settings->offEngineUpperRpm[2] = 4269;
    settings->offEngineUpperRpm[3] = 5859;
    settings->offEngineUpperRpm[4] = 7755;
    settings->offEngineUpperRpm[5] = maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1652;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    carSounds->Init(settings);
    delete settings;
}

static const char s_reflectionNightTexture[] = "car_body_reflection_night.tga";
static const char s_reflectionDayTexture[] = "car_body_reflection.tga";
static const char s_carTextureMaterial[] = "car_texture";
static const char s_reflectionSampler[] = "reflexion-sampler";

// Binds the day or night environment map to the reflection sampler of the body material.
// The signed node index gives the operand order of the outer loop compare in retail.
// Builds the vehicle's body as a capsule: a box between two circles whose radius is half the
// width, plus a sensor box, all taken from the scene node's bounding box.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984.
void Vehicle::CreateBody()
{
    b2World* world = PhysicAttributes::s_world;
    b2BodyDef definition;
    definition.isBullet = true;
    body = world->CreateBody(&definition);
    body->userData = 0;

    const char* file = "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp";
    physics = new (CustomAlloc(sizeof(PhysicAttributes), file, 1165, 1))
        PhysicAttributes(wheelCount + 1, body, true);
    for (int i = 0; i < wheelCount; ++i)
        physics->SetIsOnGround(i + 1, true);

    float minX, minY, maxX, maxY;
    if (collisionMeshData) {
        const glitch::core::aabbox3d<float>& box =
            static_cast<glitch::scene::ISceneNode*>(collisionMeshData)->getBoundingBox();
        minX = box.MinEdge.X;
        minY = box.MinEdge.Y;
        maxX = box.MaxEdge.X;
        maxY = box.MaxEdge.Y;
    } else {
        const glitch::core::aabbox3d<float>& box = skinNode->getBoundingBox();
        const float lowX = box.MinEdge.X;
        const float lowY = box.MinEdge.Y;
        const float highX = box.MaxEdge.X;
        const float highY = box.MaxEdge.Y;
        const Vector3 first = GetPosition();
        maxX = highX - first.X;
        maxY = highY - first.Y;
        const Vector3 second = GetPosition();
        minX = lowX - second.X;
        minY = lowY - second.Y;
    }
    initc0 = maxY - minY;
    initc4 = maxX - minX;
    const float halfWidth = maxX / 100.0f;
    const float back = minY / 100.0f;
    const float front = halfWidth + back;
    const float rear = maxY / 100.0f - halfWidth;

    b2PolygonDef hull;
    hull.vertexCount = 4;
    hull.vertices[0].x = -halfWidth;
    hull.vertices[0].y = front;
    hull.vertices[1].x = halfWidth;
    hull.vertices[1].y = front;
    hull.vertices[2].x = halfWidth;
    hull.vertices[2].y = rear;
    hull.vertices[3].x = -halfWidth;
    hull.vertices[3].y = rear;
    hull.density = 1.0f;
    hull.filter.categoryBits = 8;
    hull.filter.maskBits = 0xffff;
    hull.filter.groupIndex = physics->index + 1;

    b2CircleDef frontCap;
    frontCap.density = 1.0f;
    frontCap.filter = hull.filter;
    frontCap.radius = halfWidth;
    frontCap.localPosition.x = 0.0f;
    frontCap.localPosition.y = rear;

    b2CircleDef rearCap;
    rearCap.density = 1.0f;
    rearCap.filter = hull.filter;
    rearCap.radius = halfWidth;
    rearCap.localPosition.x = 0.0f;
    rearCap.localPosition.y = front;

    // Inferred: the centre is an array element. The compiler then treats its two stores as
    // possible aliases of other vectors, which gives retail's instruction order.
    b2PolygonDef sensor;
    b2Vec2 center[1];
    center[0].x = 0.0f;
    center[0].y = (initc0 + 200.0f) * -0.5f / 100.0f;
    sensor.SetAsBox(halfWidth, 2.0f, center[0], 0.0f);
    sensor.isSensor = true;
    sensor.density = 0.0f;

    body->CreateShape(&hull);
    body->CreateShape(&frontCap);
    body->CreateShape(&rearCap);
    body->CreateShape(&sensor);

    b2Body* const placed = body;
    const float x = GetPosition().X / 100.0f;
    const float y = GetPosition().Y / 100.0f;
    placed->SetXForm(b2Vec2(x, y), rotationZ * -0.0174532924f);
    body->SetMassFromShapes();

    const float diameter = halfWidth * 2.0f;
    const float span = halfWidth * 2.0f + (rear - front);
    savedMass.I = static_cast<float>(init98) * (diameter * halfWidth * 2.0f + span * span) / 12.0f;
    savedMass.center.x = 0.0f;
    savedMass.center.y = 0.0f;
    savedMass.mass = static_cast<float>(init98);
    body->SetMass(&savedMass);

    if (skinMesh) {
        b2Body* const target = body;
        target->userData = new (CustomAlloc(sizeof(Box2DUserInfo), file, 1244, 0))
            Box2DUserInfo(this, 0.0f, 0.0f, 0.0f, 0.0f, false, reinterpret_cast<void*>(-1), 0.0f, 0.0f);
    } else {
        b2Body* const target = body;
        target->userData = new (CustomAlloc(sizeof(Box2DUserInfo), file, 1246, 0))
            Box2DUserInfo(this, 0.0f, 0.0f, 0.0f, 0.0f, false, reinterpret_cast<void*>(-1), 0.0f, 0.0f);
    }
    CreateWheels(static_cast<Box2DUserInfo*>(body->userData));
    for (int i = 0; i < wheelCount; ++i) {
        wheels[i].load.x = static_cast<float>(init98) * 0.25f;
        wheels[i].load.y = 0.0f;
    }
}

void Vehicle::changeEnvMapTex(bool day)
{
    if (dayEnvMap == day)
        return;
    const char* textureName = day ? s_reflectionDayTexture : s_reflectionNightTexture;
    glitch::scene::ISceneNode* node = sceneNode;
    if (!node)
        return;
    for (int i = 0; i < node->getMaterialCount(); ++i) {
        boost::intrusive_ptr<glitch::video::CMaterial> material = node->getMaterial(i);
        if (strcmp(glitch::core::c_str(material->name), s_carTextureMaterial) == 0) {
            for (unsigned short j = 0; j < material->renderer->parameterCount; ++j) {
                const glitch::video::SShaderParameterDef* def = material->renderer->getParameterDef(j);
                if (strcmp(glitch::core::c_str(def->name), s_reflectionSampler) == 0) {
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

void Vehicle::dropSceneNode()
{
    SceneNode* node = sceneNode;
    if (enabledSceneNode) {
        enabledSceneNode->setVisible(false);
        node->addChild(enabledSceneNode);
        enabledSceneNode = 0;
    }

    LevelObject::dropSceneNode();
    morphingMesh = 0;
    leftDoorAnimator = 0;
    rightDoorAnimator = 0;
    leftDoorDummy = 0;
    rightDoorDummy = 0;
    node158 = 0;
    node15c = 0;
    skinMesh = 0;
    interior = 0;
    repairTexture.clear();
    damageTexture.clear();
    repairMaterialNode = 0;

    for (int i = 0; i < wheelCount; ++i)
        wheels[i].node = 0;

    skinNode = 0;
    node2c0 = 0;

    SceneNodeManager* manager = SceneNodeManager::getInstance();
    manager->drop(firstPool, firstPooledNode);
    manager->drop(secondPool, secondPooledNode);
    firstPooledNode = 0;
    secondPooledNode = 0;

    for (int i = 0; i < 3; ++i) {
        LightNodeInfo& light = this->lights[i];
        if (light.firstDummy)
            light.firstDummy->removeChild(light.firstNode);
        if (light.secondDummy)
            light.secondDummy->removeChild(light.secondNode);
        manager->drop(light.pool, light.firstNode);
        manager->drop(light.pool, light.secondNode);
        light.secondNode = 0;
        light.firstNode = 0;
        light.secondDummy = 0;
        light.firstDummy = 0;
        light.pool = -1;
    }
    dayEnvMap = true;
}

enum {
    VEHICLE_FLAG_SPEED_SET = 0x1000,
    VEHICLE_FLAG_CHASE_LEFT = 0x100000,
    VEHICLE_FLAG_CHASE_RIGHT = 0x200000,
    VEHICLE_FLAG_CHASING = 0x400000,
    VEHICLE_FLAG_KEEP_SPEED = 0x20000000
};

// The grabbed parameter block carries the vehicle's nodes, animators, repair resources and,
// for police cars, the beacon parent and the two beacon pools.
struct VehicleLightDef {
    const char* file;
    int poolSize;
    const char* firstDummy;
    const char* secondDummy;
};

// Retail keeps these apart from the unit's other literals, so they are named arrays.
static const char s_carLight00File[] = "light_car_light_00.bdae";
static const char s_dummyLight01Node[] = "dummy_light_01-node";
static const char s_dummyLight02Node[] = "dummy_light_02-node";
static const char s_carHeadlight00File[] = "light_car_headlight_00.bdae";
static const char s_dummyHeadlight01Node[] = "dummy_headlight_01-node";
static const char s_dummyHeadlight02Node[] = "dummy_headlight_02-node";
static const char s_carLight01File[] = "light_car_light_01.bdae";

static inline void stopFirstAnimator(glitch::scene::ISceneNode* node)
{
    glitch::scene::ITimelineController* timeline = node->getAnimators().front()->getTimelineCtrl();
    if (timeline)
        timeline->setLoop(false);
}

glitch::scene::ISceneNode* Vehicle::grabSceneNode(int type, void*** data)
{
    if (!type)
        type = 17;
    glitch::scene::ISceneNode* const result = LevelObject::grabSceneNode(type, data);
    Device* device = Application::GetInstance()->GetDevice();
    void** info = *data;
    skinNode = (glitch::scene::ISceneNode*)info[11];
    morphingMesh = (CCarMorphingMesh*)info[0];
    leftDoorAnimator = (glitch::scene::ISceneNodeAnimator*)info[1];
    rightDoorAnimator = (glitch::scene::ISceneNodeAnimator*)info[2];
    leftDoorDummy = (glitch::scene::ISceneNode*)info[3];
    rightDoorDummy = (glitch::scene::ISceneNode*)info[4];
    node158 = (glitch::scene::ISceneNode*)info[5];
    node15c = (glitch::scene::ISceneNode*)info[6];
    repairTexture = (glitch::video::ITexture*)info[7];
    damageTexture = (glitch::video::ITexture*)info[8];
    repairMaterialNode = (glitch::scene::ISceneNode*)info[9];
    enabledSceneNode = (glitch::scene::ISceneNode*)info[10];
    if (enabledSceneNode)
        device->sceneManager->root->addChild(enabledSceneNode);
    dayEnvMap = true;
    if (info[12]) {
        firstPool = (int)info[13];
        secondPool = (int)info[14];
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        firstPooledNode = manager->grab(firstPool, 0, 0, 0);
        secondPooledNode = manager->grab(secondPool, 0, 0, 0);
        const VehicleLightDef defs[3] = {
            { s_carLight00File, 16, s_dummyLight01Node, s_dummyLight02Node },
            { s_carHeadlight00File, 16, s_dummyHeadlight01Node, s_dummyHeadlight02Node },
            { s_carLight01File, 16, s_dummyLight01Node, s_dummyLight02Node },
        };
        for (int i = 0; i < 3; ++i) {
            LightNodeInfo& light = lights[i];
            if (light.pool < 0) {
                const int pool = manager->findOrCreatePool(defs[i].file, defs[i].poolSize, 0);
                light.pool = pool;
                light.firstNode = manager->grab(pool, 0, 0, 0);
                light.secondNode = manager->grab(pool, 0, 0, 0);
                light.firstDummy = sceneNode->getSceneNodeFromUID(defs[i].secondDummy);
                light.secondDummy = sceneNode->getSceneNodeFromUID(defs[i].firstDummy);
                if (light.firstDummy)
                    light.firstDummy->addChild(light.firstNode);
                if (light.secondDummy)
                    light.secondDummy->addChild(light.secondNode);
            }
        }
        _resetLights();
        firstPooledNode->setVisible(false);
        secondPooledNode->setVisible(false);
        stopFirstAnimator(firstPooledNode);
        stopFirstAnimator(secondPooledNode);
        node2c0 = (glitch::scene::ISceneNode*)info[12];
        node2c0->addChild(firstPooledNode);
        node2c0->addChild(secondPooledNode);
    }
    return result;
}

void Vehicle::startChase(LevelObject* target)
{
    if (target && GameObjectManager::isCharacter(target)
        && static_cast<Character*>(target)->isInAVehicle())
        aiTarget = static_cast<Character*>(target)->getVehicle();
    else
        aiTarget = target;
    flags |= VEHICLE_FLAG_CHASING;
    flags |= !(lrand48() & 1) ? VEHICLE_FLAG_CHASE_RIGHT : VEHICLE_FLAG_CHASE_LEFT;
    setTargetSpeed(maxSpeed2a0);
    setSpeed();
}

void Vehicle::onCameraEnter()
{
    if (!s_radioOn)
        return;
    if (!(flags & 0x1000000))
    {
        SoundManager::getInstance()->playRadio(defaultRadioStation);
        flags |= 0x1000000;
    }
    else
    {
        SoundManager::getInstance()->playRadio(radioStation);
    }
    CHudManager* hud = CHudManager::s_hudManager;
    hud->hide();
    if (!ScriptManager::getInstance()->isInCinematic())
        hud->show();
}

void Vehicle::RegisterCarSoundsCallbacks()
{
    CarSoundCallbacks callbacks;
    callbacks.isSoundPlaying = SoundManager::getInstance()->isSoundPlayingCallback;
    callbacks.playSound = SoundManager::getInstance()->playSoundCallback;
    callbacks.stopSound = SoundManager::getInstance()->stopSoundCallback;
    callbacks.setPitch = SoundManager::getInstance()->setPitchCallback;
    callbacks.setVolume = SoundManager::getInstance()->setVolumeCallback;
    CarSounds::RegisterCallbacks(callbacks);
}

void Vehicle::_cleanupSounds(bool all)
{
    Character* currentDriver = driver;
    if (Player::s_player == currentDriver)
    {
        radioStation = SoundManager::getInstance()->radioStation;
        SoundManager::getInstance()->stopRadio();
        SoundManager::getInstance()->stop(299, -1, 0.0f);
        SoundManager::getInstance()->stop(282, -1, 0.0f);
        field390 = false;
        field391 = false;
    }
    else
    {
        if (engineHandle != -1)
        {
            SoundManager::getInstance()->stop(engineSound, engineHandle, 1000.0f);
            engineHandle = -1;
        }
        if (engineHandle2 != -1)
        {
            SoundManager::getInstance()->stop(engineSound2, engineHandle2, 1000.0f);
            engineHandle2 = -1;
        }
    }
    carSoundMode = 2;
    UpdateCarSounds();
    if (all && skidPlaying)
    {
        SoundManager::getInstance()->stop(288, skidHandle, 0.0f);
        skidHandle = -1;
        skidPlaying = false;
    }
}

void Vehicle::stopDriving()
{
    _cleanupSounds(false);
    for (int i = 0; i < wheelCount; i++)
    {
        if (wheels[i].tireNode)
            wheels[i].tireNode->setVisible(false);
    }
    Character* currentDriver = driver;
    if (Player::s_player == currentDriver)
    {
        for (int i = 0; i < wheelCount; i++)
        {
            if (wheels[i].trail)
            {
                GS3DStuff::GetTrailMgr()->FreeTrail(wheels[i].trail);
                wheels[i].trail = 0;
            }
        }
    }
    flags &= ~0x10u;
    flags4 |= 4;
    field3e0Word = 0;
    field3dcWord = 0;
    field3e8 = 0;
}

void Vehicle::menuCleanup()
{
    SoundManager::getInstance()->stop(299, -1, 0.0f);
    SoundManager::getInstance()->stop(282, -1, 0.0f);
    enginePitchSpeed = 0.0f;
    field264 = 0.0f;
    flags &= ~3u;
    UpdateCarSounds();
}

void Vehicle::stopSiren()
{
    if (SoundManager::getInstance()->isSoundPlaying(115, sirenChannel))
        SoundManager::getInstance()->stop(115, sirenChannel, 2000.0f);
    sirenChannel = -1;
    flags &= ~(1u << 27);
}

void Vehicle::clearOnAlert()
{
    stopSiren();
    aiTarget = 0;
    flags &= ~0x47000u;
}

void Vehicle::onDoorClosed()
{
    if (isDoorClosed(false) && isDoorClosed(true)) {
        toggleInterior(false);
        enableSkinning(false);
    }

    if (doorSoundSuppression == 0 && isPlayerVehicle) {
        SoundManager* sound = SoundManager::getInstance();
        glitch::core::vector3d<float> position = GetPosition();
        sound->fireAndForget(284, &position, false, 0);
    } else {
        --doorSoundSuppression;
    }
}

void doorTransitionCallback(glitch::scene::ITimelineController* controller, void* userData)
{
    Vehicle* vehicle = static_cast<Vehicle*>(userData);
    if (!vehicle->leftDoorAnimator || !vehicle->rightDoorAnimator)
        return;
    glitch::scene::ITimelineController* leftController = vehicle->leftDoorAnimator->getTimelineCtrl();
    glitch::scene::ITimelineController* rightController = vehicle->rightDoorAnimator->getTimelineCtrl();
    bool left = leftController == controller;
    if (vehicle->isDoorAnim(s_carCloseDoor, left) || vehicle->isDoorAnim(s_carExitCar, left))
    {
        if (left)
        {
            vehicle->leftDoorClosed = true;
            vehicle->leftDoorClosing = false;
            vehicle->leftDoorOpening = false;
        }
        else
        {
            vehicle->rightDoorClosed = true;
            vehicle->rightDoorClosing = false;
            vehicle->rightDoorOpening = false;
        }
        vehicle->onDoorClosed();
    }
    else if (vehicle->isDoorAnim(s_carOpenDoor, left))
    {
        if (left)
            vehicle->leftDoorClosed = false;
        else
            vehicle->rightDoorClosed = false;
    }
}

void Vehicle::openDoorFromInside(bool left)
{
    if (left)
        leftDoorClosed = false;
    else
        rightDoorClosed = false;
    toggleInterior(true);
    enableSkinning(true);
    setDoorAnim(s_carExitCar, left);
    if (isPlayerVehicle)
        SoundManager::getInstance()->fireAndForget(285, getDoorPosition(left ? 1 : 2));
    if (hasDoors())
        showOccupants();
}

void Vehicle::openDoor(bool left)
{
    toggleInterior(true);
    enableSkinning(true);
    setDoorAnim(s_carOpenDoor, left);
    if (isPlayerVehicle)
        SoundManager::getInstance()->fireAndForget(285, getDoorPosition(left ? 1 : 2));
    if (left)
        leftDoorOpening = true;
    else
        rightDoorOpening = true;
    if (hasDoors())
        showOccupants();
}

// Drives the two looped engine sounds of an NPC vehicle: the idle loop and the driving loop are blended by the
// speed, faded in over two seconds, and the pitch swings slowly in an eight second cycle. Both loops stop when
// the vehicle has no NPC driver or the player drives a vehicle.
void Vehicle::_updateNPCEngine(const Vector3& position, int elapsed)
{
    SoundManager* sound = SoundManager::getInstance();
    if (engineSound != -1 && engineSound2 != -1 && driver && driver != Player::GetPlayer()
        && !Player::GetPlayer()->isDriving()) {
        const float volume = sound->getSfxVolume();
        engineCycleTime -= elapsed;
        if (engineCycleTime <= 0)
            engineCycleTime = 8000;
        const float cycle = engineCycleTime;
        bool settling = false;
        if (cycle / 8000.0f > 0.2)
            settling = true;
        const float currentSpeed = speed;
        const float blend = currentSpeed / 3.0f;
        const bool moving = blend > 0.0f;

        float swing;
        float amount = 0.0f;
        if (moving) {
            if (currentSpeed > 3.0f) {
                const float range = maxSpeed2a0 * 0.35f - 3.0f;
                amount = min_(range, currentSpeed - 3.0f) / range + 0.3f;
            } else {
                amount = currentSpeed * 0.3f / 3.0f;
            }
        }

        // About sin(1600 / 3500 * PI / 2): the two halves of the cycle meet at this value.
        const float turn = 0.65793872f;
        if (settling) {
            const float progress = (cycle - 1600.0f) / 6400.0f;
            swing = (1.0f - progress) * (1.0f - turn) + turn;
        } else {
            swing = sinf((1600.0f - cycle) / 3500.0f * 1.5707963705062866f);
        }
        const float pitchScale = amount * swing + 0.7f;

        if (engineHandle == -1 && engineHandle2 == -1)
            engineFadeTime = 2000;
        else
            engineFadeTime = clamp(engineFadeTime - elapsed, 0, 2000);
        const float fade = engineFadeTime / 2000.0f;
        const float gain = 1.0f - fade;

        if (blend >= 1.0f) {
            if (engineHandle != -1) {
                sound->stop(engineSound, engineHandle, 0.0f);
                engineHandle = -1;
            }
            if (engineHandle2 == -1) {
                if (gPhonePerf.npcEngineSounds)
                    engineHandle2 = sound->play3D(engineSound2, position, true, false, 0);
            } else {
                sound->setSourcePos(engineSound2, engineHandle2, position);
            }
            sound->setPitch(engineSound2, engineHandle2, pitchScale);
            sound->setVolume(engineSound2, engineHandle2, volume * gain);
            sound->setVelocity(engineSound2, engineHandle2, velocity);
        } else if (moving) {
            if (engineHandle2 != -1)
                sound->setSourcePos(engineSound2, engineHandle2, position);
            else if (gPhonePerf.npcEngineSounds)
                engineHandle2 = sound->play3D(engineSound2, position, true, false, 0);
            if (engineHandle == -1) {
                if (gPhonePerf.npcEngineSounds)
                    engineHandle = sound->play3D(engineSound, position, true, false, 0);
            } else {
                sound->setSourcePos(engineSound, engineHandle, position);
            }
            sound->setVolume(engineSound, engineHandle, volume * ((1.0f - blend) * gain));
            sound->setVelocity(engineSound, engineHandle, velocity);
            sound->setVolume(engineSound2, engineHandle2, volume * (blend * gain));
            sound->setVelocity(engineSound2, engineHandle2, velocity);
            sound->setPitch(engineSound2, engineHandle2, pitchScale);
        } else {
            if (engineHandle2 != -1) {
                sound->stop(engineSound2, engineHandle2, 0.0f);
                engineHandle2 = -1;
            }
            if (engineHandle != -1)
                sound->setSourcePos(engineSound, engineHandle, position);
            else if (gPhonePerf.npcEngineSounds)
                engineHandle = sound->play3D(engineSound, position, true, false, 0);
            sound->setVolume(engineSound, engineHandle, volume * gain);
            sound->setVelocity(engineSound, engineHandle, velocity);
        }
    } else {
        engineCycleTime = 0;
        if (engineHandle != -1) {
            sound->stop(engineSound, engineHandle, 500.0f);
            engineHandle = -1;
        }
        if (engineHandle2 != -1) {
            sound->stop(engineSound2, engineHandle2, 500.0f);
            engineHandle2 = -1;
        }
    }
}

// The driver and the passengers take every hit. The vehicle itself only loses health when its driver
// (or the empty vehicle) can be damaged, or when the player drives it.
bool Vehicle::applyDamage(int amount, int type, LevelObject* source)
{
    if (isDead())
        return false;
    if (source && GameObjectManager::isCharacter(source) && driver
        && FactionsManager::getInstance()->isFriendly(driver->faction, static_cast<Character*>(source)->faction))
        return false;
    if (driver) {
        driver->applyDamage(0, type, source);
        if (driver->isCurrentPlayer()) {
            CHudManager::s_hudManager->pokeCarBar(false);
            AchievementManager::s_achievementManager->recordDamage(amount);
        }
    }
    if (!passengers.empty()) {
        for (int i = 0; static_cast<unsigned int>(i) < passengers.size(); i++) {
            if (passengers[i])
                passengers[i]->applyDamage(0, type, source);
        }
    }
    if ((driver ? driver->flags4 & 4 : flags4 & 4) || Player::GetPlayer() == driver) {
        health -= amount;
        if (this == Lock::getInstance()->target)
            Lock::getInstance()->animate();
    }
    if (health <= 0 && Player::GetPlayer() == source && !attachedBody) {
        if (GameObjectManager::isCop(this))
            WantedLevelManager::getInstance()->incrementMayhemPoints(2);
        else
            WantedLevelManager::getInstance()->incrementMayhemPoints(1);
    }
    return true;
}

// Damage, bumps and sounds of one impact. Types 8 and 11 are soft surfaces: no damage.
void Vehicle::collision(Vector3 impact, int type, Vehicle* other)
{
    flags |= 0x20000;
    impactFlags = 0;
    if (type == -1) {
        if (flags & 0x80000) {
            flags &= ~0x80000;
        } else {
            const Vector3 front = GetFront();
            impactFront.X = front.X;
            impactFront.Y = front.Y;
            impactFront.Z = front.Z;
            flags |= 0x80000;
        }
    }

    const float force = impact.getLength() / 1000.0f * 3600.0f;
    impactForce = force;
    if (!(force > 10.0f))
        return;
    float amount = damageFactor * (force / 100.0f);
    const Vector3& front = GetFront();
    const float frontDot = (impact / force).dotProduct(front);
    const bool slide = type == 11;
    const bool soft = type == 11 || type == 8;
    int damage;
    if (soft) {
        damage = static_cast<int>(amount * 0.0f);
    } else {
        if (morphingMesh) {
            if (morphingMesh->getWeightCount() == 2)
                morphingMesh->addFrontWeight(amount * 0.5f);
            else if (frontDot >= 0.0f)
                morphingMesh->addFrontWeight(amount);
            else
                morphingMesh->addBackWeight(amount);
        }
        damage = static_cast<int>(amount * 80.0f);
    }
    health -= damage;

    bool invulnerable;
    Character* occupant = driver;
    if (occupant) {
        if (other) {
            if (other->getDriver() == Player::GetPlayer()
                && getVelocity().getLengthSQ() < other->getVelocity().getLengthSQ()
                && GameObjectManager::isCop(this))
                WantedLevelManager::getInstance()->incrementMayhemPoints(5);
            if (damage <= 15) {
                occupant->onVehicleBumped();
            } else {
                // The second null check of other is inferred: it leaves no instruction but gives retail's block order.
                if (!occupant->attachedBody || (other && other->getDriver() == Player::GetPlayer())) {
                    if (getSpeed() < other->getSpeed())
                        occupant->applyDamage(0, 8, other->driver);
                }
            }
        }
        invulnerable = (occupant->stateFlags >> 2) & 1;
    } else {
        invulnerable = false;
    }

    // Written with the negated tests: retail's registers need the frequency of the block with
    // pokeCarBar() that this order gives.
    if (Player::s_player->getVehicle() != this && !(flags & 0x1000) && controlType != 6 && !invulnerable) {
        if (soft)
            impactFlags |= 2;
        else
            impactFlags |= 1;
    } else {
        CHudManager::s_hudManager->pokeCarBar(false);
        AchievementManager::s_achievementManager->recordDamage(damage);
    }

    if (type != 8 && type != 11) {
        if (isCompletelyGrounded())
            respondToCollision(impact, force);
    }
    if (!(getSpeed() > 10.0f))
        return;
    if (soft)
        impactFlags |= 2;
    const int impactSound = getImpactSound(force, type, other);
    if (impactSound < 0 || (Player::s_player->stateFlags & 0x20))
        return;
    if (Player::s_player->getVehicle() == this || slide)
        SoundManager::getInstance()->fireAndForget(impactSound, GetPosition());
}

int Vehicle::getVelDirec()
{
    if (isEnabled()) {
        const b2Body* collisionBody = body;
        const float velocityY = bodyFloat(collisionBody,68);
        const float velocityX = bodyFloat(collisionBody,64);
        const Vector3 velocity(velocityX, velocityY, 0.0f);
        const Vector3 front = GetFront();
        const float frontX = front.X;
        const float frontY = front.Y;
        const float frontZ = front.Z;
        if (velocity.getLength() > 0.00001f) {
            const float x = __aeabi_fmul(frontX, velocity.X);
            const float y = __aeabi_fmul(velocity.Y, frontY);
            const float z = frontZ * velocity.Z;
            const float alignment = (x+y)+z;
            if (alignment == 0.0f)
                return 2;
            if (alignment > 0.0f)
                return 1;
            return 3;
        }
    }
    return 0;
}

Vehicle::Vehicle()
    : basis30(0.0f, 1.0f, 0.0f),
      driveState(0),
      init68(0),
      init70(1.5707963705062866f),
      aiTarget(0),
      rotationZ(0.0f),
      rotationX(0.0f),
      rotationY(0.0f),
      wheelCount(0),
      wheels(0),
      init8c(0.0f),
      forwardForce(0.0f),
      reverseForce(0.0f),
      init98(0),
      skidThreshold(0.0f),
      inita4(0.0f),
      initac(0.0f),
      initbc(true),
      initc0(0.0f),
      initc4(0.0f),
      radioStation(0),
      engineSound(-1),
      engineSound2(-1),
      engineHandle(-1),
      engineHandle2(-1),
      engineCycleTime(0),
      engineLoadFlag(true),
      inite8(0.0f),
      initec(0.0f),
      initf0(0.0f),
      initf4(0.0f),
      trailWidth(0),
      initfc(0),
      fireStartTime(0),
      fireTime(0),
      init108(0.0f),
      init10c(1.0f),
      controlType(-1),
      field114(0),
      init118(-1),
      init11c(0.0f),
      boatFlag(false),
      field125(false),
      lowVehicle(false),
      init140(false),
      init144(-1),
      node158(0),
      node15c(0),
      skinMesh(0),
      interior(0),
      turnLeft(true),
      turnAmount(0.0f),
      pitch(0.0f),
      flags(0),
      init184(-1),
      init188(0.0f),
      accelerationAmount(0.0f),
      brakeAmount(0.0f),
      gear(1),
      field1a8(true),
      field1a9(false),
      targetSpeed(0.0f),
      minBrakeSpeed(0.0f),
      init1b4(0),
      init1b8(0),
      repairTexture(0),
      damageTexture(0),
      repairMaterialPending(false),
      explosionFlag(false),
      vehicleIndex(-1),
      carSounds(0),
      carSoundParameters(0),
      carSoundMode(0),
      carSoundTrigger(false),
      init1f4(1.0f),
      enginePitchSpeed(0.0f),
      soundMaximumSpeed(0.0f),
      loadDuration(10),
      hasBeenStolen(false),
      init21d(false),
      destination(0),
      init224(false),
      field225(false),
      body(0),
      field264(0.0f),
      init268(0.0f),
      groundOffset(0.0f),
      enabledSceneNode(0),
      beaconNode(0),
      driver(0),
      enterAnim(0),
      exitAnim(0),
      maxSpeed2a0(0.0f),
      field2a4(0),
      spawnType(-1),
      hornPlaying(false),
      skidHandle(-1),
      skidPlaying(false),
      firstPool(-1),
      firstPooledNode(0),
      node2c0(0),
      secondPool(-1),
      secondPooledNode(0),
      collisionMeshData(0),
      exploding(false),
      explosionFinished(false),
      fireSwitch(false),
      doorSoundSuppression(0),
      morphingMesh(0),
      field390(false),
      field391(false),
      maxHealth(100),
      health(100),
      achievementId(-1),
      field3a4(0),
      sirenChannel(-1),
      field3cc(-5000),
      animationClipIndex(999999),
      speed(0.0f),
      init3d8(0.0f),
      field3dc(0.0f),
      field3e0(0.0f),
      field3e4(0.0f),
      field3e8Float(0.0f),
      leftDoorClosed(true),
      rightDoorClosed(true),
      leftDoorClosing(false),
      rightDoorClosing(false),
      leftDoorOpening(false),
      rightDoorOpening(false),
      field3fa(false),
      immobilized(false),
      init3fc(1000.0f)
{
    dayEnvMap = true;
    initb4 = 20.0f * 1000.0f / 3600.0f;  // 20 km/h in m/s
    Application::GetInstance();
}

// The gearbox: one gear up or down when the speed passes the limits of the profile.
void Vehicle::_shiftGears(unsigned int speed)
{
    if (getVelDirec() == 3) {
        gear = -1;
        return;
    }
    if (gear == -1)
        gear = 1;

    const int currentGear = gear;
    const gameloft::vehicle::gear_profiles::GearProfile& profile =
        gameloft::vehicle::gear_profiles::profiles[init118];
    if (currentGear < profile.gearCount
        && static_cast<float>(speed) >= profile.shiftSpeeds[currentGear - 1] * soundMaximumSpeed)
        gear = currentGear + 1;
    else if (currentGear > 1
        && static_cast<float>(speed) < profile.shiftSpeeds[currentGear - 2] * soundMaximumSpeed)
        gear = currentGear - 1;
}

static const char s_doorFrontLeftNode[] = "dummy_door_front_left-node";
static const char s_doorFrontRightNode[] = "dummy_door_front_right-node";
static const char s_sittingPosition0Node[] = "player_sitting_position_00-node";
static const char s_sittingPosition1Node[] = "player_sitting_position_01-node";
static const char s_bodySkinMorpherMesh[] = "car_body-mesh-morpher-skin";
static const char s_shadowNode[] = "shadow-node";

// Fields of the definition record, the scene nodes of a vehicle that has no node pool, and the
// engine sounds.
void Vehicle::Load(const Structs::Vehicle& data)
{
    LevelObject::Load(data, 0);
    switch (GetMetatype()) {
    case 58:
    case 59:
    case 96:
    case 184:
        engineLoadFlag = false;
        break;
    }
    vehicleIndex = data.vehicleIndex;
    enterAnim = reinterpret_cast<unsigned char*>(data.enterAnim);
    exitAnim = reinterpret_cast<unsigned char*>(data.exitAnim);
    init3a8 = data.value16;
    controlType = data.controlType;
    init118 = data.value132;
    init8c = data.value112;
    forwardForce = data.forwardForce;
    reverseForce = data.reverseForce * data.reverseScale;
    init98 = data.mass;
    inita4 = init98 * (double)9.80665f;
    inita8 = data.value128;
    initac = data.value88;
    inita0 = data.value224;
    skidThreshold = data.skidThreshold;
    maxSpeed2a0 = static_cast<float>(data.maxSpeed) * 1000.0f / 3600.0f;
    defaultRadioStation = data.radioStation;
    inite8 = data.value204;
    initec = data.value192;
    initf0 = data.value196;
    initf4 = data.value200;
    trailWidth = data.trailWidth;
    initfc = data.value228;
    initb8 = data.value124;
    initb0 = data.value92;
    init108 = data.value208;
    init10c = data.value212;
    lowVehicle = data.lowVehicle;
    init144 = data.value68;
    damageFactor = data.damageFactor;
    maxHealth = data.maxHealth;
    health = data.health;
    achievementId = data.achievementId;
    init3b0 = data.value172;
    init3b4 = data.value160;
    init3b8 = data.value108;
    init3bc = data.value148;
    init3c0 = data.value144;
    init148 = data.value116;
    doorAnimSpeed = data.doorAnimSpeed;
    if (!hasSceneNodePool()) {
        GS3DStuff::SetColor(sceneNode, glitch::video::SColor(255, 102, 102, 102), GS3DStuff::Color3);
        GS3DStuff::SetColor(sceneNode, glitch::video::SColor(255, 229, 229, 229), GS3DStuff::Color2);
        Device* device = Application::GetInstance()->GetDevice();
        Vector3 angles;
        GetRotation().toEulerDegree(angles);
        rotationX = angles.X;
        rotationY = angles.Y;
        rotationZ = angles.Z;
        morphingMesh = static_cast<glitch::collada::CRootSceneNode*>(sceneNode)->getMorphingMesh();
        leftDoorAnimator = glitch::collada::CColladaDatabase::constructAnimator(
            reinterpret_cast<const char*>(enterAnim), &glitch::collada::CColladaDatabase::DefaultFactory);
        rightDoorAnimator = glitch::collada::CColladaDatabase::constructAnimator(
            reinterpret_cast<const char*>(exitAnim), &glitch::collada::CColladaDatabase::DefaultFactory);
        leftDoorAnimator->getTimelineCtrl()->setLoop(false);
        leftDoorAnimator->getTimelineCtrl()->setCurrentTime(leftDoorAnimator->getTimelineCtrl()->endTime);
        sceneNode->addAnimator(leftDoorAnimator);
        leftDoorAnimator->drop();
        rightDoorAnimator->getTimelineCtrl()->setLoop(false);
        rightDoorAnimator->getTimelineCtrl()->setCurrentTime(rightDoorAnimator->getTimelineCtrl()->endTime);
        sceneNode->addAnimator(rightDoorAnimator);
        rightDoorAnimator->drop();
        leftDoorDummy = sceneNode->getSceneNodeFromUID(s_doorFrontLeftNode);
        rightDoorDummy = sceneNode->getSceneNodeFromUID(s_doorFrontRightNode);
        node158 = sceneNode->getSceneNodeFromUID(s_sittingPosition0Node);
        node15c = sceneNode->getSceneNodeFromUID(s_sittingPosition1Node);
        repairMaterialNode = sceneNode->getSceneNodeFromUID(s_bodySkinMorpherMesh);
        enabledSceneNode = sceneNode->getSceneNodeFromUID(s_shadowNode);
        if (enabledSceneNode)
            enabledSceneNode->getFirstChild()->setRenderingLayer(1);
        loadExtraNodeElements();
        if (flags4 & 1)
            CreateBody();
        enableSkinning(false);
        enableBackfaceCulling(true);
        if (enabledSceneNode)
            device->sceneManager->root->addChild(enabledSceneNode);
    }
    loadExplosion();
    carSounds = new (CustomAlloc(572,
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 1068, 1)) CarSounds();
    if (carSounds) {
        carSoundParameters = new (CustomAlloc(sizeof(CarSoundParameters),
            "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 1072, 1)) CarSoundParameters();
        carSoundMode = 0;
        carSoundParameters->load = 0;
        soundMaximumSpeed = data.maxSpeed;
        loadCountdown = 0;
        InitNPCEngineSounds(data.npcEngineType);
        switch (data.engineType) {
        case 0: Init4CylNaSounds(); break;
        case 1: InitV6naSounds(); break;
        case 2: InitV6TurboSounds(); break;
        case 3: InitV8Z06Sounds(); break;
        case 4: InitSuperbikeSounds(); break;
        case 5: InitMotocrossSounds(); break;
        case 6: InitBoatSounds(); break;
        case 7: InitSpeedBoatSounds(); break;
        case 8: InitSwampBoatSounds(); break;
        case 9: break;  // no sounds; the written-out case fixes the order of the calls
        case 10: InitV12LamborghiniSounds(); break;
        case 11: InitF450Sounds(); break;
        case 12: InitRUFSounds(); break;
        }
    }
    for (int i = 0; i < data.valueCount; ++i)
        customVector.push_back(data.values[i]);
    delete[] data.values;
}

Vehicle::~Vehicle()
{
    _cleanupSounds(true);
    stopSiren();
    Player* player = Player::s_player;
    if (flags & (1u << 16)) {
        showHighlight(-1);
        CHudManager::displayOnMinimap(this, false, true);
    }
    if (Player::s_player) {
        if (Player::s_player->getVehicle() == this) {
            player->stopDriving(true);
            player->setVehicle(0);
            player->drivingState = 0;
            player->setLastUsedVehicle(0);
        }
        if (Player::s_player->getMoveTarget() == this) {
            player->initMoveTo(0);
            player->Stop();
        }
    }
    if (body) {
        DestroyWheels();
        Box2DUserInfo* info = static_cast<Box2DUserInfo*>(body->userData);
        if (info) {
            info->~Box2DUserInfo();
            Box2DUserInfo::Free(info);
            body->userData = 0;
        }
        PhysicAttributes::s_world->DestroyBody(body);
        body = 0;
    }
    delete physics;
    physics = 0;
    {
        EventManager* events = EventManager::s_eventManager;
        EvVehicleDestroyed event(this);
        events->raise(event);
    }
    delete carSounds;
    delete carSoundParameters;
    delete[] enterAnim;
    enterAnim = 0;
    delete[] exitAnim;
    exitAnim = 0;
    if (explosionAnimator)
        explosionAnimator->drop();
    if (s_nodePoolID[objectType] == 0xff && enabledSceneNode) {
        Application::GetInstance()->GetDevice()->sceneManager->root->removeChild(enabledSceneNode);
        enabledSceneNode = 0;
    }
    if (wheelCount > 0) {
        delete[] wheels;
        wheels = 0;
    }
    customVector.clear();
    passengers.clear();
}

static const char s_smokeDummyNode[] = "dummy_p_smoke_00-node";
static const char s_smokeEffect[] = "./p_smoke_00.bdae";
static const char s_fireEffect[] = "./p_fire_00.bdae";
static const char s_carTextureDamageMaterial[] = "car_texture_damage";

struct ShadowRenderLink {
    int unobserved0;
};

class ShadowRenderable : public ShadowRenderLink {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void setRenderingLayer(int layer); // slot 53 (+212)
};

inline ShadowRenderable* getRenderable(ShadowRenderLink* link)
{
    return link ? static_cast<ShadowRenderable*>(link) : 0;
}

struct RootSetupRecord {
    unsigned char unobserved0[8];
    void* value;                               // +8
};

struct RootSceneNodeView {
    unsigned char unobserved0[244];
    ShadowRenderLink* renderLink;              // +244
    unsigned char unobserved248[328 - 248];
    glitch::collada::CColladaDatabase database; // +328
    unsigned char unobserved329[356 - 329];
    RootSetupRecord* record;                   // +356
};

typedef boost::intrusive_ptr<glitch::IReferenceCounted> TextureHandle;

static inline TextureHandle getMaterialTexture(const glitch::collada::CColladaDatabase& database, const char* name)
{
    TextureHandle texture;
    const glitch::collada::SMaterial* material = database.getMaterial(name);
    if (material) {
        for (int i = 0; i < material->parameterCount; ++i) {
            const glitch::collada::SMaterialParameter& parameter = material->parameters[i];
            if (parameter.type == 11 && *parameter.sampler) {
                texture = (*parameter.sampler)->image->texture;
                break;
            }
        }
    }
    return texture;
}

void* Vehicle::setupSceneNode(int index, glitch::scene::ISceneNode* node, int flags, void** nodes)
{
    using namespace glitch;
    void* result = LevelObject::setupSceneNode(index, node, flags, nodes);
    Application::GetInstance();
    RootSceneNodeView* root = reinterpret_cast<RootSceneNodeView*>(node);
    nodes[0] = root->record->value;

    scene::ISceneNodeAnimator* animator =
        collada::CColladaDatabase::constructAnimator((const char*)enterAnim, &collada::CColladaDatabase::DefaultFactory);
    animator->getTimelineCtrl()->setLoop(false);
    animator->getTimelineCtrl()->setCurrentTime(animator->getTimelineCtrl()->endTime);
    node->addAnimator(animator);
    nodes[1] = animator;
    animator->drop();

    animator = collada::CColladaDatabase::constructAnimator((const char*)exitAnim, &collada::CColladaDatabase::DefaultFactory);
    animator->getTimelineCtrl()->setLoop(false);
    animator->getTimelineCtrl()->setCurrentTime(animator->getTimelineCtrl()->endTime);
    node->addAnimator(animator);
    nodes[2] = animator;
    animator->drop();

    nodes[3] = node->getSceneNodeFromUID(s_doorFrontLeftNode);
    nodes[4] = node->getSceneNodeFromUID(s_doorFrontRightNode);
    nodes[5] = node->getSceneNodeFromUID(s_sittingPosition0Node);
    nodes[6] = node->getSceneNodeFromUID(s_sittingPosition1Node);
    nodes[9] = node->getSceneNodeFromUID(s_bodySkinMorpherMesh);

    scene::ISceneNode* shadow = node->getSceneNodeFromUID(s_shadowNode);
    shadowNode = shadow;
    if (shadow)
        getRenderable(reinterpret_cast<RootSceneNodeView*>(shadow)->renderLink)->setRenderingLayer(1);
    nodes[10] = shadow;

    nodes[12] = node->getSceneNodeFromUID(s_smokeDummyNode);
    if (nodes[12]) {
        nodes[13] = (void*)SceneNodeManager::getInstance()->findOrCreatePool(s_smokeEffect, gNumPooledSmoke, 0);
        nodes[14] = (void*)SceneNodeManager::getInstance()->findOrCreatePool(s_fireEffect, gNumPooledFire, 0);
    }
    dayEnvMap = true;

    TextureHandle texture = getMaterialTexture(root->database, s_carTextureMaterial);
    TextureHandle damageTexture = getMaterialTexture(root->database, s_carTextureDamageMaterial);
    nodes[7] = texture.get();
    nodes[8] = damageTexture.get();
    return result;
}

void Vehicle::playSiren()
{
    sirenChannel = SoundManager::getInstance()->play3D(115, GetPosition(), true, true, 2000);
}

void Vehicle::SetRotation(const glitch::core::quaternion& rotation)
{
    LevelObject::SetRotation(rotation);
    glitch::core::vector3d<float> angles;
    rotation.toEulerDegree(angles);
    rotationX = angles.X;
    rotationY = angles.Y;
    rotationZ = angles.Z;
}

void Vehicle::addPassenger(Character* passenger)
{
    passengers.push_back(passenger);
}

static const char s_bodyMorpherMesh[] = "car_body-mesh-morpher";
static const char s_bodyMesh[] = "car_body-mesh";

// Copies one of the spare texture coordinate sets over the active one: the first spare set, or a
// random one.
void Vehicle::SetUv(bool random)
{
    const char* const names[] = { s_bodySkinMorpherMesh, s_bodyMorpherMesh, s_bodyMesh };
    glitch::scene::ISceneNode* node = 0;
    for (int i = 0; i < 3; ++i) {
        node = sceneNode->getSceneNodeFromUID(names[i]);
        if (node)
            break;
    }
    if (!node)
        return;

    boost::intrusive_ptr<glitch::scene::IMesh> mesh = node->getMesh();
    for (int i = mesh.get()->getMeshBufferCount(); --i >= 0;) {
        boost::intrusive_ptr<glitch::scene::IMeshBuffer> held = mesh.get()->getMeshBuffer(i);
        glitch::scene::IMeshBuffer* const buffer = held.get();
        const unsigned int vertexCount = buffer->streams->vertexCount;
        const unsigned char streamCount = buffer->streams->streamCount;
        if (streamCount > 1) {
            unsigned char index = 2;
            if (random)
                index = static_cast<unsigned int>(rand()) % (streamCount - 1) + 2;
            glitch::video::SVertexStream* stream = buffer->streams->getStream(index);
            unsigned char* source = static_cast<unsigned char*>(
                stream->buffer->map(glitch::video::EBMA_READ)) + stream->offset;
            {
                glitch::video::SMapBuffer<glitch::video::EBMA_WRITE> mapping(
                    buffer->streams->getStream(1)->buffer);
                b2Vec2* coordinates = static_cast<b2Vec2*>(mapping.get());
                for (int vertex = 0; vertex < vertexCount; ++vertex) {
                    b2Vec2& target = coordinates[vertex];
                    const b2Vec2& value = stream->getElement<b2Vec2>(source, vertex);
                    const float v = value.y;
                    const float u = value.x;
                    target.y = v;
                    target.x = u;
                }
            }
            if (source)
                stream->buffer->unmap();
        }
    }
}

void Vehicle::OnSpawn()
{
    if (hasSceneNodePool() && !sceneNode)
        grabSceneNode(0, 0);
    hasBeenStolen = false;
    flags4 |= 2;
    LevelObject::OnSpawn();
    init();
    sceneNode->setVisible(true);
    ResetBodyPosition();
    if (enabledSceneNode)
        enabledSceneNode->setVisible(true);
    flags4 |= 4;
    SetUv(true);
    _resetLights();
    flags &= ~2u;
}

void Vehicle::repair(bool silent)
{
    field3cc = -5000;
    if (enabledSceneNode)
        GS3DStuff::SetAlpha(enabledSceneNode, 255, GS3DStuff::Color0);
    if (sceneNode)
        GS3DStuff::SetAlpha(sceneNode, 255, GS3DStuff::Color0);
    if (firstPooledNode)
        firstPooledNode->setVisible(false);
    if (secondPooledNode)
        secondPooledNode->setVisible(false);
    if (explosionTimeline) {
        enableSkinning(false);
        toggleInterior(false);
        sceneNode->removeAnimator(explosionAnimator);
    }

    exploding = false;
    explosionFinished = false;
    explosionFlag = false;
    if (silent) {
        health = 10;
        return;
    }

    health = getMaxHealth();
    morphingMesh->setFrontWeight(0.0f);
    morphingMesh->setBackWeight(0.0f);
    if (repairMaterialPending) {
        boost::intrusive_ptr<glitch::video::CMaterial> material;
        if (repairMaterialNode)
            material = repairMaterialNode->getMaterial(0).get();
        else
            material = skinNode->getMaterial(0);
        GS3DStuff::ChangeMaterialTexture(material, repairTexture);
        repairMaterialPending = false;
    }
    _resetLights();
    showWheels();
    doorSoundSuppression = 2;
    closeDoor(true);
    leftDoorAnimator->getTimelineCtrl()->setCurrentTime(leftDoorAnimator->getTimelineCtrl()->endTime);
    closeDoor(false);
    rightDoorAnimator->getTimelineCtrl()->setCurrentTime(rightDoorAnimator->getTimelineCtrl()->endTime);
    sceneNode->resetTransform(true);
    if (skinMesh)
        skinMesh->resetTransform(true);
    ResetBodyPosition();
}

void Vehicle::OnDespawn()
{
    notifyCharactersOfDespawn();
    LevelObject::OnDespawn();
    field3cc = -5000;
    flags4 &= ~0x1000;
    stopSiren();
    repair(false);
    Stop();
    clean();
    _cleanupSounds(true);
    aiTarget = 0;
    if (driver)
    {
        driver->flags4 |= 0x80;
        driver->reparentToWorld();
        GS3DStuff::forceDespawn(driver);
    }
    if (!passengers.empty())
    {
    for (int i = 0; (unsigned int)i < passengers.size(); i++)
    {
        if (passengers[i])
        {
            passengers[i]->flags4 |= 0x80;
            passengers[i]->reparentToWorld();
            GS3DStuff::forceDespawn(passengers[i]);
        }
    }
    passengers.clear();
    }
    setDriver(0);
    if (hasSceneNodePool())
        dropSceneNode();
    else
        sceneNode->setVisible(false);
}

// Adapted from gangstar-wch-decomp 69988911, src/game/vehicles/Vehicle.cpp:4337. The shift tests bit 16
// of the player's state.
void Vehicle::disable()
{
    if (!isEnabled())
        return;
    if (flags & 0x02000000u)
        tagForKill(false);

    Player* player = Player::s_player;
    Character* character = player->asCharacter();
    if (this == player->getVehicle())
    {
        CHudManager* hud = CHudManager::s_hudManager;
        if (hud->m_minimap)
            hud->m_minimap->setFollowedObject(character);
        if (character->isInAVehicle() || static_cast<int>(player->stateFlags << 15) < 0)
        {
            player->exitVehicle(false);
            character->setAnimation(83, 1.0f, false, 6, 125, false);
            hud = CHudManager::s_hudManager;
            if (hud->m_minimap)
                hud->m_minimap->setFollowedObject(character);
        }
        else
        {
            CameraManager::getInstance()->enterMode(0, reinterpret_cast<LevelObject*>(character), 0.3f, false);
        }
    }
    if (this == character->aiGetVehicle())
        character->aiSetVehicle(0);

    notifyCharactersOfDespawn();
    stopSiren();
    _cleanupSounds(true);
    repair(false);
    Stop();
    clean();

    Character* driver = getDriver();
    if (driver)
    {
        if (driver != character)
        {
            if (driver->attachedBody)
            {
                if (driver->isCurrentPlayer())
                    static_cast<Player*>(driver)->exitVehicle(true);
            }
            else
            {
                GameObjectManager::s_gom->despawn(reinterpret_cast<LevelObject*>(driver));
            }
        }
    }
    aiTarget = 0;
    LevelObject::disable();
}

void Vehicle::enable()
{
    const int wasEnabled = isEnabled();
    LevelObject::enable();
    flags &= ~(1u << 28);
    if (!wasEnabled) {
        init();
        if (enabledSceneNode)
            enabledSceneNode->setVisible(true);
        flags4 |= 4u;
    }
    repair(false);
    hasBeenStolen = false;
}

void Vehicle::init()
{
    if (!body)
        CreateBody();

    for (int i = 0; i < wheelCount; i++)
        wheels[i].onGround = false;

    field3e4 = 0.0f;
    field225 = false;
    collisionFlags = false;
    field2a4 = 0;
    hornPlaying = false;
    skidPlaying = false;
    field3a4 = 0;
    speed = 0.0f;
    const float restored = maxSpeed2a0;
    if (!(flags & (1u << 29)))
        targetSpeed29c = restored;
    repair(false);
    field1a8 = true;
    field125 = false;
    SetUv(false);
    field114 = 0;
    lights[1].SetVisible(false);
}

void Vehicle::LightNodeInfo::UpdateVisible(int dt, float health)
{
    int index = (int)((1.0f - health) * 10.0f);
    const FlickerInterval& interval = gFlickerIntervals[index];
    if (!interval.enabled)
    {
        SetVisible(false, false);
        return;
    }
    if (!interval.flicker)
    {
        SetVisible(true, true);
        state.side = -1;
        return;
    }
    state.timer -= dt;
    if (state.timer < 0)
    {
        if (state.on)
        {
            state.timer = interval.onTime;
            state.flickerOff = !state.flickerOff;
        }
        else
        {
            state.timer = interval.offTime;
        }
        if (state.timer > 0)
            state.on = !state.on;
    }
    bool visible;
    if (state.on)
    {
        visible = true;
    }
    else if (state.flickerOff && ((state.timer >> state.shift) & 1))
    {
        visible = true;
        state.shift = rand() % 5 + 4;
    }
    else
    {
        visible = false;
    }
    if (state.side == -1)
        state.side = rand() % 2;
    if (state.side)
        SetVisible(visible, true);
    else
        SetVisible(true, visible);
}

void Vehicle::HandleLights(float dt)
{
    LightNodeInfo* brake = &lights[0];
    LightNodeInfo* reverse = &lights[2];
    LightNodeInfo* head = &lights[1];
    const bool night = DayTime::s_dayTime.getHour() > 17 || DayTime::s_dayTime.getHour() <= 4;
    Character* currentDriver = driver;
    if (morphingMesh && night && currentDriver)
        head->UpdateVisible((int)(dt * 1000.0f), morphingMesh->getFrontWeight());
    else
        head->SetVisible(false, false);

    if ((flags & 2) && brake->HasDummies() && morphingMesh->getBackWeight() < 0.35) {
        if (driveState == 3) {
            brake->SetVisible(false);
            reverse->SetVisible(true);
            reverse->StartAnim(false);
        } else if (driveState == 1) {
            brake->SetVisible(true);
            reverse->SetVisible(false);
            brake->StartAnim(false);
        }
    }
    if (!(flags & 2) && brake->HasDummies()) {
        brake->SetVisible(false);
        reverse->SetVisible(false);
        brake->ResetAnim();
        reverse->ResetAnim();
    }

    if (beaconNode && (flags & 0x08000000) && !(beaconNode->flags & 1)) {
        beaconNode->setVisible(true);
        if (beaconNode->getAnimators().size() > 0) {
            glitch::scene::ITimelineController* controller =
                beaconNode->getAnimators().front()->getTimelineCtrl();
            if (controller) {
                controller->setLoop(true);
                controller->setCurrentTime(controller->startTime);
                controller->setSpeed(1.0f);
            }
        }
    }
    if (beaconNode && !(flags & 0x08000000)) {
        beaconNode->setVisible(false);
        if (beaconNode->getAnimators().size() > 0) {
            glitch::scene::ITimelineController* controller =
                beaconNode->getAnimators().front()->getTimelineCtrl();
            if (controller) {
                controller->setLoop(false);
                controller->setCurrentTime(controller->startTime);
                controller->setSpeed(0.0f);
            }
        }
    }
}

// One frame of a vehicle: fire and destruction, water, driver input, speed and sounds. The four
// vector3d products of the ground force stay in the order of the argument evaluation.
void Vehicle::Update(int elapsed)
{
    const bool fading = explosionFinished && !attachedBody;
    if (fading) {
        field3cc += elapsed;
        int alpha = static_cast<int>(static_cast<float>(field3cc) / 3000.0f * -255.0f + 255.0f);
        alpha = clamp(alpha, 0, 255);
        if (!alpha) {
            flags4 |= 0x1000;
            return;
        }
    }
    const bool shadowVisible = enabledSceneNode && (enabledSceneNode->flags & 1);
    if (shadowVisible)
        enabledSceneNode->setVisible(gPhonePerf.shadows ? gTweakEnableShadow : false);
    glf::Calendar calendar;
    DayTime::s_dayTime.getTime(calendar);
    changeEnvMapTex(calendar.hours > 5 && calendar.hours < 18);

    if (fireSwitch) {
        _setFire(elapsed);
        if (static_cast<unsigned int>(Application::GetInstance()->GetDevice()->timer->getTime() - fireTime) > 1000) {
            applyDamage(10, 2, 0);
            fireTime = Application::GetInstance()->GetDevice()->timer->getTime();
        }
        if (static_cast<unsigned int>(Application::GetInstance()->GetDevice()->timer->getTime() - fireStartTime) > 5000)
            fireSwitch = false;
        if (health <= 0)
            fireSwitch = false;
    } else if (!explosionFinished) {
        _handleDestruction(elapsed);
        if (sirenChannel != -1) {
            if (!(flags & 0x8000000))
                stopSiren();
            else if (!SoundManager::getInstance()->isSoundPlaying(115, sirenChannel))
                sirenChannel = -1;
            else
                SoundManager::getInstance()->setSourcePos(115, sirenChannel, GetPosition());
        } else if (flags & 0x8000000) {
            playSiren();
        }
    } else {
        if (flags & 0x2000000) {
            tagForKill(false);
            ScriptManager::getInstance()->taggedKilled();
        }
        glitch::scene::ITimelineController* timeline =
            firstPooledNode->getAnimators().front()->getTimelineCtrl();
        if (timeline) {
            timeline->setCurrentTime(timeline->startTime);
            timeline->setSpeed(0.0f);
        }
        timeline = secondPooledNode->getAnimators().front()->getTimelineCtrl();
        if (timeline) {
            timeline->setCurrentTime(timeline->startTime);
            timeline->setSpeed(0.0f);
        }
        if (skidPlaying) {
            SoundManager::getInstance()->stop(288, skidHandle, 0.0f);
            skidHandle = -1;
            skidPlaying = false;
        }
        return;
    }

    const bool wasInWater = field125;
    if (physics->material[0].type == PhysicAttributes::MATERIAL_TYPE_WATER) {
        if (GetPosition().Z < 0.0f)
            field125 = true;
        else
            field125 = false;
    } else {
        field125 = false;
    }
    if (field125 != wasInWater && field125)
        SoundManager::getInstance()->fireAndForget(s_splashSounds[rand() % 2], GetPosition());
    physics->Update(elapsed);

    const Vector3 position = GetPosition();
    driveState = getVelDirec();
    const unsigned int time = Application::GetInstance()->GetDevice()->timer->getRealTime();
    if (flags & 0x20000) {
        if (impactForce < velocity.getLength() / 1000.0f * 3600.0f)
            flags &= ~0x20000;
    }
    if (driver && driver->isCurrentPlayer() && field264 <= 0.0f) {
        if (driveState != 1 && driveState != 2 && init68 == 1 && isCompletelyGrounded() && !(flags & 0x20000)) {
            Stop();
            flags |= 0x60;
            init184 = time;
        }
        if ((flags & 0x20) && time - init184 > 199)
            flags &= ~0x60;
    }
    init1b4 += elapsed;
    if (field3dc > 0.0f)
        accelerate(field3dc);
    else if (field3dc < 0.0f)
        brake(-field3dc);
    if (field3e0 > 0.0f)
        turn(true, field3e0);
    else if (field3e0 < 0.0f)
        turn(false, -field3e0);
    if (initbc) {
        if (field3e4 > 0.0f)
            turn(true, field3e4);
        else if (field3e4 < 0.0f)
            turn(false, -field3e4);
    }
    if (field3e8Float != 0.0f)
        motionPitch(field3e8Float);
    field1a9 = false;
    targetSpeed = 0.0f;
    if (flags & 1)
        _processAccel(elapsed);
    else if (flags & 2)
        _processBrake(elapsed);
    else if (flags & 8)
        _processReverse(elapsed);
    else
        field1a9 = true;

    const float magnitude = velocity.getLength();
    if (!(flags & 4)) {
        const Vector3 force = -basisY * (magnitude * 100.0f / 200.0f) * static_cast<float>(elapsed);
        basis30.X += force.X;
        basis30.Y += force.Y;
        basis30.Z += force.Z;
        basis30.normalize();
    }
    speed = magnitude;
    const float kph = magnitude / 1000.0f * 3600.0f;
    if (Player::s_player->getVehicle() == this)
        AchievementManager::s_achievementManager->recordVehicleSpeed(static_cast<int>(kph));
    _applyStopCondition();
    spinWheels(static_cast<float>(elapsed));
    init68 = driveState;
    const unsigned int displayedSpeed = static_cast<unsigned int>(kph);
    _shiftGears(displayedSpeed);
    playDriveSfx(displayedSpeed);
    _updateNPCEngine(position, elapsed);
    if (kph > 10.0f) {
        if (isDoorOpened(true) && !leftDoorClosing)
            closeDoor(true);
        if (isDoorOpened(false) && !rightDoorClosing)
            closeDoor(false);
    }
    if (carSoundMode)
        UpdateCarSounds();
    if (collisionFlags) {
        if (static_cast<unsigned int>(Application::GetInstance()->GetDevice()->timer->getTime()) > static_cast<unsigned int>(collisionTime + 500))
            collisionFlags = 0;
    }
}

void Vehicle::explode(bool playSound, bool visible)
{
    if (exploding)
        return;
    if (driver && driver->isCurrentPlayer())
        driver->reparentToWorld();
    exploding = true;
    if (explosionTimeline) {
        if (interior) {
            enableSkinning(true);
            toggleInterior(true);
        }
        sceneNode->addAnimator(explosionAnimator);
        explosionTimeline->setClip(0);
        explosionTimeline->setLoop(false);
        if (visible)
            explosionTimeline->setCurrentTime(explosionTimeline->startTime);
        else
            explosionTimeline->setCurrentTime(explosionTimeline->endTime);
        glitch::scene::ITimelineController* timeline = explosionTimeline;
        timeline->userData = this;
        timeline->callback = VehicleExplosionAnimCallback;
    } else {
        postExplosion();
    }

    if (morphingMesh) {
        morphingMesh->addFrontWeight(1.0f);
        morphingMesh->addBackWeight(1.0f);
    }
    if (!repairMaterialPending
        && static_cast<float>(health) / static_cast<float>(maxHealth) < 0.5f) {
        boost::intrusive_ptr<glitch::video::CMaterial> material;
        if (repairMaterialNode)
            material = repairMaterialNode->getMaterial(0).get();
        else
            material = skinNode->getMaterial(0);
        GS3DStuff::ChangeMaterialTexture(material, damageTexture);
        repairMaterialPending = true;
    }

    health = 0;
    if (Player::s_player->getVehicle() == this) {
        Player::s_player->health = 0;
        Player* player = Player::s_player;
        player->stateFlags |= 0x4000;
        player->stateFlags &= ~0x2000;
    }
    if (playSound) {
        if (ScriptManager::getInstance()->isInCinematic())
            SoundManager::getInstance()->fireAndForget(286, 0, false, 0);
        else
            SoundManager::getInstance()->fireAndForget(286, GetPosition());
    }
    if (visible)
        Explosion::drawExplosion(0, GetPosition(), Vector3(50.0f, 50.0f, 50.0f));
    Explosion::applyExplosionDamage(this, this, GetPosition(), 700.0f, 800, false);

    Character* occupant = driver;
    if (occupant && occupant != Player::GetPlayer()) {
        occupant->health = 0;
        occupant->die(true, true);
        if (!occupant->attachedBody) {
            if (GameObjectManager::isCop(occupant))
                WantedLevelManager::getInstance()->incrementMayhemPoints(9);
            else
                WantedLevelManager::getInstance()->incrementMayhemPoints(8);
            GameObjectManager::s_gom->despawn(occupant);
        } else if (GameObjectManager::isBoat(this)) {
            occupant->hide();
        }
    }
    stopDriving();
    Stop();
    EventManager::s_eventManager->raise(EvVehicleDestroyed(this));
    stopSiren();
    explosionFlag = true;
    showHighlight(-1);
    CHudManager::displayOnMinimap(this, false, true);
    AchievementManager::s_achievementManager->recordDestroyedVehicle(*this);
    driver = 0;
}

static inline void startNodeAnim(glitch::scene::ISceneNode* node)
{
    glitch::scene::ITimelineController* timeline = node->getAnimators().front()->getTimelineCtrl();
    if (timeline) {
        timeline->setCurrentTime(static_cast<int>(static_cast<float>(timeline->startTime + timeline->endTime) * 0.5f));
        timeline->setSpeed(1.0f);
    }
}

// Handles a badly damaged vehicle. Out of the water it burns and explodes six seconds after its death, or only smokes
// below 30% health. In water it counts as destroyed once it has come to rest below the surface, unless the player is in it.
void Vehicle::_handleDestruction(int elapsed)
{
    bool inWater = false;
    for (int i = 0; i <= wheelCount; ++i) {
        if (physics->material[i].type == PhysicAttributes::MATERIAL_TYPE_WATER
            && GetPosition().Z < physics->GetWaterHeight(GetPosition())) {
            inWater = true;
            break;
        }
    }

    if (!inWater) {
        if (secondPooledNode && isDead()) {
            field3a4 += elapsed;
            if (field3a4 > 5999) {
                field3a4 = 0;
                if (this == Lock::getInstance()->target)
                    Lock::getInstance()->setTarget(0);
                explode(true, true);
            }
            secondPooledNode->setVisible(true);
            glitch::scene::ITimelineController* timeline =
                secondPooledNode->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setCurrentTime(static_cast<int>((timeline->startTime + timeline->endTime) * 0.5f));
                timeline->setSpeed(1.0f);
            }
            if (!skidPlaying && !explosionFlag) {
                skidHandle = SoundManager::getInstance()->play3D(288, GetPosition(), true, true, 0);
                if (skidHandle != -1)
                    skidPlaying = true;
            } else if (skidPlaying) {
                SoundManager::getInstance()->setSourcePos(288, skidHandle, GetPosition());
            }
            firstPooledNode->setVisible(true);
            timeline =
                firstPooledNode->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setCurrentTime(static_cast<int>((timeline->startTime + timeline->endTime) * 0.5f));
                timeline->setSpeed(1.0f);
            }
        } else if (firstPooledNode && static_cast<float>(health) / static_cast<float>(maxHealth) < 0.3
            && static_cast<float>(health) / static_cast<float>(maxHealth) > 0.0f) {
            firstPooledNode->setVisible(true);
            glitch::scene::ITimelineController* timeline =
                firstPooledNode->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setCurrentTime(static_cast<int>((timeline->startTime + timeline->endTime) * 0.5f));
                timeline->setSpeed(1.0f);
            }
        } else {
            glitch::scene::ITimelineController* timeline =
                firstPooledNode->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setCurrentTime(timeline->startTime);
                timeline->setSpeed(0.0f);
            }
            timeline = secondPooledNode->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setCurrentTime(timeline->startTime);
                timeline->setSpeed(0.0f);
            }
            if (skidPlaying) {
                SoundManager::getInstance()->stop(288, skidHandle, 0.0f);
                skidHandle = -1;
                skidPlaying = false;
            }
        }

        if (!repairMaterialPending && static_cast<float>(health) / static_cast<float>(maxHealth) < 0.3) {
            boost::intrusive_ptr<glitch::video::CMaterial> material;
            if (repairMaterialNode)
                material = repairMaterialNode->getMaterial(0).get();
            else
                material = skinNode->getMaterial(0);
            GS3DStuff::ChangeMaterialTexture(material, damageTexture);
            repairMaterialPending = true;
        }
    } else if (Player::s_player->getVehicle() != this) {
        const float height = skinNode->getBoundingBox().MaxEdge.Z;
        const float bottom = GetPosition().Z;
        const bool sunk = velocity.X == 0.0f && velocity.Y == 0.0f && velocity.Z == 0.0f
            && bottom + height < 0.0f;
        if (sunk) {
            health = 0;
            explosionFinished = true;
            stopDriving();
            Stop();
            EventManager::s_eventManager->raise(EvVehicleDestroyed(this));
            stopSiren();
            explosionFlag = true;
            AchievementManager::s_achievementManager->recordDestroyedVehicle(*this);
        }
    }
}

// Starts the fire node, its looping fire sound and the smoke node. Without a fire node the smoke shows only while the
// health is between 0% and 30%. Below 30% the damaged texture is applied once.
void Vehicle::_setFire(int)
{
    bool inWater = false;
    for (int i = 0; i <= wheelCount; ++i) {
        if (physics->material[i].type == PhysicAttributes::MATERIAL_TYPE_WATER) {
            inWater = true;
            break;
        }
    }
    (void)inWater;

    if (secondPooledNode) {
        secondPooledNode->setVisible(true);
        startNodeAnim(secondPooledNode);
        if (!skidPlaying && !explosionFlag) {
            skidHandle = SoundManager::getInstance()->play3D(288, GetPosition(), true, true, 0);
            if (skidHandle != -1)
                skidPlaying = true;
        } else if (skidPlaying) {
            SoundManager::getInstance()->setSourcePos(288, skidHandle, GetPosition());
        }
        firstPooledNode->setVisible(true);
        startNodeAnim(firstPooledNode);
    } else {
        if (firstPooledNode && static_cast<float>(health) / static_cast<float>(maxHealth) < 0.3
            && static_cast<float>(health) / static_cast<float>(maxHealth) > 0.0f) {
            firstPooledNode->setVisible(true);
            startNodeAnim(firstPooledNode);
        } else {
            glitch::scene::ITimelineController* timeline =
                firstPooledNode->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setCurrentTime(timeline->startTime);
                timeline->setSpeed(0.0f);
            }
            timeline = secondPooledNode->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setCurrentTime(timeline->startTime);
                timeline->setSpeed(0.0f);
            }
            if (skidPlaying) {
                SoundManager::getInstance()->stop(288, skidHandle, 0.0f);
                skidHandle = -1;
                skidPlaying = false;
            }
        }
    }

    if (!repairMaterialPending && static_cast<float>(health) / static_cast<float>(maxHealth) < 0.3) {
        boost::intrusive_ptr<glitch::video::CMaterial> material;
        if (repairMaterialNode)
            material = repairMaterialNode->getMaterial(0).get();
        else
            material = skinNode->getMaterial(0);
        GS3DStuff::ChangeMaterialTexture(material, damageTexture);
        repairMaterialPending = true;
    }
}

// Impact and splash sound ids.
const int Vehicle::s_smallImpactSounds[3] = { 295, 296, 297 };
const int Vehicle::s_mediumImpactSounds[3] = { 292, 293, 294 };
const int Vehicle::s_hardImpactSounds[3] = { 289, 290, 291 };
const int Vehicle::s_splashSounds[2] = { 196, 197 };

// Smoke and fire effects kept in the scene node pools.
int gNumPooledSmoke = 32;
int gNumPooledFire = 8;

bool Vehicle::s_radioOn = true;

// Indexed by (1 - health) * 10. UpdateVisible hides the lights for the first two
// rows, flickers with the times (milliseconds) of the next four, and shows them
// steadily for the rest.
FlickerInterval gFlickerIntervals[11] = {
    { 0, 0, 0x7fffffff, 0x7fffffff },
    { 0, 0, 0x7fffffff, 0x7fffffff },
    { 50, 100, 1000, 4000 },
    { 50, 100, 1000, 4000 },
    { 50, 100, 1000, 4000 },
    { 50, 100, 1000, 4000 },
    { 1, 1, 0, 0 },
    { 1, 1, 0, 0 },
    { 1, 1, 0, 0 },
    { 1, 1, 0, 0 },
    { 1, 1, 0, 0 },
};
