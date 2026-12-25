// CGameFactory.cpp: Miami translation unit (retail file symbol index 5474).
// Reconstructed from Miami retail assembly (retail path sources/Utils). The
// class views are partial: only the fields and virtual slots that the matched
// functions use. Field names are inferred from use.
// Every game function of the file is matched. The two factory D1s are
// uncredited foreign COMDATs (retail keeps those in Application.cpp), and the
// D2s, absent from retail, are discarded; `used` on the inline destructors
// keeps the D2s in the form that the harness discards.
//
// Built with -fno-data-sections: retail addresses both name arrays from one
// anchor. Strings that the linker shares with other files are named arrays in
// sections of their own.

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

extern "C" char* strstr(const char* text, const char* pattern);

void* CustomAlloc(unsigned int size, const char* source, int line, int category);
void GlitchFree(void* pointer);

inline void* operator new(unsigned int size, const char* source, int line, int category)
{
    return CustomAlloc(size, source, line, category);
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT {
    EMH_DEFAULT
};
}
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {};
}
}

// The parts of STLport that the material map and the texture names use.
namespace stlp_priv {
template <class Traits> struct _Eq_traits {};
}

namespace std {
template <class T> struct char_traits {};
template <class T> struct less {};
template <class T> class allocator {};

template <class A, class B> struct pair {
    typedef A first_type;

    pair(const A& first, const B& second) : first(first), second(second) {}
    ~pair();

    A first;
    B second;
};

template <class First, class Second, class Predicate>
First search(First first, First last, Second patternFirst, Second patternLast, Predicate predicate);

template <class C, class Traits, class Alloc>
class basic_string {
public:
    static const unsigned int npos = ~0u;

    basic_string(const C* text)
    {
        endOfStorage = buffer.staticBuffer + 16;
        finish = buffer.staticBuffer;
        _M_range_initialize(text, text + __builtin_strlen(text));
    }

    basic_string(const basic_string& other)
    {
        endOfStorage = buffer.staticBuffer + 16;
        finish = buffer.staticBuffer;
        _M_range_initialize(other.begin(), other.finish);
    }

    ~basic_string()
    {
        if (endOfStorage != buffer.staticBuffer + 16 && buffer.start != 0)
            GlitchFree(buffer.start);
    }

    basic_string& operator=(const basic_string& other)
    {
        if (&other != this)
            _M_assign(other.begin(), other.finish);
        return *this;
    }

    basic_string& operator=(const C* text)
    {
        _M_assign(text, text + __builtin_strlen(text));
        return *this;
    }

    const C* begin() const
    {
        return endOfStorage == buffer.staticBuffer + 16 ? buffer.staticBuffer : buffer.start;
    }

    unsigned int size() const
    {
        C* last = finish;
        const C* first = begin();
        return last - first;
    }

    unsigned int find(const C* text, unsigned int position = 0) const
    {
        return find(text, position, __builtin_strlen(text));
    }

    unsigned int find(const C* text, unsigned int position, unsigned int count) const
    {
        const unsigned int length = finish - begin();
        if (position >= length || position + count > length)
            return npos;
        const C* result = search(begin() + position, static_cast<const C*>(finish), text, text + count,
                                 stlp_priv::_Eq_traits<Traits>());
        return result != finish ? result - begin() : npos;
    }

private:
    void _M_range_initialize(const C* first, const C* last);
    basic_string& _M_assign(const C* first, const C* last);

    union {
        C* start;
        C staticBuffer[16];
    } buffer;         // +0
    C* finish;        // +16
    C* endOfStorage;  // +20
};

template <class C, class Traits, class Alloc>
bool operator<(const basic_string<C, Traits, Alloc>& left, const basic_string<C, Traits, Alloc>& right);
}

typedef std::basic_string<char, std::char_traits<char>,
                          glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > MaterialName;

namespace boost {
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
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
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
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* temporary = px;
        px = other.px;
        other.px = temporary;
    }
    T* operator->() const { return px; }
    T* get() const { return px; }

    // boost's safe bool.
    typedef T* intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }

private:
    T* px;
};
}

namespace glitch {
template <class T> class ISharedMemoryBlockHeader;

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
    void grab() const { ++referenceCount; }
    bool drop() const;

    mutable int referenceCount; // +4
};

inline void intrusive_ptr_add_ref(const IReferenceCounted* object)
{
    object->grab();
}

inline void intrusive_ptr_release(const IReferenceCounted* object)
{
    object->drop();
}

namespace core {
template <class T> class aabbox3d;
template <class T> class CMatrix4;
}

namespace scene {
class ISceneNode;
class IMeshBuffer;
}

namespace video {
class IVideoDriver;
class CMaterialVertexAttributeMap;

class ITexture : public IReferenceCounted {
public:
    const MaterialName& getName() const { return name; }

private:
    int unknown8;
    MaterialName name; // +0x0c
};

enum E_SHADER_PARAMETER_TYPE {
    ESPT_TEXTURE = 2,
    ESPT_COLOR_5 = 5,
    ESPT_COLOR_6 = 6,
    ESPT_COLOR_7 = 7,
    ESPT_COLOR_8 = 8,
    ESPT_FLOAT_10 = 10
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
    int referenceCount; // +0
    unsigned char getTechniqueID(const char* name) const;
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;
};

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
    int referenceCount;          // +0
    CMaterialRenderer* renderer; // +4
    unsigned char technique;     // +8
};

