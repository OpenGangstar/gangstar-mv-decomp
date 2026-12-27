// LevelObject.cpp: one source for the retail translation unit LevelObject.cpp
// (STT_FILE #2217), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// bodies of the former per-function units (LevelObject.cpp, LevelObjectAccessors.cpp ...
// LevelObjectWithinRange.cpp and the unintegrated misc-2 LevelObject units) on one class
// view. Functions appear in retail address order.
// Not reconstructed here yet: the static initializer. WarmUp is the empty base default.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/LevelObject.cpp and LevelObject.h, where an operation matches; the WCH MIT
// notice is retained at src/game/world/WCH-LICENSE.txt. Other bodies are reconstructed from
// the Miami retail assembly alone.
//
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 vector3d and matrix4: partial value interfaces only, in
// the Miami glitch namespace.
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
//
// Class view: one LevelObject (44 bytes) with the retail 52-slot vtable. The retail-WEAK
// base defaults are defined inline in the class, as in the original header; grabSceneNode,
// the key function, is defined here, so this file emits _ZTV11LevelObject (an uncredited
// data extra that justifies the inline selections, comdat_referrers). Offsets are those of
// the retail loads and stores; gaps are unobserved padding.

extern "C" double sqrt(double);
extern "C" float sqrtf(float);
extern "C" void* memset(void* destination, int value, unsigned int size);
extern "C" unsigned int strlen(const char* text);
extern "C" char* strcpy(char* dst, const char* src);
extern "C" char* strstr(const char* text, const char* pattern);
void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T> operator*(T scale) const { return vector3d<T>(X * scale, Y * scale, Z * scale); }
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T>& normalize();
    T getLength() const { return static_cast<T>(sqrt(static_cast<double>(X * X + Y * Y + Z * Z))); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFrom(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLength();
    }

    T X, Y, Z;
};

template<class T> struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

struct quaternion {
    explicit quaternion(const vector3d<float>& euler) { set(euler.X, euler.Y, euler.Z); }
    quaternion& set(float x, float y, float z);

    float X, Y, Z, W;
};

template<class T> class CMatrix4 {
public:
    CMatrix4()
    {
        memset(M, 0, 16 * sizeof(T));
        M[0] = M[15] = M[10] = M[5] = (T)1;
        definitelyIdentityMatrix = true;
    }
    const T& operator[](unsigned int index) const { return M[index]; }

    T M[16];
    bool definitelyIdentityMatrix;
};
typedef CMatrix4<float> matrix4;

template<class T> struct ListNode {
    ListNode* next;
    ListNode* prev;
    T element;
};

template<class T> struct list {
    ListNode<T>* first;
};
} // namespace core

namespace video { class IVideoDriver; }
namespace io { class IAttributes; struct SAttributeReadWriteOptions; }

namespace scene {
class ISceneNodeAnimatorTarget {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void setLooping(bool looping);                          // +0x40
};

class ISceneNodeAnimator {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16();
    virtual ISceneNodeAnimatorTarget* getTarget();                  // +0x44
};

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
    virtual const void* getBoundingBox() const;
    virtual const core::aabbox3d<float>& getTransformedBoundingBox() const;   // +0x34
    virtual const core::matrix4& getAbsoluteTransformation() const;          // +0x38
    virtual void setAbsoluteTransformation(core::matrix4&);
    virtual core::matrix4 getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::matrix4& matrix);     // +0x44
    virtual void setVisible(bool visible);                                   // +0x48
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char* getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(ISceneNode* child);                                // +0x5c
    virtual bool removeChild(ISceneNode* child);                             // +0x60
    virtual void removeAll();
    virtual void remove();                                                   // +0x68
    virtual void addAnimator(ISceneNodeAnimator*);
    virtual void removeAnimator(ISceneNodeAnimator*);
    virtual void removeAnimators();
    virtual void addBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimators();
    virtual void* getMaterial(unsigned int) const;
    virtual unsigned int getMaterialCount() const;
    virtual void notifyMaterialChanged();
    virtual const core::vector3d<float>& getScale() const;
    virtual void setScale(const core::vector3d<float>&);
    virtual const core::quaternion& getRotation() const;                     // +0x98
    virtual void setRotation(const core::quaternion& rotation);              // +0x9c
    virtual const core::vector3d<float>& getPosition() const;                // +0xa0
    virtual void setPosition(const core::vector3d<float>& position);         // +0xa4
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void updateAbsolutePosition(bool recursive);                     // +0xb8

    core::vector3d<float> getAbsolutePosition() const;
    const core::list<ISceneNodeAnimator*>& getAnimators() const;

    unsigned char unobserved4[0x11c - 4];
    unsigned int nodeFlags;                                                  // +0x11c, bit 0 visible
};

struct SViewFrustum {
    bool intersects(const core::aabbox3d<float>& box) const;
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void c47(); virtual void c48(); virtual void c49(); virtual void c50();
    virtual void c51(); virtual void c52(); virtual void c53(); virtual void c54();
    virtual void c55(); virtual void c56(); virtual void c57(); virtual void c58();
    virtual void c59(); virtual void c60(); virtual void c61(); virtual void c62();
    virtual void c63(); virtual void c64(); virtual void c65(); virtual void c66();
    virtual void c67(); virtual void c68(); virtual void c69(); virtual void c70();
    virtual void c71(); virtual void c72(); virtual void c73(); virtual void c74();
    virtual void c75(); virtual void c76(); virtual void c77(); virtual void c78();
    virtual void c79(); virtual void c80();
    virtual const SViewFrustum* getViewFrustum() const;                      // +0x144
};
} // namespace scene
namespace collada {
class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

class CColladaDatabase {
public:
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file,
                                             CColladaFactory* factory);
    static scene::ISceneNode* constructNode(video::IVideoDriver* driver, const char* file,
                                            const char* node, CColladaFactory* factory);
};
}
} // namespace glitch

// Shared header static; its dynamic initialisation is the TU's static initializer.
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

typedef glitch::core::vector3d<float> Vector3;

struct b2Body;
class LevelObject;

class CameraManager {
public:
    static CameraManager* getInstance();
    glitch::scene::ICameraSceneNode* getCamera() const { return camera; }

    glitch::scene::ICameraSceneNode* camera;        // +0x00
};

class b2World;
class b2Shape;
class b2PolygonShape;
struct Box2DUserInfo;

// Only the two physics-info words read by GetMatID/GetTriID.
struct PhysicsInfo {
    unsigned short materialID;                      // +0x00
    unsigned short triangleID;                      // +0x02
};

class PhysicAttributes {
public:
    ~PhysicAttributes();
    void Init(unsigned short matID, unsigned short triID, const Vector3& position);

    static bool IntersectRayCapping(const Vector3& origin, const Vector3& direction,
                                    b2PolygonShape* shape, Box2DUserInfo* info, float* t,
                                    Vector3* point, Vector3* normal);
    float IntersectSegmentWithHeightMap(const Vector3& start, const Vector3& end, Vector3* point,
                                        Vector3* normal);

    static b2World* s_world;

    int index;                                      // +0x00
    unsigned char unobserved4[0x2c];
    PhysicsInfo* info;                              // +0x30
};

struct SceneManagerView {
    int unknown0;
    glitch::scene::ISceneNode* rootNode;            // +0x04
};

struct DeviceView {
    unsigned char unknown0[0x10];
    glitch::video::IVideoDriver* videoDriver;       // +0x10
    unsigned char unknown14[0x1c - 0x14];
    SceneManagerView* sceneManager;                 // +0x1c
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    DeviceView* device;                             // +0x179bc
};

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    static CLightFactory* getInstance();

    bool unknown4;                                  // +0x04
    bool dynamicObject;                             // +0x05, set while a movable object loads
};

