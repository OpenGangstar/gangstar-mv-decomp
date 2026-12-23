// Reconstructed from Miami retail assembly.
// Translation unit Game/GLitchExtensions/CustomSkyBoxSceneNode.cpp
// (CustomSkyBoxSceneNode.cpp#5680), in retail address order.
//
// glitch::scene::ISceneNode derives virtually from
// IAttributeExchangingObject, which derives virtually from
// IReferenceCounted, so the destructors are VTT-driven. Only consumed
// members are declared; names of virtual slots and members are inferred
// from use. The undefined s0 override is the class's key function here,
// so this file does not emit _ZTV21CustomSkyBoxSceneNode (retail emits it
// in this file). The retail-WEAK getType, which only the vtable
// references, is kept_weak (emitted with the used attribute). render calls
// MyBillboard's inline setPositionHack out of line in retail, hence its
// noinline attribute.
// MyBillboard's destructors are not defined here.

namespace std { class __node_alloc { public: static void _M_deallocate(void* p, unsigned int n); }; }
void operator delete(void* pointer);
extern "C" float atan2f(float y, float x);
extern "C" double sin(double value);
extern "C" double cos(double value);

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

template <typename T>
struct CellVector {
    ~CellVector()
    {
        if (start)
            StlAllocator<T>::deallocate(start, endOfStorage - start);
    }
    T* start;
    T* finish;
    T* endOfStorage;
};

struct ShortString {
    ~ShortString()
    {
        if (endOfStorage != staticBuffer + 16 && start)
            StlAllocator<char>::deallocate(start, endOfStorage - start);
    }
    union {
        char* start;
        char staticBuffer[16];
    };
    char* finish;
    char* endOfStorage;
};

namespace glitch {
// onDelete is inline in the engine headers; retail keeps its WEAK copy
// (and the IReferenceCounted vtable and destructors) in another TU. It is
// declared out of line here so this file does not emit them.
class IReferenceCounted {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
    void drop() const;
    mutable int referenceCount;
};

namespace io {
class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes();
    virtual void deserializeAttributes();
    virtual ~IAttributeExchangingObject() {}
};
}

namespace core {
template <typename T>
struct vector2d {
    T X;
    T Y;
};

template <typename T>
struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d<T>& normalize();
    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion(float x, float y, float z) { set(x, y, z); }
    // Sets the rotation from Euler angles in radians.
    void set(float x, float y, float z)
    {
        double angle = x * 0.5;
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

    float X, Y, Z, W;
};

template <typename T>
struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}

namespace video {
struct SColor {
    unsigned char c0;
    unsigned char c1;
    unsigned char c2;
    unsigned char alpha;
};

class CMaterial {
public:
    int referenceCount;
};

enum E_VERTEX_ATTRIBUTE { EVA_POSITION = 1 };
enum E_BUFFER_MAP_ACCESS { EBMA_WRITE_DISCARD = 5 };

class IBuffer {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void commitMapped();   // slot 9

    void* map(E_BUFFER_MAP_ACCESS access);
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

    unsigned char unknown4[0x16 - 4];
    unsigned char flags22;            // +0x16
    unsigned char mapState;           // +0x17: low 5 bits = map count
};

struct SVertexStream {
    IBuffer* buffer;                  // +0
    unsigned int offset;              // +4
    unsigned char unknown8[6];
    unsigned short stride;            // +0xe
};

class CVertexStreams {
public:
    ~CVertexStreams();
    unsigned int getVertexCount() const { return vertexCount; }
    SVertexStream* getStream(E_VERTEX_ATTRIBUTE attribute, SVertexStream* begin,
                             SVertexStream* end);

    int referenceCount;               // +0
    unsigned int unknown4;
    unsigned int vertexCount;         // +8
    unsigned int unknownC;
    SVertexStream* streamsEnd;        // +0x10
    SVertexStream streams[1];         // +0x14
};

inline void intrusive_ptr_add_ref(CVertexStreams* streams)
{
    ++streams->referenceCount;
}

inline void intrusive_ptr_release(CVertexStreams* streams)
{
    if (--streams->referenceCount == 0)
        delete streams;
}

class IVideoDriver {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void setOption(unsigned int option, bool enabled);   // slot 32
    virtual void slot33(); virtual void slot34(); virtual void slot35(); virtual void slot36();
    virtual void slot37(); virtual void slot38(); virtual void slot39(); virtual void slot40();
    virtual void slot41(); virtual void slot42(); virtual void slot43(); virtual void slot44();
    virtual void slot45(); virtual void slot46(); virtual void slot47(); virtual void slot48();
    virtual void slot49(); virtual void slot50(); virtual void slot51(); virtual void slot52();
    virtual void slot53(); virtual void slot54(); virtual void slot55(); virtual void slot56();
    virtual void slot57(); virtual void slot58(); virtual void slot59(); virtual void slot60();
    virtual void slot61(); virtual void slot62();
    virtual void setDepthRange(float nearValue, float farValue);   // slot 63