inline void intrusive_ptr_add_ref(CMaterialRenderer* renderer)
{
    ++renderer->referenceCount;
}

inline void intrusive_ptr_add_ref(CMaterial* material)
{
    ++material->referenceCount;
}
void intrusive_ptr_release(CMaterial* material);
}
}

// Emitted by another translation unit.
namespace boost {
template <> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
}

namespace glitch {

namespace scene {
class IMesh : public IReferenceCounted {
public:
    virtual IMesh* clone() const = 0;
    virtual unsigned getMeshBufferCount() const = 0;
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(unsigned index) const = 0;
    virtual const boost::intrusive_ptr<video::CMaterial>& getMaterial(unsigned index) const = 0;
    virtual const boost::intrusive_ptr<video::CMaterialVertexAttributeMap>&
        getMaterialVertexAttributeMap(unsigned index) const = 0;
    virtual void setMaterial(unsigned index, const boost::intrusive_ptr<video::CMaterial>& material,
                             const boost::intrusive_ptr<video::CMaterialVertexAttributeMap>& map) = 0;
    virtual const core::aabbox3d<float>& getBoundingBox() const = 0;
    virtual void setBoundingBox(const core::aabbox3d<float>& box) = 0;
    virtual void* getUserProperty() const;
};
}

namespace res {
struct String;
template <class T> class vector;
}

namespace collada {
class CColladaFactory;
class CColladaDatabase;
struct SController;
class CRootSceneNode;
struct SLibraryAnimationClips;
struct SLight;
class SEffectList;
struct SInstanceMaterial;
struct SGeometry {
    const char* id;   // +0
    const char* name; // +4
};
struct SNode;
struct SCamera;
struct SInstanceModularSkin;
struct SCoronas;
struct SEmitter;
struct SForce;
enum E_PREPARE_BUFFER_STEP {};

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

struct SRenderPass {
    unsigned char unknown0[0x58];
    unsigned int flags;              // +0x58

    bool isBlended() const { return (flags >> 19) & 1; }
};

struct STechnique {
    unsigned char unknown0[8];
    SRenderPass* pass;               // +0x08
};

struct SEffect {
    unsigned char unknown0[4];
    const char* name;                // +0x04
    unsigned char unknown8[4];
    STechnique* technique;           // +0x0c
    int parameterCount;              // +0x10
    SEffectParameter* parameters;    // +0x14

    int getParameterCount() const { return parameterCount; }
    const SEffectParameter& getParameter(int index) const { return parameters[index]; }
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

struct SMaterial {
    unsigned char unknown0[0x10];
    int parameterCount;              // +0x10
    SEffectParameter* parameters;    // +0x14