glitch::collada::CColladaFactory* GetFactoryFromName(const char* name);
int GetMetatype(int type);
glitch::scene::ISceneNode* grabAllInOne(const char* name);

namespace Structs {
struct GameObjectBasic {
    int type;                                       // +0x00
    char* name;                                     // +0x04
    int flags;                                      // +0x08
    int frameActions;                               // +0x0c
    int unknown10;                                  // +0x10
    int mapIcon;                                    // +0x14
    char* sceneName;                                // +0x18
    char* nodeName;                                 // +0x1c
    int poolSize;                                   // +0x20
    int positionX, positionY, positionZ;            // +0x24
    int rotationX, rotationY, rotationZ;            // +0x30
};
}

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
    ResStream(const char* file, int mode);
    virtual ~ResStream();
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
    char* ReadAndAllocateString();

private:
    Stream* stream;
    bool swapBytes;
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    int findOrCreatePool(const char* path, int count, glitch::collada::CColladaFactory* factory);
    bool drop(int pool, glitch::scene::ISceneNode* node);
    glitch::scene::ISceneNode* grab(int pool, LevelObject* owner, int variant, void*** userData);
};

class GameObjectManager {
public:
    virtual void slot0();
    virtual void slot1();
    virtual bool Remove(LevelObject* object);                               // +0x08

    static bool isCharacter(const LevelObject* object);
    static bool isVehicle(const LevelObject* object);
    int GetMetatypeFromName(const char* name);
    void* getObjectList(int index);
    void Add(LevelObject* object, int list);
    void AddGameObjectOfType(int type);
    void RemoveGameObjectOfType(int type);

    static GameObjectManager* s_gom;
};

class Lock {
public:
    static Lock* getInstance();
    void setTarget(LevelObject* target);
    LevelObject* getTarget() const { return target; }

    int unknown0;
    LevelObject* target;                            // +0x04
};

class Player {
public:
    LevelObject* getInteractTarget() const { return interactTarget; }

    static Player* s_player;

    unsigned char unobserved0[0x650];
    LevelObject* interactTarget;                    // +0x650
};

void dropAllInOne(glitch::scene::ISceneNode* node);

typedef void (*SceneNodeCallback)(int, glitch::scene::ISceneNode*, int, void**);

void LevelObjectUnsetupSceneNode(int id, glitch::scene::ISceneNode* node, int count, void** parameters);

// ---------------------------------------------------------------------------
// LevelObject: retail 52-slot vtable.

class LevelObject {
public:
    LevelObject();

    virtual glitch::scene::ISceneNode* grabSceneNode(int variant, void*** userData);   // 0
    virtual void dropSceneNode();
    virtual SceneNodeCallback setupSceneNode(int id, glitch::scene::ISceneNode* node, int count,
                                             void** parameters);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*) {}                               // 5
    virtual LevelObject* aiGetSource() const { return 0; }                  // 6 (+0x18)
    virtual void aiSetDestination(LevelObject*) {}
    virtual LevelObject* aiGetDestination() const { return 0; }             // 8 (+0x20)
    virtual void aiSetTarget(LevelObject*) {}
    virtual LevelObject* aiGetTarget() const { return 0; }                  // 10 (+0x28)
    virtual void aiSetVehicle(LevelObject*) {}
    virtual LevelObject* aiGetVehicle() const { return 0; }                 // 12 (+0x30)
    virtual int getProperty(int id) const;
    virtual void setProperty(int id, int value);
    virtual int getTargetingOffset() const { return 0; }                    // 15
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int) {}
    virtual int getSpawnType() { return s_type[objectType]; }               // 20
    virtual unsigned short GetMatID() const;                                // 21 (+0x54)
    virtual unsigned short GetTriID() const;                                // 22 (+0x58)
    virtual Vector3 GetPosition() const;                                    // 23 (+0x5c)
    virtual const glitch::core::quaternion& GetRotation() const;            // 24 (+0x60)
    virtual Vector3 GetRight() const;                                       // 25
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3& position);                      // 27 (+0x6c)
    virtual void SetRotation(const Vector3& rotation);
    virtual void SetRotation(const glitch::core::quaternion& rotation);     // 29 (+0x74)
    virtual void moveTo(LevelObject* other);                                // 30
    virtual b2Body* getBody() const { return 0; }
    virtual int getMaxHealth() const { return 0; }
    virtual int getHealth() const { return 0; }
    virtual bool isDead() const { return true; }
    virtual int getSpeed() const { return 0; }                              // 35
    virtual Vector3 getLinearVelocity() const { return Vector3(0, 0, 0); }
    virtual float getHeight() const { return GetPosition().Z; }
    virtual void* getSkinMesh() { return 0; }                               // 38 (+0x98)
    virtual const glitch::core::aabbox3d<float>& getBoundingBox()
    {
        return sceneNode->getTransformedBoundingBox();
    }
    virtual void Update(int deltaTime);                                     // 40
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean();                                                   // 45
    virtual int applyDamage(int, int, LevelObject*) { return 0; }
    virtual int setAnimation(int, int, bool, int, bool) { return 0; }
    virtual int setAnimation(int, float, bool, int, int) { return 0; }
    virtual void setNextAnimation(int, int, bool, int, bool) {}
    virtual void debug(glitch::video::IVideoDriver* driver);                // 50
    virtual int playSFX(int) { return 0; }                                  // 51

    static void setup();
    static void loadHighlights(const char* file);
    static void freeHighlights();
    int GetMetatype() const;
    unsigned char GetMetatype();
    int getMapIcon() const;
    void setMapIcon(int icon);
    int getFrameActions() const;
    void setFrameActions(int actions);
    bool isEnabled() const;
    bool canSeeLevelObject(LevelObject* other, Vector3& point);
    bool isVisibleOnScreen();
    bool TestRay(const Vector3& start, const Vector3& direction, bool useMesh, bool useHeightMap,
                 bool moving, Vector3* hitPoint, Vector3* hitNormal, b2Shape** hitShape,
                 Vector3* freePoint);
    bool isWithinRange(float range);
    void SetName(const char* name);
    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);
    void showHighlight(int id);
    bool hasHighlightPool() const { return highlightPoolID != 0xff; }

    static signed char s_type[];
    static unsigned char s_nodePoolID[];
    static unsigned char s_nodePoolMinimumSize[];
    static int* s_highlights;
    static int* s_highlightsIcons;

    unsigned short flags;                           // +0x04, bit 0 enabled, bit 1 set up
    int unknown8;                                   // +0x08
    int unknownc;                                   // +0x0c
    glitch::scene::ISceneNode* sceneNode;           // +0x10
    glitch::scene::ISceneNode* highlightNode;       // +0x14
    PhysicAttributes* physics;                      // +0x18
    char* name;                                     // +0x1c
    void* objectList;                               // +0x20
    unsigned char objectType;                       // +0x24, metatype, index into s_type
    unsigned char highlightPoolID;                  // +0x25
    unsigned char highlight;                        // +0x26
    // +0x28: bits 0-1 frame actions (3 = none), bits 2-5 map icon (15 = none), bits 6-8
    // obstacle avoidance state of TestRay.
    unsigned short packedProperties;
};

// ---------------------------------------------------------------------------
// Bodies, retail address order.

int LevelObject::getProperty(int id) const
{
    switch (id) {
    case 80: return aiGetDestination() != 0;
    case 101: return aiGetSource() != 0;
    case 103: return aiGetTarget() != 0;
    case 121: return aiGetVehicle() != 0;
    default: return 0;
    }
}

void LevelObject::setProperty(int, int) {}

void LevelObject::setMapIcon(int icon)
{
    packedProperties &= ~0x3c;
    if (icon < 0 || icon == 60)
        packedProperties |= 0x3c;
    else
        packedProperties |= ((icon - 44) << 2) & 0x3c;
}