    bool getOption(unsigned int option) const { return (options & option) != 0; }

    unsigned char unknown4[0x88 - 4];
    unsigned int options;             // +0x88
};
}

namespace scene {
class CSceneManager;
class IMeshBuffer;
class IMesh;
}

inline void intrusive_ptr_add_ref(const IReferenceCounted* object)
{
    ++object->referenceCount;
}

inline void intrusive_ptr_release(const IReferenceCounted* object)
{
    object->drop();
}
}

namespace boost {
inline void intrusive_ptr_add_ref(glitch::video::CMaterial* material)
{
    ++material->referenceCount;
}

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template <class U>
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
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* temp = px;
        px = other.px;
        other.px = temp;
    }
    T* operator->() const { return px; }
    T* get() const { return px; }
private:
    T* px;
};

// The material handle's destructor is the out-of-line retail copy.
template <>
intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
}

namespace std {
template <class T>
class allocator {};
template <class T, class A = allocator<T> >
class vector {
public:
    ~vector();
    const T& operator[](unsigned int index) const { return start[index]; }
private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

namespace glitch {
namespace scene {
class ISceneNode;

enum E_SCENE_NODE_RENDER_PASS { ESNRP_SKY_BOX = 3 };

class ISceneManager {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();
    virtual unsigned int registerNodeForRendering(ISceneNode* node,
                                                  const boost::intrusive_ptr<video::CMaterial>& material,
                                                  unsigned int technique, E_SCENE_NODE_RENDER_PASS pass,
                                                  unsigned int userData, int maxDistance);   // +0x24
};

class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual ~ISceneNode();
    virtual void s0();
    virtual void s1();
    virtual void s2();
    virtual void render(void* userData);                  // +0x1c
    virtual void s4();
    virtual void s5();
    virtual void s6();
    virtual void s7();
    virtual void s8();
    virtual void s9();
    virtual void s10();
    virtual void s11();
    virtual void s12();
    virtual void s13();
    virtual void setVisible(bool visible);                // +0x48
    virtual void s15();
    virtual void s16();
    virtual void s17();
    virtual void s18();
    virtual void s19();
    virtual void s20();
    virtual void s21();
    virtual void s22();
    virtual void s23();
    virtual void s24();
    virtual void s25();
    virtual void s26();
    virtual void s27();
    virtual void s28();
    virtual void s29();
    virtual void s30();
    virtual void s31();
    virtual void s32();
    virtual void setScale(const core::vector3d<float>& scale);         // +0x94
    virtual void s34();
    virtual void setRotation(const core::quaternion& rotation);        // +0x9c
    virtual void s36();
    virtual void setPosition(const core::vector3d<float>& position);   // +0xa4
    virtual void s38();
    virtual void s39();
    virtual void s40();
    virtual void s41();
    virtual void updateAbsolutePosition(bool recursive);   // +0xb8
    virtual void s43();
    virtual void s44();
    virtual void s45();
    virtual void s46();
    virtual void s47();
    virtual void s48();
    virtual void s49();
    virtual void s50();
    virtual void s51();
    virtual void s52();
    virtual void s53();
    virtual void s54();
    virtual void s55();
    virtual void s56();

    void cloneMembers(ISceneNode* toCopyFrom);
    core::vector3d<float> getAbsolutePosition() const;