    int getParameterCount() const { return parameterCount; }
};

class IMesh : public scene::IMesh {
public:
    virtual int getType() const = 0;
    virtual void onAnimate(unsigned time);
    virtual void onPrepareBufferForRendering(E_PREPARE_BUFFER_STEP step, video::IVideoDriver* driver,
                                             unsigned index) = 0;
    virtual void releaseProcessBuffer(video::IVideoDriver* driver, unsigned index) = 0;
    virtual void init(video::IVideoDriver* driver, bool flag) = 0;
    virtual void setTransform(video::IVideoDriver* driver, const core::CMatrix4<float>& transform);
};

// A morph target: {target, weight}; entry 1 is the front weight and entry 2
// the back weight.
struct MorphTarget {
    void* target; // +0x00
    float weight; // +0x04
};

class CMorphingMesh : public IMesh {
public:
    CMorphingMesh(const CColladaDatabase& database, video::IVideoDriver* driver,
                  SController& controller, CRootSceneNode* root);
    virtual ~CMorphingMesh();
    virtual scene::IMesh* clone() const;
    virtual unsigned getMeshBufferCount() const;
    virtual boost::intrusive_ptr<scene::IMeshBuffer> getMeshBuffer(unsigned index) const;
    virtual const boost::intrusive_ptr<video::CMaterial>& getMaterial(unsigned index) const;
    virtual const boost::intrusive_ptr<video::CMaterialVertexAttributeMap>&
        getMaterialVertexAttributeMap(unsigned index) const;
    virtual void setMaterial(unsigned index, const boost::intrusive_ptr<video::CMaterial>& material,
                             const boost::intrusive_ptr<video::CMaterialVertexAttributeMap>& map);
    virtual const core::aabbox3d<float>& getBoundingBox() const;
    virtual void setBoundingBox(const core::aabbox3d<float>& box);
    virtual int getType() const;
    virtual void onPrepareBufferForRendering(E_PREPARE_BUFFER_STEP step, video::IVideoDriver* driver,
                                             unsigned index);
    virtual void releaseProcessBuffer(video::IVideoDriver* driver, unsigned index);
    virtual void init(video::IVideoDriver* driver, bool flag);

protected:
    unsigned char unknown08[0x24 - 0x08];
    MorphTarget* targetsBegin;  // +0x24
    MorphTarget* targetsEnd;    // +0x28
    unsigned char unknown2c[0x3c - 0x2c];
    int dirtyFrame;             // +0x3c
};

class CColladaFactory {
public:
    CColladaFactory() {}
    virtual ~CColladaFactory();
    virtual void* createAnimator(const CColladaDatabase& database, SLibraryAnimationClips* clips);
    virtual void* createLight(const CColladaDatabase& database, SLight* light);
    virtual void getAdditionalEffects(const CColladaDatabase& database, SEffect* effect,
                                      SEffectList& effects);
    virtual const char* getEffectName(const CColladaDatabase& database, const char* material,
                                      const char* name);
    virtual void createMaterialRenderer(const CColladaDatabase& database, video::IVideoDriver* driver,
                                        SEffect* effect, CRootSceneNode* root);
    virtual boost::intrusive_ptr<video::CMaterialRenderer> createMaterialRenderer(
        const CColladaDatabase& database, video::IVideoDriver* driver, SEffect* effect,
        const char* technique, const char* profile, CRootSceneNode* root);
    virtual boost::intrusive_ptr<video::CMaterial> createMaterial(const CColladaDatabase& database,
                                                                  video::IVideoDriver* driver,
                                                                  SMaterial* material,
                                                                  CRootSceneNode* root);
    virtual void* createMaterialVertexAttributeMap(const CColladaDatabase& database,
                                                   SInstanceMaterial* material,
                                                   const boost::intrusive_ptr<IMesh>& mesh,
                                                   const boost::intrusive_ptr<video::CMaterial>& renderer,
                                                   unsigned int index, bool flag);
    virtual int getVertexBufferConfig(const CColladaDatabase& database, SGeometry* geometry);
    virtual int getIndexBufferConfig(const CColladaDatabase& database, SGeometry* geometry);
    virtual bool isSharingMeshBuffers(const CColladaDatabase& database, SGeometry* geometry);
    virtual boost::intrusive_ptr<IMesh> createGeometry(const CColladaDatabase& database,
                                                       video::IVideoDriver* driver,
                                                       SGeometry* geometry);
    virtual boost::intrusive_ptr<IMesh> createMorph(const CColladaDatabase& database,
                                                    video::IVideoDriver* driver,
                                                    SController* controller, CRootSceneNode* root);
    virtual scene::ISceneNode* createNode(const CColladaDatabase& database, SNode* node);
    virtual scene::ISceneNode* createBillboard(const CColladaDatabase& database, SNode* node);
    virtual scene::ISceneNode* createCameraNode(const CColladaDatabase& database, SCamera* camera);
    virtual scene::ISceneNode* createMeshNode(const CColladaDatabase& database,
                                              const boost::intrusive_ptr<IMesh>& mesh, void* data);
    virtual scene::ISceneNode* createSkinNode(const CColladaDatabase& database,
                                              const boost::intrusive_ptr<IMesh>& mesh, void* data);
    virtual scene::ISceneNode* createModularSkinNode(const CColladaDatabase& database,
                                                     const boost::intrusive_ptr<IMesh>& mesh,
                                                     void* data);
    virtual scene::ISceneNode* createScene(const CColladaDatabase& database);
    virtual void* createSkin(const CColladaDatabase& database, video::IVideoDriver* driver,
                             SController* controller, CRootSceneNode* root);
    virtual void* createModularSkin(const CColladaDatabase& database, SInstanceModularSkin* skin,
                                    CRootSceneNode* root);
    virtual void* createCoronas(const CColladaDatabase& database, video::IVideoDriver* driver,
                                SCoronas* coronas, CRootSceneNode* root);
    virtual void* createParticleSystem(const CColladaDatabase& database, video::IVideoDriver* driver,
                                       SEmitter* emitter, res::vector<res::String>* names,
                                       CRootSceneNode* root);
    virtual void* createParticleSystemGravityForce(const CColladaDatabase& database, SForce* force);
    virtual void* createParticleSystemWindForce(const CColladaDatabase& database, SForce* force);
    virtual void* createParticleSystemDeflectorForce(const CColladaDatabase& database, SForce* force);
    virtual scene::ISceneNode* getExternalLightSceneNode(
        const CColladaDatabase& database, const boost::intrusive_ptr<const video::CMaterial>& material,
        unsigned short id, unsigned int index, const char* name);
    virtual scene::ISceneNode* getExternalLightSceneNode(
        const CColladaDatabase& database,
        const boost::intrusive_ptr<const video::CMaterialRenderer>& renderer, unsigned short id,
        unsigned int index, const char* name);
};
}
}

namespace boost {
template <>
intrusive_ptr<glitch::video::CMaterialRenderer>::~intrusive_ptr();
}

// Setting a morph weight clamps it to 1.0, and only on change stores it and
// marks the mesh dirty.
class CCarMorphingMesh : public glitch::collada::CMorphingMesh {
public:
    CCarMorphingMesh(const glitch::collada::CColladaDatabase& database,
                     glitch::video::IVideoDriver* driver,
                     glitch::collada::SController& controller,
                     glitch::collada::CRootSceneNode* root);
    virtual ~CCarMorphingMesh() {}

    void setFrontWeight(float weight);
    void setBackWeight(float weight);
    float getFrontWeight();
    float getBackWeight();
    void addFrontWeight(float delta);
    void addBackWeight(float delta);