int LevelObject::getMapIcon() const
{
    int icon = packedProperties & 0x3c;
    return icon == 0x3c ? -1 : (icon >> 2) + 44;
}

int LevelObject::getFrameActions() const
{
    int actions = packedProperties & 3;
    return actions == 3 ? -1 : actions;
}

void LevelObject::setFrameActions(int actions)
{
    packedProperties &= ~3;
    if (actions < 0 || actions == 3)
        packedProperties |= 3;
    else
        packedProperties |= actions & 3;
}

LevelObject::LevelObject()
    : flags(0), unknown8(0), unknownc(0), sceneNode(0), highlightNode(0), physics(0), name(0),
      objectList(0), objectType(0xff), highlightPoolID(0xff), highlight(0xff), packedProperties(0)
{
    setMapIcon(-1);
    setFrameActions(-1);
}

void LevelObject::WarmUp() {}

void LevelObject::OnSpawn()
{
    flags |= 0x81;
}

void LevelObject::OnDespawn()
{
    flags &= ~1u;
}

void LevelObject::setup()
{
    for (int i = 0; i < 256; ++i) {
        s_type[i] = -1;
        s_nodePoolID[i] = 0xff;
        s_nodePoolMinimumSize[i] = 0;
    }
}

unsigned short LevelObject::GetMatID() const
{
    return physics->info->materialID;
}

unsigned short LevelObject::GetTriID() const
{
    return physics->info->triangleID;
}

int LevelObject::GetMetatype() const
{
    return objectType;
}

void LevelObject::Update(int)
{
    if (s_nodePoolID[objectType] == 0xff)
        return;
    if (sceneNode) {
        if (!(flags & 2))
            dropSceneNode();
    } else if (flags & 2) {
        grabSceneNode(0, 0);
    }
}

void LevelObject::Stop() {}

bool LevelObject::isEnabled() const
{
    return flags & 1;
}

void LevelObjectUnsetupSceneNode(int, glitch::scene::ISceneNode*, int, void**) {}

SceneNodeCallback LevelObject::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
{
    return LevelObjectUnsetupSceneNode;
}

void LevelObject::debug(glitch::video::IVideoDriver*) {}

bool LevelObject::canSeeLevelObject(LevelObject* other, Vector3&)
{
    return (GetPosition() - other->GetPosition()).getLengthSQ() < 25000000.0f;
}

void LevelObject::SetPosition(const Vector3& position)
{
    if (sceneNode) {
        sceneNode->setPosition(position);
        sceneNode->updateAbsolutePosition(false);
    }
}

void LevelObject::SetRotation(const glitch::core::quaternion& rotation)
{
    if (sceneNode)
        sceneNode->setRotation(rotation);
}

const glitch::core::quaternion& LevelObject::GetRotation() const
{
    return sceneNode->getRotation();
}

Vector3 LevelObject::GetRight() const
{
    const glitch::core::matrix4& matrix = sceneNode->getAbsoluteTransformation();
    return -Vector3(matrix[0], matrix[1], matrix[2]);
}

Vector3 LevelObject::GetFront() const
{
    const glitch::core::matrix4& matrix = sceneNode->getAbsoluteTransformation();
    return -Vector3(matrix[4], matrix[5], matrix[6]);
}

void LevelObject::init() {}

void LevelObject::clean() {}

void LevelObject::freeHighlights()
{
    delete[] s_highlights;
    s_highlights = 0;
    delete[] s_highlightsIcons;
    s_highlightsIcons = 0;
}

void LevelObject::SetName(const char* newName)
{
    delete[] name;
    name = 0;
    name = (char*)CustomAlloc(strlen(newName) + 1,
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\World\\LevelObject.cpp", 2364, 2);
    strcpy(name, newName);
}

void LevelObject::SetRotation(const Vector3& rotation)
{
    if (sceneNode)
        sceneNode->setRotation(glitch::core::quaternion(rotation * 0.017453292f));
}

Vector3 LevelObject::GetPosition() const
{
    return sceneNode->getAbsolutePosition();
}

bool LevelObject::isVisibleOnScreen()
{
    glitch::scene::ISceneNode* mesh = static_cast<glitch::scene::ISceneNode*>(getSkinMesh());
    if (!mesh)
        return false;
    const glitch::scene::SViewFrustum* frustum =
        CameraManager::getInstance()->getCamera()->getViewFrustum();
    return frustum->intersects(mesh->getTransformedBoundingBox());
}

bool LevelObject::isWithinRange(float range)
{
    const Vector3& cameraPosition = CameraManager::getInstance()->getCamera()->getPosition();
    const Vector3 objectPosition = GetPosition();
    return cameraPosition.getDistanceFrom(objectPosition) <= range;
}

// TestRay is reconstructed from Miami retail assembly. The operation order follows
// LevelObject::CastRay in gangstar-wch-decomp src/game/world/LevelObject.cpp (MIT,
// src/game/world/WCH-LICENSE.txt). The history is in docs/matches/LevelObject-TestRay-research.md.

// ---------------------------------------------------------------------------
// Views used by TestRay only. Box2D 2.0 types are partial ABI views; offsets are those of
// the retail loads. Virtuals are declared out of line, so no vtable is emitted here.

namespace std {
template<class T> inline const T& min(const T& a, const T& b) { return b < a ? b : a; }
template<class T> inline const T& max(const T& a, const T& b) { return a < b ? b : a; }
}

namespace glitch {
namespace core {
template<class T> struct line3d {
    line3d(const vector3d<T>& start, const vector3d<T>& end) : start(start), end(end) {}
    T getLength() const { return start.getDistanceFrom(end); }
    vector3d<T> start;
    vector3d<T> end;
};
}
namespace video {
class SColor {
public:
    SColor(unsigned char r, unsigned char g, unsigned char b, unsigned char a)
    {
        color[0] = r;
        color[1] = g;
        color[2] = b;
        color[3] = a;
    }
    unsigned char color[4];
};
}
}

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void Set(float x_, float y_) { x = x_; y = y_; }
    float Length() const { return sqrtf(x * x + y * y); }
    float Normalize();
    void operator-=(const b2Vec2& v) { x -= v.x; y -= v.y; }
    void operator*=(float a) { x *= a; y *= a; }
    float x, y;
};
inline b2Vec2 operator+(const b2Vec2& a, const b2Vec2& b) { b2Vec2 v; v.Set(a.x + b.x, a.y + b.y); return v; }
inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b) { b2Vec2 v; v.Set(a.x - b.x, a.y - b.y); return v; }
inline b2Vec2 operator*(float s, const b2Vec2& a) { b2Vec2 v; v.Set(s * a.x, s * a.y); return v; }
inline bool operator==(const b2Vec2& a, const b2Vec2& b) { return a.x == b.x && a.y == b.y; }

struct b2Mat22 { b2Vec2 col1, col2; };
struct b2XForm {
    b2Vec2 position;
    b2Mat22 R;
};
inline b2Vec2 b2Mul(const b2Mat22& A, const b2Vec2& v)
{
    b2Vec2 u;
    u.Set(A.col1.x * v.x + A.col2.x * v.y, A.col1.y * v.x + A.col2.y * v.y);
    return u;
}
inline b2Vec2 b2Mul(const b2XForm& T, const b2Vec2& v) { return T.position + b2Mul(T.R, v); }

struct b2AABB { b2Vec2 lowerBound, upperBound; };
struct b2Segment { b2Vec2 p1, p2; };
struct b2FilterData {
    unsigned short categoryBits;                    // +0x22 in b2Shape
    unsigned short maskBits;                        // +0x24
    short groupIndex;                               // +0x26
};