    unsigned char unknown4[0x110 - 4];
    ISceneManager* sceneManager;                 // +0x110
    unsigned char unknown114[0x12c - 0x114];
};

class ISceneNodeView {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25();
    virtual void remove();   // slot 26
};

// The slots used here of the active camera.
class ICameraSceneNodeView {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6();
    virtual void render(void* userData);                      // slot 7
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual const core::vector3d<float>& getPosition() const;   // slot 40
    virtual void slot41(); virtual void slot42(); virtual void slot43(); virtual void slot44();
    virtual void slot45(); virtual void slot46(); virtual void slot47(); virtual void slot48();
    virtual void slot49(); virtual void slot50(); virtual void slot51(); virtual void slot52();
    virtual void slot53(); virtual void slot54(); virtual void slot55(); virtual void slot56();
    virtual void slot57(); virtual void slot58(); virtual void slot59(); virtual void slot60();
    virtual void slot61(); virtual void slot62(); virtual void slot63(); virtual void slot64();
    virtual void slot65();
    virtual const core::vector3d<float>& getTarget() const;     // slot 66
    virtual void slot67(); virtual void slot68(); virtual void slot69(); virtual void slot70();
    virtual void slot71(); virtual void slot72();
    virtual float getAspectRatio() const;                      // slot 73
    virtual void slot74(); virtual void slot75(); virtual void slot76();
    virtual void setFarValue(float value);                     // slot 77
};

class SkyBillboardPrimary {
public:
    virtual void primarySlot0(); virtual void primarySlot1(); virtual void primarySlot2();
    virtual void primarySlot3(); virtual void primarySlot4(); virtual void primarySlot5();
    virtual void primarySlot6(); virtual void primarySlot7();
    virtual void render(void* userData);   // slot 8
};

class SkyBillboardNode : public SkyBillboardPrimary, public ISceneNodeView,
                         public virtual io::IAttributeExchangingObject {
};

class IMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<video::CVertexStreams> getVertexStreams() const { return vertexStreams; }
private:
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;   // +8
};

class IMesh : public IReferenceCounted {
public:
    virtual void slot3(); virtual void slot4();
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(unsigned int index) const;   // slot 5
};

class IMeshSceneNodeView {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void render(void* userData);
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40(); virtual void slot41(); virtual void slot42(); virtual void slot43();
    virtual void slot44(); virtual void slot45(); virtual void slot46(); virtual void slot47();
    virtual void slot48(); virtual void slot49(); virtual void slot50(); virtual void slot51();
    virtual void slot52(); virtual void slot53(); virtual void slot54(); virtual void slot55();
    virtual void slot56(); virtual void slot57(); virtual void slot58(); virtual void slot59();
    virtual void slot60(); virtual void slot61();
    virtual boost::intrusive_ptr<IMesh> getMesh();   // slot 62
};
}
}

// MyBillboard::setPositionHack: refresh the followed node's absolute
// transform, place the billboard at that absolute position plus the stored
// offset, then refresh the billboard itself. Both virtual calls go through
// the scene-node subobject at +4: slot 41 (+0xa4) takes the new position,
// slot 46 (+0xb8) a bool (passed true); slot names are inferred from use.
// Retail WEAK.
class MyBillboardNodeView {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void setVisible(bool visible); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40();
    virtual void setPosition(const glitch::core::vector3d<float>& position);   // slot 41
    virtual void slot42(); virtual void slot43(); virtual void slot44(); virtual void slot45();
    virtual void updateAbsolutePosition(bool recursive);                      // slot 46
};

struct BillboardFollowTarget {
    unsigned char unknown0[0xe4];
    glitch::scene::ISceneNode* node;   // +0xe4
};

class MyBillboard : public glitch::scene::SkyBillboardPrimary, public MyBillboardNodeView {
public:
    __attribute__((noinline)) void setPositionHack()
    {
        target->node->updateAbsolutePosition(true);
        const glitch::core::vector3d<float> absolute = target->node->getAbsolutePosition();
        const glitch::core::vector3d<float> position = absolute + offset;
        setPosition(position);
        updateAbsolutePosition(true);
    }

    unsigned char unknown8[0x114 - 8];
    BillboardFollowTarget* target;               // +0x114
    unsigned char unknown118[0x120 - 0x118];
    unsigned int flags;                          // +0x120: bit 0 = visible
    unsigned char unknown124[0x1f0 - 0x124];
    glitch::core::vector3d<float> offset;        // +0x1f0
};

glitch::video::IVideoDriver* GetVideoDriver();

struct DeviceView {
    unsigned char unknown0[16];
    glitch::video::IVideoDriver* videoDriver;   // +16
};

class Application {
public:
    static Application* GetInstance();
    glitch::video::IVideoDriver* getVideoDriver() const { return device->videoDriver; }

private:
    unsigned char unknown0[0x179bc];
    DeviceView* device;                         // +0x179bc
};

class CameraManager {
public:
    static CameraManager* getInstance();
    glitch::scene::ICameraSceneNodeView* getActiveCamera() const { return camera; }

private:
    glitch::scene::ICameraSceneNodeView* camera;
};

struct PhonePerformance {
    unsigned char unknown0[12];
    int farPlane;                               // +12
};

extern PhonePerformance gPhonePerf;
extern bool gDrawSkybox;
extern float g_midZVal;