    bool dirty; // +0x40
};

static const char gameFactorySource[] __attribute__((section(".rodata._ZL17gameFactorySource"))) =
    "..\\..\\..\\project_vs2008/..\\sources\\Utils\\CGameFactory.cpp";

struct SPhonePerf {
    bool unknown0;
    bool lowPerformance; // +1
};

extern bool gUseDynamicLights;
extern SPhonePerf gPhonePerf;
extern bool g_isLoadingBatch;

// createMaterialRenderer is the key function of both factories, so this file emits their vtables.
class CGameFactory : public glitch::collada::CColladaFactory {
public:
    virtual __attribute__((used)) ~CGameFactory() {}
    virtual boost::intrusive_ptr<glitch::video::CMaterialRenderer> createMaterialRenderer(
        const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
        glitch::collada::SEffect* effect, const char* technique, const char* profile,
        glitch::collada::CRootSceneNode* root);
    virtual boost::intrusive_ptr<glitch::video::CMaterial> createMaterial(
        const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
        glitch::collada::SMaterial* material, glitch::collada::CRootSceneNode* root);
};

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    CLightFactory(bool morph);
    virtual __attribute__((used)) ~CLightFactory() {}
    static CLightFactory* getInstance(); // emitted by Application.cpp
    virtual boost::intrusive_ptr<glitch::video::CMaterialRenderer> createMaterialRenderer(
        const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
        glitch::collada::SEffect* effect, const char* technique, const char* profile,
        glitch::collada::CRootSceneNode* root);
    virtual boost::intrusive_ptr<glitch::video::CMaterial> createMaterial(
        const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
        glitch::collada::SMaterial* material, glitch::collada::CRootSceneNode* root);
    virtual boost::intrusive_ptr<glitch::collada::IMesh> createGeometry(
        const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
        glitch::collada::SGeometry* geometry);
    virtual boost::intrusive_ptr<glitch::collada::IMesh> createMorph(
        const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
        glitch::collada::SController* controller, glitch::collada::CRootSceneNode* root);
    virtual glitch::scene::ISceneNode* createScene(const glitch::collada::CColladaDatabase& database);

private:
    bool morph;          // +4
    bool useLightColors; // +5
};

CLightFactory::CLightFactory(bool value)
    : morph(value)
{
}

void CCarMorphingMesh::setFrontWeight(float weight)
{
    weight = weight > 1.0f ? 1.0f : weight;
    glitch::collada::MorphTarget* target = &targetsBegin[1];
    if (weight != target->weight) {
        target->weight = weight;
        dirtyFrame = -1;
        dirty = true;
    }
}

void CCarMorphingMesh::setBackWeight(float weight)
{
    if (static_cast<unsigned int>(targetsEnd - targetsBegin) > 2) {
        weight = weight > 1.0f ? 1.0f : weight;
        glitch::collada::MorphTarget* target = &targetsBegin[2];
        if (weight != target->weight) {
            target->weight = weight;
            dirtyFrame = -1;
            dirty = true;
        }
    }
}

float CCarMorphingMesh::getFrontWeight()
{
    return targetsBegin[1].weight;
}

float CCarMorphingMesh::getBackWeight()
{
    if (static_cast<unsigned int>(targetsEnd - targetsBegin) > 2)
        return targetsBegin[2].weight;
    return 0.0f;
}

void CCarMorphingMesh::addFrontWeight(float delta)
{
    setFrontWeight(getFrontWeight() + delta);
}

void CCarMorphingMesh::addBackWeight(float delta)
{
    if (static_cast<unsigned int>(targetsEnd - targetsBegin) > 2)
        setBackWeight(getBackWeight() + delta);
}

glitch::scene::ISceneNode* CLightFactory::createScene(const glitch::collada::CColladaDatabase& database)
{
    return glitch::collada::CColladaFactory::createScene(database);
}

// The parts of STLport's map that the global material map uses.
namespace stlp_priv {

struct _Rb_tree_node_base {
    char color;
    _Rb_tree_node_base* parent;
    _Rb_tree_node_base* left;
    _Rb_tree_node_base* right;
};

template <class P> struct _Select1st {};
template <class P> struct _MapTraitsT {};

template <class Value>
struct _Rb_tree_node : public _Rb_tree_node_base {
    Value value; // +16
};

template <class Value> struct _ConstMapTraitsT;

struct _Rb_tree_base_iterator {
    explicit _Rb_tree_base_iterator(_Rb_tree_node_base* node) : node(node) {}

    _Rb_tree_node_base* node;
};

template <class Value, class Traits>
struct _Rb_tree_iterator : public _Rb_tree_base_iterator {
    typedef _Rb_tree_iterator<Value, _MapTraitsT<Value> > iterator;
    typedef _Rb_tree_iterator<Value, _ConstMapTraitsT<Value> > const_iterator;

    explicit _Rb_tree_iterator(_Rb_tree_node_base* node) : _Rb_tree_base_iterator(node) {}
    _Rb_tree_iterator(const iterator& other) : _Rb_tree_base_iterator(other.node) {}

    Value& operator*() const { return static_cast<_Rb_tree_node<Value>*>(node)->value; }
    bool operator==(const_iterator other) const { return node == other.node; }
    bool operator!=(const_iterator other) const { return node != other.node; }
};

template <class Key, class Compare, class Value, class KeyOfValue, class Traits, class Alloc>
class _Rb_tree {
public:
    typedef _Rb_tree_iterator<Value, Traits> iterator;