// Body user data: owner, height sentinels and the four corner heights.
struct Box2DUserInfo {
    LevelObject* owner;                             // +0x00
    float low;                                      // +0x04, -999999 on a sloped top
    float high;                                     // +0x08, 999999 on a sloped underside
    float first;                                    // +0x0c
    float second;                                   // +0x10
    unsigned char unobserved14[8];
    float third;                                    // +0x1c
    float fourth;                                   // +0x20
};

class b2Shape;
struct b2Body {
    void* unobserved0;
    b2XForm xf;                                     // +0x04
    unsigned char unobserved1c[100 - 28];
    b2Shape* shapeList;                             // +0x64
    unsigned char unobserved68[144 - 104];
    Box2DUserInfo* userData;                        // +0x90

    const b2XForm& GetXForm() const { return xf; }
};

class b2Shape {
public:
    virtual bool TestPoint(const b2XForm& xf, const b2Vec2& point) const;
    virtual bool TestSegment(const b2XForm& xf, float* lambda, b2Vec2* normal,
                             const b2Segment& segment, float maxLambda) const;
    int GetType() const { return type; }
    b2Body* GetBody() const { return body; }
    b2Shape* GetNext() const { return next; }
    bool IsSensor() const { return isSensor; }

    int type;                                       // +0x04, 0 circle, 1 polygon
    b2Shape* next;                                  // +0x08
    b2Body* body;                                   // +0x0c
    float sweepRadius;                              // +0x10
    unsigned char unobserved14[34 - 20];
    b2FilterData filter;                            // +0x22
    bool isSensor;                                  // +0x28
};

class b2CircleShape : public b2Shape {
public:
    unsigned char unobserved2c[48 - 44];
    b2Vec2 localPosition;                           // +0x30
    float radius;                                   // +0x38

    const b2Vec2& GetLocalPosition() const { return localPosition; }
};

class b2PolygonShape : public b2Shape {
public:
    unsigned char unobserved2c[88 - 44];
    b2Vec2 firstVertex;                             // +0x58, four of them
    unsigned char unobserved60[120 - 96];
    b2Vec2 normals[4];                              // +0x78
    unsigned char unobserved98[184 - 152];
    int vertexCount;                                // +0xb8

    const b2Vec2* GetVertices() const { return &firstVertex; }
    const b2Vec2* GetNormals() const { return normals; }
    int GetVertexCount() const { return vertexCount; }
};

class b2World {
public:
    int Query(const b2AABB& aabb, b2Shape** shapes, int maxCount);
};

class CollisionMesh {
public:
    bool intersectLine(const glitch::core::line3d<float>& line, float& t, Vector3& point) const;
};

namespace CollisionHelpers {
class Base2D {
public:
    virtual int getType();
};
class Circle2D : public Base2D {
public:
    Circle2D() : radius(0) {}
    Circle2D(const b2Vec2& center, float radius) : center(center), radius(radius) {}
    virtual int getType();
    b2Vec2 center;                                  // +0x04
    float radius;                                   // +0x0c
};
class Capsule2D : public Base2D {
public:
    Capsule2D() : radius(0) {}
    Capsule2D(const b2Vec2& start, const b2Vec2& end, float radius)
        : start(start), end(end), radius(radius) {}
    virtual int getType();
    b2Vec2 start;                                   // +0x04
    b2Vec2 end;                                     // +0x0c
    float radius;                                   // +0x14
};
bool intersect(const Circle2D& circle, const Capsule2D& capsule, float& t, b2Vec2& normal);
bool intersect(const Capsule2D& first, const Capsule2D& second, float& s, float& t, b2Vec2& normal);
bool canGoToPoint(const Circle2D& circle, const Capsule2D& capsule, float& t, b2Vec2& destination);
}

namespace GS3DStuff {
void draw3DLineBuffered(const Vector3& start, const Vector3& end, glitch::video::SColor color);
}
extern bool gDebugTestRay;

class VehicleView : public LevelObject {
public:
    unsigned char unobserved2c[0x344 - 0x2c];
    void* collisionMeshData;                        // +0x344
    CollisionMesh collisionMesh;                    // +0x348
};

class CharacterView : public LevelObject {
public:
    virtual void slot52(); virtual void slot53(); virtual void slot54(); virtual void slot55();
    virtual void slot56(); virtual void slot57(); virtual void slot58(); virtual void slot59();
    virtual void slot60(); virtual void slot61(); virtual void slot62(); virtual void slot63();
    virtual void slot64(); virtual void slot65(); virtual void slot66();
    virtual LevelObject* getVehicle() const;        // 67 (+0x10c)
};

// Inferred only from the branch estimates that retail's block order needs; retail holds no
// trace of these names. GCC inlines the empty function after it has estimated the branches.
template <typename T>
struct RayTrace {
    static void event() {}
};
extern template struct RayTrace<int>;

static inline void trace(void (*event)())
{
    event();
}

static const float kNoLow = -999999.0f;
static const float kNoHigh = 999999.0f;

static inline b2PolygonShape* getPolygonShape(b2Shape* shape) {
    return shape->GetType() == 1 ? static_cast<b2PolygonShape*>(shape) : 0;
}