class CustomSkyBoxSceneNode : public glitch::scene::ISceneNode {
public:
    virtual void s0();   // key function placeholder, not defined here
    ~CustomSkyBoxSceneNode();
    // ISceneNode overrides. Their slots are among the s0..s56 placeholders,
    // at positions not established yet, so they are declared non-virtual.
    // Retail WEAK; only the vtable references it, so it is kept_weak.
    __attribute__((used)) int getType() const
    {
        return 's' | ('k' << 8) | ('y' << 16) | ('_' << 24);
    }
    const glitch::core::aabbox3d<float>& getBoundingBox() const;
    boost::intrusive_ptr<glitch::video::CMaterial>& getMaterial(unsigned int index);
    unsigned int getMaterialCount() const;
    void setSunColor(glitch::video::SColor color);
    glitch::scene::ISceneNode* clone(glitch::scene::ISceneNode* newParent,
                                             glitch::scene::CSceneManager* newManager);
    bool onRegisterSceneNode();
    virtual void render(void* userData);
    virtual void setSkyColor(glitch::video::SColor, glitch::video::SColor,
                             glitch::video::SColor, glitch::video::SColor);
    virtual void setNightState(bool night);

    MyBillboard* getSun() const { return reinterpret_cast<MyBillboard*>(sunNode); }
    MyBillboard* getMoon() const { return reinterpret_cast<MyBillboard*>(moonNode); }

    glitch::scene::SkyBillboardNode* sunNode;    // +0x12c
    glitch::scene::SkyBillboardNode* moonNode;   // +0x130
    CellVector<void*>* cells[256];               // +0x134
    std::vector<glitch::core::vector2d<float> > cityVertexHeights;   // +0x534
    glitch::core::aabbox3d<float> box;                              // +0x540
    boost::intrusive_ptr<glitch::video::CMaterial> nightMaterial;   // +0x558
    boost::intrusive_ptr<glitch::video::CMaterial> material;        // +0x55c
    glitch::scene::ISceneNode* skyNode;                             // +0x560
    glitch::scene::IMeshSceneNodeView* cityNode;                    // +0x564
    unsigned char unknown568[0x570 - 0x568];
    bool nightState;                                                // +0x570
    ShortString textureName;                                        // +0x574
};

const glitch::core::aabbox3d<float>& CustomSkyBoxSceneNode::getBoundingBox() const
{
    return box;
}

// Index 0 selects the main material (+0x55c); any other index selects
// the night material (+0x558).
boost::intrusive_ptr<glitch::video::CMaterial>& CustomSkyBoxSceneNode::getMaterial(unsigned int index)
{
    if (index == 0)
        return material;
    return nightMaterial;
}

unsigned int CustomSkyBoxSceneNode::getMaterialCount() const
{
    return 2;
}

void CustomSkyBoxSceneNode::setSunColor(glitch::video::SColor)
{
}

// Retail never allocates the clone: the new node pointer is a constant
// null, so cloneMembers, both material copies and the final drop() all
// address null-based storage, and the function returns null. That shape
// is reproduced literally here.
glitch::scene::ISceneNode* CustomSkyBoxSceneNode::clone(glitch::scene::ISceneNode*,
                                                        glitch::scene::CSceneManager*)
{
    CustomSkyBoxSceneNode* node = 0;
    node->cloneMembers(this);
    node->material = material;
    node->nightMaterial = nightMaterial;
    node->drop();
    return node;
}

// Registers the node for the sky-box pass, without a material.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/CustomSkyBoxSceneNode.cpp. See src/game/world/WCH-LICENSE.txt.
bool CustomSkyBoxSceneNode::onRegisterSceneNode()
{
    sceneManager->registerNodeForRendering(this, boost::intrusive_ptr<glitch::video::CMaterial>(), 0,
                                           glitch::scene::ESNRP_SKY_BOX, 0, 0x7fffffff);
    return true;
}