    _Rb_tree()
    {
        _M_header.parent = 0;
        _M_header.left = &_M_header;
        _M_header.right = &_M_header;
        _M_header.color = 0;
        _M_node_count = 0;
    }

    void _M_erase(_Rb_tree_node_base* node);
    iterator insert_unique(iterator position, const Value& value);

    static const Key& key(_Rb_tree_node_base* node)
    {
        return static_cast<_Rb_tree_node<Value>*>(node)->value.first;
    }

    iterator end() { return iterator(&_M_header); }

    _Rb_tree_node_base* lowerBound(const Key& wanted)
    {
        _Rb_tree_node_base* bound = &_M_header;
        _Rb_tree_node_base* node = _M_header.parent;
        while (node != 0) {
            if (!(key(node) < wanted)) {
                bound = node;
                node = node->left;
            } else {
                node = node->right;
            }
        }
        return bound;
    }

    _Rb_tree_node_base* findNode(const Key& wanted)
    {
        _Rb_tree_node_base* bound = &_M_header;
        _Rb_tree_node_base* node = _M_header.parent;
        while (node != 0) {
            if (!(key(node) < wanted)) {
                bound = node;
                node = node->left;
            } else {
                node = node->right;
            }
        }
        if (bound != &_M_header) {
            if (wanted < key(bound))
                bound = &_M_header;
        }
        return bound;
    }

    iterator find(const Key& wanted) { return iterator(findNode(wanted)); }

    void clear()
    {
        if (_M_node_count != 0) {
            _M_erase(_M_header.parent);
            _M_header.left = &_M_header;
            _M_header.parent = 0;
            _M_header.right = &_M_header;
            _M_node_count = 0;
        }
    }

private:
    _Rb_tree_node_base _M_header;   // +0
    unsigned int _M_node_count;     // +16
    Compare _M_key_compare;         // +20
};

}

namespace std {
template <class Key, class T, class Compare, class Alloc> class map {
public:
    typedef pair<const Key, T> value_type;

private:
    typedef stlp_priv::_Rb_tree<Key, Compare, value_type, stlp_priv::_Select1st<value_type>,
                                stlp_priv::_MapTraitsT<value_type>, Alloc> _Rep_type;

public:
    typedef typename _Rep_type::iterator iterator;

    map() {}
    // Library code; the static initializer takes its address.
    ~map();
    void clear() { _M_t.clear(); }
    iterator end() { return _M_t.end(); }
    iterator find(const Key& key) { return _M_t.find(key); }
    iterator insert(iterator position, const value_type& value)
    {
        return _M_t.insert_unique(position, value);
    }

    template <class K> T& operator[](const K& key)
    {
        iterator entry(_M_t.lowerBound(key));
        if (entry == end() || key < (*entry).first)
            entry = insert(entry, value_type(key, T()));
        return (*entry).second;
    }

private:
    _Rep_type _M_t;
};
}

typedef std::pair<const MaterialName, boost::intrusive_ptr<glitch::video::CMaterial> > MaterialEntry;
typedef std::map<MaterialName, boost::intrusive_ptr<glitch::video::CMaterial>, std::less<MaterialName>,
                 std::allocator<MaterialEntry> > MaterialMap;

extern MaterialMap mapTexMat;

// GCC emits the functions from here to GetFactoryFromName in the reverse order. This source order
// gives the string literals and the two name arrays the order that they have in retail.

enum { ESAMPLER_TEXTURE = 11 };

// The test never fails where it is used and leaves no instruction. It keeps the setParameter call
// out of the first block of its branch, so GCC does not predict the branch by that call. Inferred:
// only the registers of CGameFactory::createMaterial show it.
template <class T>
inline T* checkedPointer(T* pointer)
{
    if (!pointer)
        return 0;
    return pointer;
}

// Builds the material with glitch's collada factory. With dynamic lights
// enabled, switches it to the "fog+lighting" technique when the renderer has
// one and, when the factory asks for it and the phone is not in
// low-performance mode, sets four colour parameters (shader parameter types
// 6, 5, 8 and 7). Finally it takes and releases a reference to each texture
// parameter's texture (sampler type 11), which has no other effect. The loop
// bound is read through an inline accessor; that gives retail's compare
// operand order.
template <class T>
void setParamIfPresent(boost::intrusive_ptr<glitch::video::CMaterial>& material,
                       glitch::video::E_SHADER_PARAMETER_TYPE type, T value)
{
    unsigned short id = material->renderer->getParameterID(type, 0);
    if (id != 0xffff)
        checkedPointer(material.operator->())->setParameter(id, 0, value);
}

template void setParamIfPresent<glitch::video::SColor>(
    boost::intrusive_ptr<glitch::video::CMaterial>& material,
    glitch::video::E_SHADER_PARAMETER_TYPE type, glitch::video::SColor value);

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

enum { ESPT_SAMPLER = 2 };

static const char kAlphaBlend[] __attribute__((section(".rodata._ZL11kAlphaBlend"))) =
    "alphablend";
static const char kOcean[] __attribute__((section(".rodata._ZL6kOcean"))) =
    "ocean";
static const char kWater[] __attribute__((section(".rodata._ZL6kWater"))) =
    "water";
static const char kGlowEffects[] __attribute__((section(".rodata._ZL12kGlowEffects"))) =
    "gloweffects";