// Casts the ray in 2000-unit steps. Each step gathers the shapes under it and keeps the
// nearest hit (closest) and the nearest hit on a sloped surface (sloped), which only counts
// when both the slope's top and underside were met.
//  useMesh:      vehicles are tested against their collision mesh
//  useHeightMap: the height map also stops the ray
//  moving:       the object's own circle is swept (capsule), and freePoint receives the
//                point to go to around the obstacle
// Returns true when nothing was hit.
bool LevelObject::TestRay(const Vector3& start, const Vector3& direction, bool useMesh,
                          bool useHeightMap, bool moving, Vector3* hitPoint, Vector3* hitNormal,
                          b2Shape** hitShape, Vector3* freePoint)
{
    if (gDebugTestRay)
        GS3DStuff::draw3DLineBuffered(start, start + direction,
                                      glitch::video::SColor(0, 0, 255, 255));

    Vector3 step;
    step = direction;
    const float length = step.getLength();
    const float inverse = 1.0f / length;
    step = direction * inverse * 2000.0f;
    Vector3 position = start - step;
    float travelled = 0.0f;
    while (travelled < length) {
        travelled += 2000.0f;
        position = position + step;
        if (travelled >= length)
            step = direction * inverse * (length - (travelled - 2000.0f));

        b2World* world = PhysicAttributes::s_world;
        b2Shape* shapes[100] = {0};
        b2AABB bounds;
        if (step.X < -5.0f) {
            bounds.lowerBound.x = (step.X + position.X) / 100.0f;
            bounds.upperBound.x = position.X / 100.0f;
        } else if (step.X > 5.0f) {
            bounds.lowerBound.x = position.X / 100.0f;
            bounds.upperBound.x = (position.X + step.X) / 100.0f;
        } else {
            bounds.lowerBound.x = (position.X - 5.0f) / 100.0f;
            bounds.upperBound.x = (position.X + 5.0f) / 100.0f;
        }
        if (step.Y < -5.0f) {
            bounds.lowerBound.y = (step.Y + position.Y) / 100.0f;
            bounds.upperBound.y = position.Y / 100.0f;
        } else if (step.Y > 5.0f) {
            bounds.lowerBound.y = position.Y / 100.0f;
            bounds.upperBound.y = (position.Y + step.Y) / 100.0f;
        } else {
            bounds.lowerBound.y = (position.Y - 5.0f) / 100.0f;
            bounds.upperBound.y = (position.Y + 5.0f) / 100.0f;
        }

        CollisionHelpers::Capsule2D capsule;
        CollisionHelpers::Circle2D circleObstacle;
        CollisionHelpers::Capsule2D capsuleObstacle;
        float radius = 0.0f;
        if (moving) {
            switch (s_type[objectType]) {
            case 8:
            case 11:
                radius = static_cast<b2CircleShape*>(getBody()->shapeList)->radius + 0.01f;
                break;
            case 3:
            case 5:
            case 6:
                radius = 1.5f;
                break;
            case 4:
                radius = 0.5f;
                break;
            }
            const b2Vec2 from(position.X / 100.0f, position.Y / 100.0f);
            const b2Vec2 to((position.X + step.X) / 100.0f, (position.Y + step.Y) / 100.0f);
            b2Vec2 delta = to - from;
            b2Vec2 margin = delta;
            const float distance = margin.Normalize();
            if (radius * distance < delta.Length()) {
                margin *= radius;
                delta -= margin;
            }
            const b2Vec2 end(from.x + delta.x, from.y + delta.y);
            capsule.start = from;
            capsule.end = end;
            capsule.radius = radius;
        }

        const int count = world->Query(bounds, shapes, 100);
        Vector3 normal;
        float fraction = 1.0f;
        float backFraction = 1.0f;
        b2Vec2 frontNormal;
        b2Vec2 backNormal;
        b2Segment segment;
        segment.p1.x = position.X / 100.0f;
        segment.p1.y = position.Y / 100.0f;
        segment.p2.x = (position.X + step.X) / 100.0f;
        segment.p2.y = (position.Y + step.Y) / 100.0f;
        b2Segment reversed;
        reversed.p1.x = segment.p2.x;
        reversed.p1.y = segment.p2.y;
        reversed.p2.x = segment.p1.x;
        reversed.p2.y = segment.p1.y;

        b2Vec2 contact;
        Vector3 closestNormal;
        b2Vec2 slopedContact;
        Vector3 slopedNormal;
        CollisionHelpers::Base2D* obstacle = 0;
        b2Shape* polygon = 0;
        b2Shape* slopedPolygon = 0;
        float closest = 1.0f;
        float sloped = 1.0f;
        float maxTop = kNoLow;
        float minBottom = kNoHigh;
        bool slopedIsTop = false;
        b2Shape* slopedShape = 0;

        for (int i = 0; i < count; ++i) {
            Box2DUserInfo* info = shapes[i]->GetBody()->userData;
            if (info && info->owner == this)
                continue;
            if (info && GameObjectManager::isCharacter(this) && info->owner) {
                // Inferred, steering only: a guard that vrp1 folds stands
                // behind the comparison; the `continue` then gets 93.3 percent of its estimate.
                if (info->owner == static_cast<CharacterView*>(this)->getVehicle()) {
                    if (info)
                        continue;
                    trace(RayTrace<int>::event);
                }
            }
            if (shapes[i]->filter.categoryBits == 0
                && (shapes[i]->filter.groupIndex != physics->index + 1
                    || shapes[i]->filter.maskBits == 0))
                continue;
            if (shapes[i]->IsSensor() && info->owner)
                continue;

            if (info->low == kNoLow) {
                const float top = std::max(std::max(std::max(info->first, info->second),
                                                    info->third), info->fourth);
                if (maxTop < top)
                    maxTop = top;
                if (!slopedIsTop && sloped != 1.0f && (step * sloped + position).Z > top)
                    sloped = 1.0f;
            } else if (info->high == kNoHigh) {
                const float bottom = std::min(std::min(std::min(info->first, info->second),
                                                       info->third), info->fourth);
                if (minBottom > bottom)
                    minBottom = bottom;
                if (slopedIsTop && sloped != 1.0f && (step * sloped + position).Z < bottom)
                    sloped = 1.0f;
            }

            if (!moving) {
            bool onSlope = false;
            if (!shapes[i]->TestPoint(shapes[i]->GetBody()->GetXForm(), segment.p1)
                || !shapes[i]->TestPoint(shapes[i]->GetBody()->GetXForm(), segment.p2)) {
                // Inferred, steering only: a condition that vrp1 folds (`info`
                // was read above); the second operand is never evaluated. The guarded load then
                // leads the block with 85 + 15 x 28 = 89.2 percent of its estimate.
                const b2XForm* xf = 0;
                if (info || objectType == 3) {
                    b2Vec2 unusedStart;
                    xf = &shapes[i]->GetBody()->GetXForm();
                }
                b2Vec2 unused;                          // inferred: its label divides the block
                const bool frontHit = shapes[i]->TestSegment(*xf, &fraction,
                                                             &frontNormal, segment, 1.0f);
                const bool backHit = shapes[i]->TestSegment(shapes[i]->GetBody()->xf,
                                                            &backFraction, &backNormal, reversed, 1.0f);
                if (frontHit || backHit) {
                if (useMesh && info->owner && GameObjectManager::isVehicle(info->owner)) {
                    VehicleView* vehicle = static_cast<VehicleView*>(info->owner);
                    if (vehicle->collisionMeshData) {
                        glitch::core::line3d<float> line(position, position + step);
                        Vector3 point;
                        if (vehicle->collisionMesh.intersectLine(line, fraction, point)) {
                            // Inferred, steering only: an empty call that is
                            // inlined after the profile pass keeps the arm at its call estimate,
                            // and a guard that vrp1 folds; the first length then leads the arm
                            // with 69.83 percent of its estimate.
                            float reached = 0.0f;
                            trace(RayTrace<int>::event);
                            if (info)
                                reached = (point - position).getLength();
                            fraction = reached / line.getLength();
                            if (!(closest > fraction))
                                continue;
                            if (hitPoint)
                                *hitPoint = point;
                        }
                    }
                } else {
                    float low, high;
                    if (info->owner) {
                        const glitch::core::aabbox3d<float>& box = info->owner->getBoundingBox();
                        low = box.MinEdge.Z;
                        high = box.MaxEdge.Z;
                    } else {
                        low = info->low;
                        high = info->high;
                    }
                    if (frontHit) {
                        // Inferred, steering only: a guard that vrp1 folds; the
                        // guarded statement then leads the arm with 93.3 percent of its estimate.
                        if (info)
                            normal = Vector3(frontNormal.x, frontNormal.y, 0.0f);
                        else
                            trace(RayTrace<int>::event);
                        const float entry = (step * fraction + position).Z;
                        if (high < entry) {
                            if (backHit) {
                                const float exit = (step * (1.0f - backFraction) + position).Z;
                                if (high < exit) {
                                    continue;
                                }
                            } else {
                                if (position.Z + step.Z > high) {
                                    continue;
                                }
                            }
                            if (low == kNoLow || high == kNoHigh) {
                                if (!PhysicAttributes::IntersectRayCapping(
                                        position, step, static_cast<b2PolygonShape*>(shapes[i]),
                                        info, &fraction, hitPoint, &normal)) {
                                    continue;
                                }
                            } else {
                                fraction = (high - position.Z) / step.Z;
                                normal = Vector3(0.0f, 0.0f, 1.0f);
                            }
                        } else {
                        if (low > entry) {
                            if (backHit) {
                                const float exit = (step * (1.0f - backFraction) + position).Z;
                                if (low > exit) {
                                    continue;
                                }
                            } else {
                                if (position.Z + step.Z < low) {
                                    continue;
                                }
                            }
                            if (low == kNoLow || high == kNoHigh) {
                                if (!PhysicAttributes::IntersectRayCapping(
                                        position, step, static_cast<b2PolygonShape*>(shapes[i]),
                                        info, &fraction, hitPoint, &normal)) {
                                    continue;
                                }
                            } else {
                                fraction = (low - position.Z) / step.Z;
                                normal = Vector3(0.0f, 0.0f, -1.0f);
                            }
                        } else if (low == kNoLow) {
                            if (!PhysicAttributes::IntersectRayCapping(
                                    position, step, static_cast<b2PolygonShape*>(shapes[i]), info,
                                    &fraction, hitPoint, &normal)) {
                                {
                                const float height = (step * fraction + position).Z;
                                if (std::min(std::min(std::min(info->first, info->second),
                                                      info->third), info->fourth) < height) {
                                    continue;
                                }
                                if (minBottom < maxTop) {
                                    continue;
                                }
                                }
                                onSlope = true;
                            }
                        } else if (high == kNoHigh) {
                            if (!PhysicAttributes::IntersectRayCapping(
                                    position, step, static_cast<b2PolygonShape*>(shapes[i]), info,
                                    &fraction, hitPoint, &normal)) {
                                {
                                const float height = (step * fraction + position).Z;
                                if (std::max(std::max(std::max(info->first, info->second),
                                                      info->third), info->fourth) > height) {
                                    continue;
                                }
                                if (maxTop > minBottom) {
                                    continue;
                                }
                                }
                                onSlope = true;
                            }
                        }
                        }
                    } else if (backHit) {
                        normal = Vector3(backNormal.x, backNormal.y, 0.0f);
                        const float exit = (step * (1.0f - backFraction) + position).Z;
                        if (high < exit) {
                            if (high < position.Z)
                                continue;
                            if (low == kNoLow || high == kNoHigh) {
                                if (!PhysicAttributes::IntersectRayCapping(
                                        position, step, static_cast<b2PolygonShape*>(shapes[i]),
                                        info, &fraction, hitPoint, &normal)) {
                                    continue;
                                }
                            } else {
                                fraction = (high - position.Z) / step.Z;
                                normal = Vector3(0.0f, 0.0f, 1.0f);
                            }
                        } else {
                        if (low == kNoLow || high == kNoHigh) {
                            if (!PhysicAttributes::IntersectRayCapping(
                                    position, step, static_cast<b2PolygonShape*>(shapes[i]), info,
                                    &fraction, hitPoint, &normal)) {
                                continue;
                            }
                        } else if (high < position.Z) {
                            fraction = (high - position.Z) / step.Z;
                            normal = Vector3(0.0f, 0.0f, 1.0f);
                        } else if (low > exit) {
                            if (low > position.Z) {
                                continue;
                            }
                            fraction = (low - position.Z) / step.Z;
                            normal = Vector3(0.0f, 0.0f, -1.0f);
                        }
                        }
                    }
                }
                } else {
                    continue;
                }
            }
            else {
                trace(RayTrace<int>::event);            // inferred, steering only
                float low, high;
                if (info->owner) {
                    const glitch::core::aabbox3d<float>& box = info->owner->getBoundingBox();
                    low = box.MinEdge.Z;
                    high = box.MaxEdge.Z;
                } else {
                    low = info->low;
                    high = info->high;
                }
                if (step.Z > 0.0f) {
                    if (position.Z + step.Z < low || high < position.Z) {
                        trace(RayTrace<int>::event);    // inferred, steering only
                        continue;
                    }
                    if (low == kNoLow || high == kNoHigh) {
                        if (!PhysicAttributes::IntersectRayCapping(
                                position, step, static_cast<b2PolygonShape*>(shapes[i]), info,
                                &fraction, hitPoint, &normal)) {
                            continue;
                        }
                    } else {
                        if (low < position.Z)
                            fraction = 0.0f;
                        else
                            fraction = (low - position.Z) / step.Z;
                        normal = Vector3(0.0f, 0.0f, -1.0f);
                    }
                } else {
                    if (position.Z < low || position.Z + step.Z > high) {
                        trace(RayTrace<int>::event);    // inferred, steering only
                        continue;
                    }
                    if (low == kNoLow || high == kNoHigh) {
                        if (!PhysicAttributes::IntersectRayCapping(
                                position, step, static_cast<b2PolygonShape*>(shapes[i]), info,
                                &fraction, hitPoint, &normal)) {
                            continue;
                        }
                    } else {
                        // Inferred, steering only: a guard that vrp1 folds; the
                        // head of this arm then has 85 percent of its estimate.
                        if (info) {
                            if (high > position.Z)
                                fraction = 0.0f;
                            else
                                fraction = (high - position.Z) / step.Z;
                        }
                        normal = Vector3(0.0f, 0.0f, 1.0f);
                    }
                }
            }
            if (onSlope) {
                if (fraction < sloped) {
                    sloped = fraction;
                    slopedNormal = normal;
                    slopedIsTop = info->low == kNoLow;
                    if (hitShape)
                        slopedShape = shapes[i];
                }
            } else if (closest > fraction) {
                closest = fraction;
                closestNormal = normal;
                if (hitShape)
                    *hitShape = shapes[i];
            }
            } else {
                float low, high;
                if (info->owner) {
                    const glitch::core::aabbox3d<float>& box = info->owner->getBoundingBox();
                    low = box.MinEdge.Z;
                    high = box.MaxEdge.Z;
                } else {
                    low = info->low;
                    high = info->high;
                }
                if (step.Z > 0.0f) {
                    if (position.Z + step.Z < low || high < position.Z)
                        continue;
                } else {
                    if (position.Z < low || position.Z + step.Z > high)
                        continue;
                }
                if (shapes[i]->GetBody() && info->owner
                    && GameObjectManager::isVehicle(info->owner)) {
                    b2Body* body = shapes[i]->GetBody();
                    b2CircleShape* front = 0;
                    b2CircleShape* back = 0;
                    float circleRadius;
                    for (b2Shape* shape = body->shapeList; shape; shape = shape->GetNext()) {
                        if (shape->GetType() == 0) {
                            circleRadius = static_cast<b2CircleShape*>(shape)->radius;
                            if (!front)
                                front = static_cast<b2CircleShape*>(shape);
                            else
                                back = static_cast<b2CircleShape*>(shape);
                        }
                    }
                    CollisionHelpers::Capsule2D other(b2Mul(body->GetXForm(), front->GetLocalPosition()),
                                                      b2Mul(body->GetXForm(), back->GetLocalPosition()),
                                                      circleRadius);
                    float otherFraction;
                    b2Vec2 otherNormal;
                    if (!CollisionHelpers::intersect(other, capsule, otherFraction, fraction,
                                                     otherNormal))
                        continue;
                    if (fraction < closest) {
                        closest = fraction;
                        capsuleObstacle = other;
                        obstacle = &capsuleObstacle;
                    }
                } else if (shapes[i]->GetBody()) {
                    switch (shapes[i]->GetType()) {
                    case 0: {
                    b2CircleShape* shape = static_cast<b2CircleShape*>(shapes[i]);
                    CollisionHelpers::Circle2D other(b2Mul(shape->GetBody()->GetXForm(),
                                                           shape->GetLocalPosition()),
                                                     shape->radius);
                    b2Vec2 otherNormal;
                    if (CollisionHelpers::intersect(other, capsule, fraction, otherNormal)
                        && fraction < closest) {
                        closest = fraction;
                        circleObstacle = other;
                        obstacle = &circleObstacle;
                    }
                    break;
                    }
                    case 1: {
                    if (shapes[i]->TestSegment(shapes[i]->GetBody()->xf, &fraction, &frontNormal,
                                                segment, 1.0f)) {
                    // The flag of the segment arm here too. Retail's reload registers
                    // show the sloped update in front of the closest update in the insn chain.
                    bool onSlope = false;
                    if (info->low == kNoLow) {
                        if (step.Z * fraction + position.Z
                            > std::min(std::min(std::min(info->first, info->second), info->third),
                                       info->fourth)) {
                            continue;
                        }
                        if (minBottom < maxTop)
                            continue;
                        onSlope = true;
                    } else if (info->high == kNoHigh) {
                        if (step.Z * fraction + position.Z
                            < std::max(std::max(std::max(info->first, info->second), info->third),
                                       info->fourth)) {
                            continue;
                        }
                        if (maxTop > minBottom)
                            continue;
                        onSlope = true;
                    }
                    if (onSlope) {
                        if (fraction < sloped) {
                            sloped = fraction;
                            slopedPolygon = shapes[i];
                            slopedIsTop = info->low == kNoLow;
                            slopedContact = frontNormal;
                            obstacle = 0;
                        }
                    } else {
                        if (!(fraction < closest))
                            continue;
                        closest = fraction;
                        polygon = shapes[i];
                        contact = frontNormal;
                        obstacle = 0;
                        continue;
                    }
                    }
                    break;
                    }
                    }
                }
            }
        }

        float ground = 1.0f;
        if (moving) {
            if (closest > sloped) {
                closest = sloped;
                contact = slopedContact;
                polygon = slopedPolygon;
                obstacle = 0;
            }
            *freePoint = position + step;
            *hitPoint = GetPosition() + (position + step - GetPosition()) * closest;
            // Inferred, steering only: `start` was read above, so vrp1 folds the
            // second part away; the profile pass gives the `polygon` side 0.05 percent of the other.
            if (obstacle && (&start || physics || sceneNode || highlightNode)) {
                if (closest != 1.0f) {
                    switch (obstacle->getType()) {
                    case 1: {
                        float t;
                        b2Vec2 destination;
                        CollisionHelpers::canGoToPoint(
                            *static_cast<CollisionHelpers::Circle2D*>(obstacle), capsule, t,
                            destination);
                        freePoint->X = destination.x * 100.0f;
                        freePoint->Y = destination.y * 100.0f;
                        freePoint->Z = GetPosition().Z;
                        break;
                    }
                    case 3: {
                        const CollisionHelpers::Capsule2D* other =
                            static_cast<CollisionHelpers::Capsule2D*>(obstacle);
                        const b2Vec2 otherStart = other->start;
                        const b2Vec2 otherEnd = other->end;
                        const float otherRadius = other->radius;
                        CollisionHelpers::Circle2D circle(
                            0.5f * (otherStart + otherEnd),
                            (otherStart - otherEnd).Length() * 0.5f + otherRadius);
                        float t;
                        b2Vec2 destination;
                        CollisionHelpers::canGoToPoint(circle, capsule, t, destination);
                        freePoint->X = destination.x * 100.0f;
                        freePoint->Y = destination.y * 100.0f;
                        freePoint->Z = GetPosition().Z;
                        break;
                    }
                    }
                }
            } else if (polygon) {
                if (b2PolygonShape* shape = getPolygonShape(polygon)) {
                int edge;
                const int vertexCount = shape->GetVertexCount();
                for (edge = 0; edge < vertexCount; ++edge) {
                    if (b2Mul(shape->GetBody()->xf.R, shape->GetNormals()[edge]) == contact)
                        break;
                }
                const b2Vec2& bodyPosition = shape->GetBody()->xf.position;
                const b2Vec2 toBody = bodyPosition - segment.p1;
                const b2Vec2 ray(segment.p2.x - segment.p1.x, segment.p2.y - segment.p1.y);
                Vector3 offset(bodyPosition.x * 100.0f, bodyPosition.y * 100.0f, GetPosition().Z);
                // Bit 6 asks for a new side; bit 7 is the side to go round; bit 8 is set
                // once the other side has been tried.
                if (packedProperties & 0x40) {
                    const float bodyX = toBody.x * 100.0f;
                    const float bodyY = toBody.y * 100.0f;
                    const float rayX = ray.x * 100.0f;
                    const float rayY = ray.y * 100.0f;
                    if (bodyY * rayX - bodyX * rayY > 0.0f)
                        packedProperties &= ~0x80;
                    else
                        packedProperties |= 0x80;
                    packedProperties &= ~0x140;
                }
                {
                    b2Vec2 vertex = b2Mul(polygon->GetBody()->xf,
                        shape->GetVertices()[(packedProperties & 0x80) ? edge : (edge + 1) % vertexCount]);
                    const Vector3 corner(vertex.x * 100.0f, vertex.y * 100.0f, GetPosition().Z);
                    offset = corner - offset;
                    offset.normalize();
                    offset = offset * (radius * 100.0f + 50.0f);
                    *freePoint = corner + offset;
                }
                b2Shape* found = 0;
                if (!(packedProperties & 0x100)) {
                    if (!TestRay(GetPosition(), *freePoint - GetPosition(), false, false, false, 0,
                                 0, &found, 0)
                        && found && !found->GetBody()->userData->owner) {
                        const float sweep = found->sweepRadius;
                        if (sweep * 100.0f * sweep * 100.0f
                            > (*freePoint - GetPosition()).getLengthSQ()) {
                            if (!(packedProperties & 0x80))
                                packedProperties |= 0x80;
                            else
                                packedProperties &= ~0x80;
                            packedProperties |= 0x100;
                            b2Vec2 vertex = b2Mul(shape->GetBody()->xf,
                                shape->GetVertices()[(packedProperties & 0x80) ? (edge + 1) % vertexCount : edge]);
                            const Vector3 corner(vertex.x * 100.0f, vertex.y * 100.0f,
                                                 hitPoint->Z);
                            offset = corner - offset;
                            offset.normalize();
                            *freePoint = corner + offset;
                        }
                    }
                }
                if ((*freePoint - GetPosition()).getLengthSQ() < 900.0f) {
                    b2Vec2 vertex = b2Mul(shape->GetBody()->xf,
                        shape->GetVertices()[(packedProperties & 0x80) ? (edge + 3) % vertexCount : (edge + 2) % vertexCount]);
                    const Vector3 corner(vertex.x * 100.0f, vertex.y * 100.0f, hitPoint->Z);
                    offset = corner - offset;
                    offset.normalize();
                    *freePoint = corner + offset;
                }
                }
            }
        } else {
            if (useHeightMap)
                ground = physics->IntersectSegmentWithHeightMap(position, position + step,
                                                                hitPoint, hitNormal);
            // Inferred, steering only: vrp1 folds the second part here too; the
            // `else` arm keeps the share that its tests can lose.
            if (ground > closest && (&start || objectType == 3)) {
                if (hitPoint)
                    *hitPoint = step * closest + position;
                // Inferred, steering only: an empty call, inlined after the
                // profile pass.
                if (hitNormal) {
                    trace(RayTrace<int>::event);
                    *hitNormal = closestNormal;
                }
                if (closest > sloped) {
                    if (hitPoint)
                        *hitPoint = step * sloped + position;
                    if (hitNormal)
                        *hitNormal = slopedNormal;
                    if (hitShape)
                        *hitShape = slopedShape;
                }
            } else {
                if (ground > sloped) {
                    if (hitPoint)
                        *hitPoint = step * sloped + position;
                    if (hitNormal)
                        *hitNormal = slopedNormal;
                    if (hitShape)
                        *hitShape = slopedShape;
                }
            }
        }
        if (ground == 1.0f && closest == 1.0f && sloped == 1.0f)
            continue;
        return false;
    }
    return true;
}