// Draws the sky, the city silhouette, the sun and the moon around the camera with a far
// plane of their own and the far half of the depth range, then restores both. Without
// gDrawSkybox only the camera and the depth range are set.
void CustomSkyBoxSceneNode::render(void*)
{
    using namespace glitch;
    video::IVideoDriver* driver = Application::GetInstance()->getVideoDriver();
    scene::ICameraSceneNodeView* camera = CameraManager::getInstance()->getActiveCamera();
    driver->setOption(256, false);
    if (!camera)
        return;

    if (!gDrawSkybox) {
        camera->setFarValue(gPhonePerf.farPlane);
        camera->render(0);
        // Always true, and the compiler removes the test. It is inferred from the block
        // order of retail, which needs a conditional in this branch.
        if (driver)
            driver->setDepthRange(0.0f, g_midZVal);
    } else {
        driver->setDepthRange(g_midZVal, 1.0f);
        setVisible(true);
        camera->setFarValue(153000.0f);
        camera->render(0);

        core::vector3d<float> position = camera->getPosition();
        position.Z = 0.0f;
        core::vector3d<float> target = camera->getTarget();
        target.Z = 0.0f;
        const core::vector3d<float> direction = (target - position).normalize();
        skyNode->setRotation(core::quaternion(0.0f, 0.0f, -atan2f(direction.Y, direction.X)));
        setPosition(position);
        const float aspect = camera->getAspectRatio();
        setScale(core::vector3d<float>(60000.0f, 60000.0f, 60000.0f * aspect));

        if (sunNode) {
            getSun()->setVisible(getSun()->offset.Z > -50.0f);
            getSun()->setPositionHack();
        }
        if (moonNode) {
            getMoon()->setPositionHack();
            getMoon()->setVisible(getMoon()->offset.Z > -50.0f);
        }
        updateAbsolutePosition(true);

        void* const visiblePass = reinterpret_cast<void*>(1);
        skyNode->render(visiblePass);
        if (cityNode)
            cityNode->render(visiblePass);
        if (sunNode && (getSun()->flags & 1))
            getSun()->render(visiblePass);
        if (moonNode && (getMoon()->flags & 1))
            getMoon()->render(visiblePass);

        camera->setFarValue(gPhonePerf.farPlane);
        camera->render(0);
        driver->setDepthRange(0.0f, g_midZVal);
        setVisible(false);
        if (sunNode)
            getSun()->setVisible(false);
        if (moonNode)
            getMoon()->setVisible(false);

        // Maps the city vertices and unmaps them again without a change.
        if (cityNode) {
            boost::intrusive_ptr<const scene::IMesh> mesh = cityNode->getMesh();
            boost::intrusive_ptr<const scene::IMeshBuffer> buffer = mesh->getMeshBuffer(0);
            boost::intrusive_ptr<video::CVertexStreams> streams = buffer->getVertexStreams();
            video::SVertexStream* stream =
                streams->getStream(video::EVA_POSITION, streams->streams, streams->streamsEnd);
            unsigned char* data =
                static_cast<unsigned char*>(stream->buffer->map(video::EBMA_WRITE_DISCARD)) + stream->offset;
            if (data)
                stream->buffer->unmap();
        }
    }
}

// Frees the 256 cell vectors at +0x134, then detaches and drops the two
// sky billboard nodes (ISceneNode subobject at +4, remove() is slot 26).
// The members and the ISceneNode base are destroyed afterwards.
CustomSkyBoxSceneNode::~CustomSkyBoxSceneNode()
{
    for (int i = 0; i < 256; ++i) {
        delete cells[i];
        cells[i] = 0;
    }
    if (sunNode) {
        sunNode->remove();
        sunNode->drop();
        sunNode = 0;
    }
    if (moonNode) {
        moonNode->remove();
        moonNode->drop();
        moonNode = 0;
    }
}

// When the city mesh exists and the state changes, rewrite every vertex Y
// of the city mesh's first mesh buffer (mapped position stream) as the
// saved original Y plus -0.25 at night or 0 by day. Driver option 16 is
// cleared for the update and restored afterwards. The vertex count is
// re-read through getVertexStreams() on every iteration.
void CustomSkyBoxSceneNode::setNightState(bool night)
{
    if (!cityNode || nightState == night)
        return;

    nightState = night;
    glitch::video::IVideoDriver* driver = GetVideoDriver();
    float offset = night ? -0.25f : 0.0f;
    bool savedOption = driver->getOption(16);
    driver->setOption(16, false);

    boost::intrusive_ptr<glitch::scene::IMesh> mesh = cityNode->getMesh();
    boost::intrusive_ptr<glitch::scene::IMeshBuffer> buffer = mesh->getMeshBuffer(0);
    boost::intrusive_ptr<glitch::video::CVertexStreams> streams = buffer->getVertexStreams();
    glitch::video::SVertexStream* stream =
        streams->getStream(glitch::video::EVA_POSITION, streams->streams, streams->streamsEnd);
    unsigned char* data = static_cast<unsigned char*>(
        stream->buffer->map(glitch::video::EBMA_WRITE_DISCARD)) + stream->offset;

    for (unsigned int i = 0; i < buffer->getVertexStreams()->getVertexCount(); ++i) {
        reinterpret_cast<glitch::core::vector3d<float>*>(data + i * stream->stride)->Y =
            offset + cityVertexHeights[i].Y;
    }

    driver->setOption(16, savedOption);

    if (data)
        stream->buffer->unmap();
}