static const char kAlphaTestFile[] __attribute__((section(".rodata._ZL14kAlphaTestFile"))) =
    "./AlphaTest.bdae";

inline bool usesName(const glitch::collada::SEffect* effect, const char* technique, const char* name)
{
    return strstr(effect->name, name) || strstr(technique, name);
}

// The test never fails where it is used and leaves no instruction. It keeps the base factory's call
// out of the first block of its branch, so GCC does not predict the branch by that call.
inline glitch::collada::SEffect* checkedEffect(glitch::collada::SEffect* effect)
{
    if (!effect)
        return 0;
    return effect;
}

inline bool bindsSampler(const glitch::collada::SEffect* effect)
{
    for (int i = 0; i < effect->getParameterCount(); ++i) {
        if (effect->getParameter(i).type == ESPT_SAMPLER)
            return true;
    }
    return false;
}

// While a batch loads, an effect without the pass flag and without one of the special names (in
// the effect name or the technique) that binds a sampler gets the "AlphaTest" effect from
// ./AlphaTest.bdae instead. So does every skybox effect with a sampler. glitch's collada factory
// builds all other effects.
boost::intrusive_ptr<glitch::video::CMaterialRenderer> CGameFactory::createMaterialRenderer(
    const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
    glitch::collada::SEffect* effect, const char* technique, const char* profile,
    glitch::collada::CRootSceneNode* root)
{
    const char* names[] = {kAlphaBlend, kOcean, kWater, kGlowEffects};
    bool keep = false;
    glitch::collada::SRenderPass* pass = effect->technique->pass;
    if (g_isLoadingBatch)
        keep = pass->isBlended();
    for (int i = 0; i < 4; ++i) {
        if (usesName(effect, technique, names[i])) {
            keep = true;
            break;
        }
    }
    const bool replace = strstr(effect->name, "skybox") || !keep;
    if (replace) {
        if (bindsSampler(effect)) {
            glitch::collada::CColladaDatabase alphaTest(
                kAlphaTestFile, &glitch::collada::CColladaDatabase::DefaultFactory);
            boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer =
                alphaTest.constructEffect(driver, "AlphaTest", 0);
            return renderer;
        }
    }
    {
        glitch::collada::SEffect* checked = checkedEffect(effect);
        boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer =
            glitch::collada::CColladaFactory::createMaterialRenderer(database, driver, checked,
                                                                     technique, profile, root);
        return renderer;
    }
}

static const char kNoTexture[] __attribute__((section(".rodata._ZL10kNoTexture"))) =
    "*NOTEX*";

// Materials are shared by texture name. A new material is built by glitch's collada factory;
// unless one of its textures is a transparent one, its texture, two colours and a float
// parameter are set, and with dynamic lights it switches to the "fog+lighting" technique.
boost::intrusive_ptr<glitch::video::CMaterial> CGameFactory::createMaterial(
    const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
    glitch::collada::SMaterial* material, glitch::collada::CRootSceneNode* root)
{
    MaterialName name(kNoTexture);
    const char* transparentNames[] = {kAlphaBlend, kGlowEffects, kWater};

    for (int i = 0; i < material->getParameterCount(); ++i) {
        glitch::collada::SEffectParameter& parameter = material->parameters[i];
        if (parameter.type == ESAMPLER_TEXTURE && *parameter.image) {
            boost::intrusive_ptr<glitch::video::ITexture> texture((*parameter.image)->source->texture);
            if (texture) {
                name = texture->getName();
                if (name.size() == 0)
                    name = kNoTexture;
            }
        }
    }

    if (mapTexMat.find(name) != mapTexMat.end())
        return mapTexMat[name];

    boost::intrusive_ptr<glitch::video::CMaterial> result =
        glitch::collada::CColladaFactory::createMaterial(database, driver, material, root);
    bool transparent = false;
    for (int i = 0; i < material->getParameterCount(); ++i) {
        glitch::collada::SEffectParameter& parameter = material->parameters[i];
        if (parameter.type == ESAMPLER_TEXTURE && *parameter.image) {
            glitch::video::ITexture* image = (*parameter.image)->source->texture;
            boost::intrusive_ptr<glitch::video::ITexture> texture(image);
            if (texture.get()) {
                const MaterialName& textureName = texture->getName();
                for (int j = 0; j < 3; ++j) {
                    if (textureName.find(transparentNames[j]) != MaterialName::npos) {
                        transparent = true;
                        break;
                    }
                }
            }
            if (!transparent) {
                setParamIfPresent(result, glitch::video::ESPT_TEXTURE, texture);
                setParamIfPresent(result, glitch::video::ESPT_COLOR_6,
                                  glitch::video::SColor(255, 255, 255, 255));
                setParamIfPresent(result, glitch::video::ESPT_COLOR_5,
                                  glitch::video::SColor(255, 255, 255, 255));
                setParamIfPresent(result, glitch::video::ESPT_FLOAT_10, 0.5f);
            }
        }
    }

    if (gUseDynamicLights && !transparent) {
        const unsigned char technique = result->renderer->getTechniqueID("fog+lighting");
        if (technique != 0xff)
            result->technique = technique;
    }
    boost::intrusive_ptr<glitch::video::CMaterial>& entry = mapTexMat[name];
    boost::intrusive_ptr<glitch::video::CMaterial>(result).swap(entry);
    return result;
}