glitch::scene::ISceneNode* LevelObject::grabSceneNode(int variant, void*** userData)
{
    if (s_nodePoolID[objectType] != 0xff && !sceneNode) {
        sceneNode = SceneNodeManager::getInstance()->grab(s_nodePoolID[objectType], this, variant,
                                                         userData);
        sceneNode->setPosition(Vector3());
        sceneNode->updateAbsolutePosition(false);
        sceneNode->setVisible(true);
    }
    return sceneNode;
}

// Takes the object out of the player's and the lock's targets, hides and drops its scene node
// and moves it to the manager's list 2.
void LevelObject::disable()
{
    if (!isEnabled())
        return;
    if (this == Player::s_player->getInteractTarget()) {
        Player::s_player->interactTarget = 0;
        if (this == Lock::getInstance()->getTarget())
            Lock::getInstance()->setTarget(0);
    }
    GameObjectManager* gom = GameObjectManager::s_gom;
    flags &= ~0x803;
    if (sceneNode) {
        sceneNode->setVisible(false);
        if (s_nodePoolID[objectType] != 0xff)
            dropSceneNode();
    }
    gom->Remove(this);
    gom->Add(this, 2);
    gom->RemoveGameObjectOfType(getSpawnType());
    setSpawnType(s_type[objectType]);
}

