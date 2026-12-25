// LevelObject.cpp: one source for the retail translation unit LevelObject.cpp
// (STT_FILE #2217), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// bodies of the former per-function units (LevelObject.cpp, LevelObjectAccessors.cpp ...
// LevelObjectWithinRange.cpp and the unintegrated misc-2 LevelObject units) on one class
// view. Functions appear in retail address order.
// Not reconstructed here yet: TestRay and the static
// initializer. WarmUp is the empty base default.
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
    vector3d<T> operator*(T scale) const { return vector3d<T>(X * scale, Y * scale, Z * scale); }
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

// Only the two physics-info words read by GetMatID/GetTriID.
struct PhysicsInfo {
    unsigned short materialID;                      // +0x00
    unsigned short triangleID;                      // +0x02
};

class PhysicAttributes {
public:
    ~PhysicAttributes();
    void Init(unsigned short matID, unsigned short triID, const Vector3& position);

    unsigned char unobserved0[0x30];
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
    // +0x28: bits 0-1 frame actions (3 = none), bits 2-5 map icon (15 = none).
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