// On phones that are not in low-performance mode, effects for car textures and Johnny's character
// that bind two or three samplers get the "CarEnvMap" effect from ./car_env_mat_iphone3g.bdae
// instead. glitch's collada factory builds every other effect.
boost::intrusive_ptr<glitch::video::CMaterialRenderer> CLightFactory::createMaterialRenderer(
    const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
    glitch::collada::SEffect* effect, const char* technique, const char* profile,
    glitch::collada::CRootSceneNode* root)
{
    if (!gPhonePerf.lowPerformance) {
        const bool isCar = strstr(effect->name, "car_texture") || strstr(technique, "car_texture") ||
                           strstr(effect->name, "char_johnny") || strstr(technique, "char_johnny");
        int samplers = 0;
        for (int i = 0; i < effect->getParameterCount(); ++i) {
            if (effect->getParameter(i).type == ESPT_SAMPLER)
                ++samplers;
        }
        if ((samplers == 2 || samplers == 3) && isCar) {
            glitch::collada::CColladaDatabase environment(
                "./car_env_mat_iphone3g.bdae", &glitch::collada::CColladaDatabase::DefaultFactory);
            boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer =
                environment.constructEffect(driver, "CarEnvMap", 0);
            return renderer;
        } else {
            // Written out twice, as in retail; the compiler merges the two calls after placing
            // the isCar test.
            return glitch::collada::CColladaFactory::createMaterialRenderer(database, driver, effect,
                                                                            technique, profile, root);
        }
    }
    return glitch::collada::CColladaFactory::createMaterialRenderer(database, driver, effect,
                                                                    technique, profile, root);
}

// The object-type prefixes sit in two retail string blocks, so each is a named array.
static const char kCar[] __attribute__((section(".rodata._ZL4kCar"))) =
    "car_";
static const char kChar[] __attribute__((section(".rodata._ZL5kChar"))) =
    "char_";
static const char kBoat[] __attribute__((section(".rodata._ZL5kBoat"))) =
    "boat_";
static const char kBike[] __attribute__((section(".rodata._ZL5kBike"))) =
    "bike_";
static const char kHeli[] __attribute__((section(".rodata._ZL5kHeli"))) =
    "heli_";
static const char kGun[] __attribute__((section(".rodata._ZL4kGun"))) =
    "gun_";
static const char kMetro[] __attribute__((section(".rodata._ZL6kMetro"))) =
    "metro_";

// The light factory when the scene name has one of the prefixes at its start or
// after a '/', otherwise null.
glitch::collada::CColladaFactory* GetFactoryFromName(const char* name)
{
    const char* prefixes[] = {kCar, kChar, kBoat, kBike, kHeli, kGun, kMetro};
    for (int i = 0; i < 7; ++i) {
        const char* match = strstr(name, prefixes[i]);
        if (match && (match == name || match[-1] == '/'))
            return CLightFactory::getInstance();
    }
    return 0;
}

CCarMorphingMesh::CCarMorphingMesh(const glitch::collada::CColladaDatabase& database,
                                   glitch::video::IVideoDriver* driver,
                                   glitch::collada::SController& controller,
                                   glitch::collada::CRootSceneNode* root)
    : glitch::collada::CMorphingMesh(database, driver, controller, root)
{
    dirty = true;
}

// Builds a 68-byte CCarMorphingMesh through the tagged allocator.
boost::intrusive_ptr<glitch::collada::IMesh> CLightFactory::createMorph(
    const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
    glitch::collada::SController* controller, glitch::collada::CRootSceneNode* root)
{
    return new (gameFactorySource, 256, 1) CCarMorphingMesh(database, driver, *controller, root);
}

// The global material map.
MaterialMap mapTexMat;

void ClearMapTexMat()
{
    mapTexMat.clear();
}

// The vertex stream and buffer views below are partial. Slot numbers and field names are inferred
// from use; setStream and unmap are inline here.
namespace glitch {
namespace core {
template<class T> class vector2d {
public:
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d& other) : X(other.X), Y(other.Y) {}
    vector2d& operator=(const vector2d& other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }
    T X, Y;
};
typedef vector2d<float> vector2df;
}
namespace video {
enum E_BUFFER_MAP_ACCESS { EBMA_READ = 3, EBMA_WRITE = 4 };
class IBuffer : public IReferenceCounted {
public:
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void commitMapped();   // +36
    void* map(E_BUFFER_MAP_ACCESS access);
    void reset(unsigned int size, void* data, bool own);
    void unmap()
    {
        unsigned int count = mapState & 0x1f;
        if (count > 1) {
            mapState = (mapState & ~0x1f) | (count - 1);
            return;
        }
        if (flags22 & 0x20)
            commitMapped();
        mapState = 0;
    }
    unsigned char unknown8[0x16 - 8];
    unsigned char flags22;    // +0x16
    unsigned char mapState;   // +0x17: low 5 bits = map count
};

template<E_BUFFER_MAP_ACCESS Access>
class SMapBuffer {
public:
    explicit SMapBuffer(const boost::intrusive_ptr<IBuffer>& buffer)
        : Buffer(buffer), Data(buffer->map(Access))
    {
    }
    ~SMapBuffer()
    {
        if (Data)
            Buffer->unmap();
    }
    void* get() const { return Data; }

private:
    boost::intrusive_ptr<IBuffer> Buffer;
    void* Data;
};

namespace detail {
struct SVertexAttributeTypeInspection {
    static const unsigned char ValueTypeSize[];
};
}

struct SVertexStream {
    template<class T> const T& getElement(const void* data, unsigned int index) const
    {
        return *reinterpret_cast<const T*>(static_cast<const char*>(data) + index * stride);
    }