void LevelObject::enable()
{
    flags &= ~0x800;
    if (isEnabled())
        return;
    GameObjectManager* gom = GameObjectManager::s_gom;
    flags |= 3;
    if (s_nodePoolID[objectType] != 0xff && !sceneNode)
        grabSceneNode(0, 0);
    if (sceneNode)
        sceneNode->setVisible(true);
    GameObjectManager::s_gom->Remove(this);
    GameObjectManager::s_gom->Add(this, 0);
    gom->AddGameObjectOfType(s_type[objectType]);
}

unsigned char LevelObject::GetMetatype()
{
    if (objectType == 0xff)
        objectType = GameObjectManager::s_gom->GetMetatypeFromName(name);
    return objectType;
}

void LevelObject::showHighlight(int id)
{
    if (highlight == id)
        return;
    if (highlightNode && (highlightNode->nodeFlags & 1) && id != -1 && id != 0)
        showHighlight(-1);
    highlight = id;
    if (id < 0) {
        if (!highlightNode)
            return;
        highlightNode->setVisible(false);
        if (highlightPoolID == 0xff)
            return;
        if (sceneNode)
            sceneNode->removeChild(highlightNode);
        if (SceneNodeManager::getInstance()->drop(highlightPoolID, highlightNode))
            highlightNode = 0;
        return;
    }
    setMapIcon(s_highlightsIcons[id]);
    int pool = s_highlights[id];
    if (highlightNode || !sceneNode)
        return;
    highlightNode = SceneNodeManager::getInstance()->grab(pool, 0, 0, 0);
    highlightPoolID = pool;
    sceneNode->addChild(highlightNode);
    highlightNode->setVisible(true);
    highlightNode->getAnimators().first->element->getTarget()->setLooping(true);
    glitch::core::matrix4 identity;
    highlightNode->setRelativeTransformation(identity);
    highlightNode->updateAbsolutePosition(false);
}

void LevelObject::dropSceneNode()
{
    if (s_nodePoolID[objectType] != 0xff && sceneNode) {
        if (highlightNode && hasHighlightPool())
            showHighlight(-1);
        sceneNode->setVisible(false);
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        if (manager->drop(s_nodePoolID[objectType], sceneNode))
            sceneNode = 0;
    }
}

void LevelObject::moveTo(LevelObject* other)
{
    if (isEnabled()) {
        SetRotation(other->GetRotation());
        SetPosition(other->GetPosition());
        physics->Init(other->GetMatID(), other->GetTriID(), GetPosition());
    }
}

// Reads one object record: name, flags, highlight icon and node source. A named node comes
// from the scene database, a pooled scene only registers its pool, and any other scene is
// grabbed or constructed here. The light factory is told when the scene is a movable object.
void LevelObject::Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory)
{
    name = data.name;
    setFrameActions(data.frameActions);
    setMapIcon(data.mapIcon);
    flags = data.flags;
    objectType = GetMetatype();
    factory = GetFactoryFromName(data.sceneName);
    if (factory == CLightFactory::getInstance()) {
        CLightFactory::getInstance()->dynamicObject = false;
        const char* prefixes[] = {"car_", "boat_", "bike_", "heli_", "char_main_"};
        for (int i = 0; i < sizeof(prefixes) / sizeof(prefixes[0]); ++i) {
            const char* sceneName = data.sceneName;
            const char* match = strstr(sceneName, prefixes[i]);
            if (match && (sceneName == match || match[-1] == '/'))
                CLightFactory::getInstance()->dynamicObject = true;
        }
    }
    if (s_type[objectType] == -1) {
        s_type[objectType] = data.type;
        if (::GetMetatype(objectType) == objectType)
            s_nodePoolMinimumSize[objectType] = data.poolSize;
        else
            s_nodePoolMinimumSize[objectType] = 0;
    }
    if (data.sceneName[0]) {
        if (data.nodeName[0]) {
            sceneNode = glitch::collada::CColladaDatabase::constructNode(
                Application::GetInstance()->device->videoDriver, data.sceneName, data.nodeName, factory);
        } else if (flags & 0x400) {
            s_nodePoolID[objectType] = SceneNodeManager::getInstance()->findOrCreatePool(
                data.sceneName, s_nodePoolMinimumSize[objectType], factory);
        } else {
            sceneNode = grabAllInOne(data.sceneName);
            if (!sceneNode)
                sceneNode = glitch::collada::CColladaDatabase::constructScene(
                    Application::GetInstance()->device->videoDriver, data.sceneName, factory);
        }
    }
    delete[] data.nodeName;
    SetPosition(Vector3(data.positionX, data.positionY, data.positionZ));
    SetRotation(Vector3(data.rotationX, data.rotationY, data.rotationZ));
    if (sceneNode) {
        sceneNode->setScale(Vector3(1, 1, 1));
        sceneNode->setVisible((flags & 3) == 3);
        sceneNode->updateAbsolutePosition(false);
        Application::GetInstance()->device->sceneManager->rootNode->addChild(sceneNode);
    }
    objectList = GameObjectManager::s_gom->getObjectList(getFrameActions());
    setSpawnType(s_type[objectType]);
    delete[] data.sceneName;
    if (factory == CLightFactory::getInstance())
        CLightFactory::getInstance()->dynamicObject = false;
}

// Reads the highlight scene names (one node pool each), then their map icons.
void LevelObject::loadHighlights(const char* file)
{
    ResStream buffer(file, 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    int count = stream.ReadInt();
    s_highlights = (int*)CustomAlloc(count * sizeof(int),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\World\\LevelObject.cpp", 344, 2);
    for (int i = 0; i < count; ++i) {
        char* sceneName = stream.ReadAndAllocateString();
        s_highlights[i] = SceneNodeManager::getInstance()->findOrCreatePool(sceneName, 6, 0);
        delete[] sceneName;
    }
    count = stream.ReadInt();
    s_highlightsIcons = (int*)CustomAlloc(count * sizeof(int),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\World\\LevelObject.cpp", 353, 2);
    for (int i = 0; i < count; ++i)
        s_highlightsIcons[i] = stream.ReadInt();
    stream.Close();
    buffer.Close();
}

LevelObject::~LevelObject()
{
    Application::GetInstance();
    if (highlightPoolID != 0xff && highlightNode)
        SceneNodeManager::getInstance()->drop(highlightPoolID, highlightNode);
    if (sceneNode) {
        if (s_nodePoolID[objectType] != 0xff) {
            LevelObject::dropSceneNode();
        } else {
            sceneNode->remove();
            dropAllInOne(sceneNode);
        }
    }
    delete[] name;
    name = 0;
    if (physics) {
        delete physics;
        physics = 0;
    }
}

// Retail keeps these globals in one .data block. The verifier places each initialized global by
// itself, so each one names its own section here; the attribute changes no code.
#define OWN_DATA_SECTION(symbol) __attribute__((section(".data." #symbol)))

// Only the first entry is set; setup() fills the tables.
signed char LevelObject::s_type[256] OWN_DATA_SECTION(_ZN11LevelObject6s_typeE) = { -1 };
unsigned char LevelObject::s_nodePoolID[256] OWN_DATA_SECTION(_ZN11LevelObject12s_nodePoolIDE) = { 0xff };
int* LevelObject::s_highlights;
int* LevelObject::s_highlightsIcons;
unsigned char LevelObject::s_nodePoolMinimumSize[256];