    boost::intrusive_ptr<IBuffer> buffer;   // +0
    unsigned int offset;                    // +4
    unsigned short unknown8;
    unsigned short valueType;               // +0xa
    unsigned short componentCount;          // +0xc
    unsigned short stride;                  // +0xe
};

// Maps the data of one vertex stream. unmap() can end the mapping before the end of the scope.
template<E_BUFFER_MAP_ACCESS Access>
class SMapVertexStream {
public:
    explicit SMapVertexStream(const SVertexStream* stream)
        : Stream(stream), Data(static_cast<unsigned char*>(stream->buffer->map(Access)) + stream->offset)
    {
    }
    ~SMapVertexStream() { unmap(); }
    void unmap()
    {
        if (Data) {
            Stream->buffer->unmap();
            Data = 0;
        }
    }
    const void* get() const { return Data; }

private:
    const SVertexStream* Stream;
    unsigned char* Data;
};

struct SVertexStreamData {
    SVertexStreamData(const boost::intrusive_ptr<IBuffer>& buffer, unsigned int offset,
                      unsigned int valueType, unsigned short componentCount,
                      unsigned short stride)
        : buffer(buffer), offset(offset), valueType(valueType),
          componentCount(componentCount), stride(stride)
    {
    }
    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned int valueType;
    unsigned short componentCount;
    unsigned short stride;
};

class CVertexStreams {
public:
    void updateHomogeneityInternal(bool force);
    void setStream(unsigned int index, const SVertexStreamData& data)
    {
        SVertexStream& stream = getStreams()[index];
        stream.buffer = data.buffer;
        stream.offset = data.offset;
        stream.valueType = data.valueType;
        stream.componentCount = data.componentCount;
        stream.stride = data.stride;
        updateHomogeneityInternal(false);
    }
    int referenceCount;           // +0
    unsigned int unknown4;
    unsigned int vertexCount;     // +8
    unsigned char streamCount;    // +0xc
    unsigned char unknownD[0x14 - 0xd];

    // The streams are stored behind the object.
    SVertexStream* getStreams() { return reinterpret_cast<SVertexStream*>(this + 1); }
};

class IVideoDriver {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21();
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int type, int usage, unsigned int size,
                                                       void* data, bool own);   // +88
};
}

namespace scene {
class IMeshBuffer : public IReferenceCounted {
public:
    video::CVertexStreams* getVertexStreams() const { return vertexStreams; }
private:
    video::CVertexStreams* vertexStreams;   // +8
};
}
}

glitch::video::IVideoDriver* GetVideoDriver();

static const char kCarBody[] __attribute__((section(".rodata._ZL8kCarBody"))) =
    "car_body";

// Geometry whose name contains "car_body" gets its own copy of vertex stream 1 of mesh buffer 0:
// the first two floats of each vertex, packed in a new driver buffer.
boost::intrusive_ptr<glitch::collada::IMesh> CLightFactory::createGeometry(
    const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
    glitch::collada::SGeometry* geometry)
{
    using namespace glitch::video;
    boost::intrusive_ptr<glitch::collada::IMesh> mesh =
        glitch::collada::CColladaFactory::createGeometry(database, driver, geometry);
    if (strstr(geometry->name, kCarBody)) {
        boost::intrusive_ptr<glitch::scene::IMeshBuffer> meshBuffer = mesh->getMeshBuffer(0);
        glitch::scene::IMeshBuffer* const buffer = meshBuffer.get();
        CVertexStreams* streams = buffer->getVertexStreams();
        if (streams->streamCount > 1) {
            SVertexStream* stream = &streams->getStreams()[1];
            const int vertexCount = streams->vertexCount;
            const unsigned short valueType = stream->valueType;
            const unsigned int typeSize =
                detail::SVertexAttributeTypeInspection::ValueTypeSize[valueType];
            const unsigned short componentCount = stream->componentCount;
            const unsigned int size = vertexCount * componentCount * typeSize;
            const unsigned int stride = componentCount * typeSize;
            SMapVertexStream<EBMA_READ> source(stream);
            boost::intrusive_ptr<IBuffer> copy = GetVideoDriver()->createBuffer(0, 0, 0, 0, true);
            copy->reset(size, CustomAlloc(size, gameFactorySource, 304, 2), true);
            SMapBuffer<EBMA_WRITE> mapping(copy);
            glitch::core::vector2df* destination = static_cast<glitch::core::vector2df*>(mapping.get());
            for (int vertex = 0; vertex < vertexCount; ++vertex)
                destination[vertex] =
                    glitch::core::vector2df(stream->getElement<glitch::core::vector2df>(source.get(), vertex));
            source.unmap();
            const SVertexStreamData data(copy, 0, valueType, componentCount, stride);
            buffer->getVertexStreams()->setStream(1, data);
        }
    }
    return mesh;
}
