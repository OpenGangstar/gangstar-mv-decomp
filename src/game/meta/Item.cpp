// Item.cpp translation unit (retail sources/Game/Gangstar/Item.cpp), merged from
// the per-function units on main and the exact work of the misc-2, legacy-a and
// legacy-b pool workers. Algorithms adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/meta/Item.cpp; MIT notice in
// src/game/world/WCH-LICENSE.txt. Miami fields, slots and branches were verified
// from retail assembly. The LevelObject virtual list matches the retail Item
// vtable slot for slot.
//
// setupSceneNode's reference to s_billboardFactory fixes the .bss anchor layout.
// The file is built without -fdata-sections, as retail was: the file-local
// statics share one section anchor. The definition order follows from the retail
// object: GCC emits the functions in reverse source order, and retail's function
// addresses, jump tables and string pool give that order.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 vector3d.h: consumed vector operations only.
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
// 2. Altered source versions must be plainly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.

extern "C" void* memmove(void*, const void*, __SIZE_TYPE__);
extern "C" int sprintf(char* buffer, const char* format, ...);
extern "C" char* strcat(char* destination, const char* source);
extern "C" long lrand48();

void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int hint);

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d& normalize();
    vector3d& operator*=(T value) { X *= value; Y *= value; Z *= value; return *this; }
    vector3d& operator+=(const vector3d& other) { X += other.X; Y += other.Y; Z += other.Z; return *this; }
    vector3d operator*(T value) const { return vector3d(X * value, Y * value, Z * value); }
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
};
class quaternion;
template<class T> class CMatrix4;
}
namespace io { class IAttributes; class SAttributeReadWriteOptions; }
namespace video { class IVideoDriver; class CMaterial; class CMaterialRenderer; }
namespace res { class String; template <class T> class vector; }
namespace collada {
class CColladaDatabase;
class CRootSceneNode;
class IMesh;
struct SLibraryAnimationClips;
struct SLight;
struct SEffect;
struct SEffectList;
struct SMaterial;
struct SInstanceMaterial;
struct SGeometry;
struct SController;
struct SNode;
struct SCamera;
struct SInstanceModularSkin;
struct SCoronas;
struct SEmitter;
struct SForce;
}
}

namespace boost {
template <class T> class intrusive_ptr;
}

namespace glitch {
namespace collada {
// Glitch Collada factory: the virtual interface in retail vtable order.
// Return types are not observed and are left opaque.
class CColladaFactory {
public:
    virtual ~CColladaFactory();
    virtual void* createAnimator(const CColladaDatabase&, SLibraryAnimationClips*);
    virtual void* createLight(const CColladaDatabase&, SLight*);
    virtual void* getAdditionalEffects(const CColladaDatabase&, SEffect*, SEffectList&);
    virtual void* getEffectName(const CColladaDatabase&, const char*, const char*);
    virtual void* createMaterialRenderer(const CColladaDatabase&, video::IVideoDriver*, SEffect*, CRootSceneNode*);
    virtual void* createMaterialRenderer(const CColladaDatabase&, video::IVideoDriver*, SEffect*, const char*,
                                         const char*, CRootSceneNode*);
    virtual void* createMaterial(const CColladaDatabase&, video::IVideoDriver*, SMaterial*, CRootSceneNode*);
    virtual void* createMaterialVertexAttributeMap(const CColladaDatabase&, SInstanceMaterial*,
                                                   const boost::intrusive_ptr<IMesh>&,
                                                   const boost::intrusive_ptr<video::CMaterial>&, unsigned int, bool);
    virtual void* getVertexBufferConfig(const CColladaDatabase&, SGeometry*);
    virtual void* getIndexBufferConfig(const CColladaDatabase&, SGeometry*);
    virtual bool isSharingMeshBuffers(const CColladaDatabase&, SGeometry*);
    virtual void* createGeometry(const CColladaDatabase&, video::IVideoDriver*, SGeometry*);
    virtual void* createMorph(const CColladaDatabase&, video::IVideoDriver*, SController*, CRootSceneNode*);
    virtual void* createNode(const CColladaDatabase&, SNode*);
    virtual void* createBillboard(const CColladaDatabase&, SNode*);
    virtual void* createCameraNode(const CColladaDatabase&, SCamera*);
    virtual void* createMeshNode(const CColladaDatabase&, const boost::intrusive_ptr<IMesh>&, void*);
    virtual void* createSkinNode(const CColladaDatabase&, const boost::intrusive_ptr<IMesh>&, void*);
    virtual void* createModularSkinNode(const CColladaDatabase&, const boost::intrusive_ptr<IMesh>&, void*);
    virtual void* createScene(const CColladaDatabase&);
    virtual void* createSkin(const CColladaDatabase&, video::IVideoDriver*, SController*, CRootSceneNode*);
    virtual void* createModularSkin(const CColladaDatabase&, SInstanceModularSkin*, CRootSceneNode*);
    virtual void* createCoronas(const CColladaDatabase&, video::IVideoDriver*, SCoronas*, CRootSceneNode*);
    virtual void* createParticleSystem(const CColladaDatabase&, video::IVideoDriver*, SEmitter*,
                                       res::vector<res::String>*, CRootSceneNode*);
    virtual void* createParticleSystemGravityForce(const CColladaDatabase&, SForce*);
    virtual void* createParticleSystemWindForce(const CColladaDatabase&, SForce*);
    virtual void* createParticleSystemDeflectorForce(const CColladaDatabase&, SForce*);
    virtual void* getExternalLightSceneNode(const CColladaDatabase&, const boost::intrusive_ptr<const video::CMaterial>&,
                                            unsigned short, unsigned int, const char*);
    virtual void* getExternalLightSceneNode(const CColladaDatabase&,
                                            const boost::intrusive_ptr<const video::CMaterialRenderer>&,
                                            unsigned short, unsigned int, const char*);
};
}
namespace scene {
class ISceneNodeAnimator;
class ITriangleSelector;

class ITimelineController {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void jumpTo(int time);                  // +0x0c
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void setLoop(bool loop);                // +0x40

    int unknown04;                                  // +0x04
    void (*callback)(ITimelineController* controller, void* data);  // +0x08
    void* callbackData;                             // +0x0c
    int startTime;                                  // +0x10
};

class ISceneNodeAnimator {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual ITimelineController* getTimelineController();  // +0x44
};

struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    ISceneNodeAnimator* value;
};

struct AnimatorList {
    AnimatorListNode* first;
    AnimatorListNode* last;

    const AnimatorListNode* begin() const { return first; }
    const AnimatorListNode* end() const { return (const AnimatorListNode*)this; }
    int size() const
    {
        int n = 0;
        const AnimatorListNode* it = begin();
        const AnimatorListNode* last = end();
        while (it != last) {
            it = it->next;
            ++n;
        }
        return n;
    }
};

class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned);
    virtual void onUpdateTime(unsigned);
    virtual void render(void*);
    virtual unsigned getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool);
    virtual int getID() const;
    virtual void setID(int);
    virtual const char* getUID() const;
    virtual unsigned getScopeID() const;
    virtual void addChild(ISceneNode*);
    virtual bool removeChild(ISceneNode*);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(ISceneNodeAnimator*);
    virtual void removeAnimator(ISceneNodeAnimator*);
    virtual void removeAnimators();
    virtual void addBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimators();
    virtual void* getMaterial(unsigned) const;
    virtual unsigned getMaterialCount() const;
    virtual void notifyMaterialChanged();
    virtual const core::vector3d<float>& getScale() const;
    virtual void setScale(const core::vector3d<float>&);
    virtual const core::quaternion& getRotation() const;
    virtual void setRotation(const core::quaternion&);
    virtual const core::vector3d<float>& getPosition() const;
    virtual void setPosition(const core::vector3d<float>&);
    virtual void* getUserProperty() const;
    virtual const char* getUserPropertyStr() const;
    virtual ITriangleSelector* getTriangleSelector() const;
    virtual void setTriangleSelector(ITriangleSelector*);
    virtual void updateAbsolutePosition(bool);
    const AnimatorList& getAnimators() const;
    ISceneNode* getSceneNodeFromUID(const char* uid);

    unsigned char unobserved4[284 - 4];
    unsigned int updateFlags;               // +284, bit 0: animated
};

class ICameraSceneNode : public ISceneNode {
};
}
}

typedef glitch::core::vector3d<float> ItemVector;
using glitch::scene::ISceneNode;
using glitch::scene::ITimelineController;
using glitch::scene::AnimatorList;

void onDropAnimationFinished(glitch::scene::ITimelineController* controller, void* data);

namespace Structs {
struct Marker {
    unsigned char unobserved0[72];
};
struct Item : Marker {
    int type;                   // +0x48
    int amount;                 // +0x4c
    int count;                  // +0x50
};
}

class CLightFactory {
public:
    static glitch::collada::CColladaFactory* getInstance();
};

class Item;

template <class T> class GameAllocator {
public:
    static T* allocate(unsigned int count, unsigned int& allocated)
    {
        allocated = count;
        return static_cast<T*>(CustomAlloc(count * sizeof(T)));
    }
    static void deallocate(T* pointer) { CustomFree(pointer, 0); }
};

namespace std {
template <class T, class A> class vector;

// STLport vector<bool, GameAllocator<bool> > storage.
template <> class vector<bool, GameAllocator<bool> > {
public:
    struct reference {
        unsigned int* p;
        unsigned int mask;
        operator bool() const { return (*p & mask) != 0; }
    };
    struct iterator {
        unsigned int* p;
        unsigned int offset;
    };

    unsigned int size() const
    {
        return 32 * (finish.p - start.p) + finish.offset - start.offset;
    }
    reference operator[](unsigned int index);

    iterator start;
    iterator finish;
    unsigned int* end_of_storage;
};
}

typedef std::vector<bool, GameAllocator<bool> > BitVector;

class Item;
namespace std {
template <> class vector<Item*, GameAllocator<Item*> >;
}
typedef std::vector<Item*, GameAllocator<Item*> > ItemVectorStorage;

static void itemVectorInsertOverflow(ItemVectorStorage* vector, Item** position, Item* const& value,
                                     unsigned int fillLength, bool atEnd);

// STLport vector<Item*, GameAllocator<Item*> >.
namespace std {
template <> class vector<Item*, GameAllocator<Item*> > {
public:
    vector() : _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    // Declared only: STLport's weak copy is library code. The static initializer
    // takes its address for __cxa_atexit.
    ~vector();

    Item** _M_start;
    Item** _M_finish;
    Item** _M_end_of_storage;

    unsigned int size() const { return _M_finish - _M_start; }
    Item*& operator[](unsigned int index) { return _M_start[index]; }
    void clear()
    {
        if (_M_finish != _M_start)
            _M_finish = _M_start;
    }
    void push_back(Item* const& value)
    {
        if (_M_finish != _M_end_of_storage) {
            *_M_finish = value;
            ++_M_finish;
        } else {
            itemVectorInsertOverflow(this, _M_finish, value, 1, true);
        }
    }
};
}

class SceneNodeManager;
class LevelObject;
class PhysicAttributes;

// Sector list slot 3 updates an object's sector membership.
class ObjectSector {
public:
    virtual void unobservedSlot00();
    virtual void unobservedSlot04();
    virtual void unobservedSlot08();
    virtual void update(LevelObject* object);
};

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void* setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual ItemVector getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual ItemVector GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual ItemVector GetRight() const;
    virtual ItemVector GetFront() const;
    virtual void SetPosition(const ItemVector&);
    virtual void SetRotation(const ItemVector&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual ItemVector getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);

    static signed char s_type[];

    int GetMetatype();
    int getMapIcon() const;
    static unsigned char s_nodePoolID[256];
    static unsigned char s_nodePoolMinimumSize[256];

    enum {
        FLAG_VISIBLE = 0x2,
        FLAG_COLLECTED = 0x200
    };

    unsigned short flags;                   // +0x04
    unsigned short unobserved06;
    unsigned char unobserved08[0x10 - 0x08];
    ISceneNode* sceneNode;                  // +0x10
    unsigned char unobserved14[0x18 - 0x14];
    PhysicAttributes* physics;              // +0x18
    char* name;                             // +0x1c
    ObjectSector* sector;                   // +0x20
    unsigned char objectType;               // +0x24
    unsigned char unobserved25[0x2c - 0x25];
};

class Transformation : public LevelObject {
public:
    Transformation();
    virtual ~Transformation();
    virtual ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual ItemVector GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual ItemVector GetRight() const;
    virtual ItemVector GetFront() const;
    virtual void SetPosition(const ItemVector&);
    virtual void SetRotation(const ItemVector&);
    virtual void SetRotation(const glitch::core::quaternion&);
    void Load(const Structs::Marker& data, glitch::collada::CColladaFactory* factory);

protected:
    ItemVector localPosition;               // +0x2c
    float localRotation[4];                 // +0x38
    unsigned short materialID;              // +0x48
    unsigned short triangleID;              // +0x4a
};

class Character : public LevelObject {
};

// Player's primary base. Only the consumed slots are named.
class IMapTrackable {
public:
    virtual int getMarkerType() = 0;
    virtual void slot1();  virtual void slot2();  virtual void slot3();  virtual void slot4();
    virtual void slot5();  virtual void slot6();  virtual void slot7();  virtual void slot8();
    virtual void slot9();  virtual void slot10(); virtual void slot11(); virtual void slot12();
    virtual void slot13(); virtual void slot14(); virtual void slot15(); virtual void slot16();
    virtual void slot17();
    virtual class Weapon* getCurrentWeapon();           // vtable +0x48
    virtual void slot19(); virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual void slot23(); virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27(); virtual void slot28();
    virtual void selectWeapon(int weapon);              // vtable +0x74
    virtual void slot30(); virtual void slot31(); virtual void slot32(); virtual void slot33();
    virtual void slot34(); virtual void slot35();
    virtual class WeaponInfos* getWeaponInfos();        // vtable +0x90
};

class Player : public IMapTrackable, public Character {
public:
    static Player* s_player;
    static int s_collectibleTimer;
    void addCash(int amount, int duration);
    void addArmor(int amount);
    void addHealth(int amount);
};

struct PlayerArmor {
    unsigned char unobserved0[0x580];
    int armor;                  // +0x580
};

class Weapon {
public:
    int getWeaponType() const;
};

class WeaponManager {
public:
    static WeaponManager* s_weaponManager;
    int getAmmo(int weapon, WeaponInfos& infos);
    void setAmmo(int weapon, int ammo, WeaponInfos& infos);
    int unlockWeapon(int weapon, WeaponInfos& infos, bool notify);
    Weapon* getWeaponInList(int weapon, WeaponInfos& infos);
    bool isWeaponUsable(Character& character, Weapon* weapon);
    bool isBetterThan(int weapon, int other);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void pokeWeaponSelector();
    static void displayOnMinimap(LevelObject* object, bool show, bool force);
};

class AchievementManager {
public:
    static AchievementManager* s_achievementManager;
    void recordDroppedCash(int amount);
    void recordArmor(const Item& item);
    void recordHealthPack(const Item& item);
    void recordCarCollectible(const Item& item);
    void recordBoatCollectible(const Item& item);
    void recordBadgesEscaped(int amount);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void forceWantedLevel(int level);

    int unknown0;
    int level;                  // +0x04
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const ItemVector* position, bool loop, int channel);
};

class StringManager {
public:
    const char* getString(int id) const;
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;   // +0x179e0
};

class MenuManager {
public:
    enum eText { TEXT_COLLECTIBLE = 19 };
    static MenuManager* getInstance();
    void setText(eText text, const char* value, int* parameters);
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char* GetDefaultFilename();
    void SampleAndSave(const char* filename);

    static BitVector s_carCollectibleSwitch;
    static BitVector s_boatCollectibleSwitch;

private:
    void* storage[2];
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;

    virtual void unobservedSlot00();
    virtual void unobservedSlot04();
    virtual void unobservedSlot08();
    virtual void remove(LevelObject* object);   // vtable +0xc

    LevelObject* CreateGameObjectFromMetatype(int metatype);
    void AddGameObjectOfType(int type);
    void Add(LevelObject* object, int list);
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    bool manage(int poolID, LevelObject* owner, int category);
    ISceneNode* grab(int pool, LevelObject* owner, int id, void*** parameters);
    void drop(int pool, ISceneNode* node);
    int findOrCreatePool(const char* asset, int minimumSize, glitch::collada::CColladaFactory* factory);
};

class CameraManager {
public:
    static CameraManager* getInstance();

    glitch::scene::ICameraSceneNode* getCamera() const { return cameraNode; }

private:
    glitch::scene::ICameraSceneNode* cameraNode;
};

struct ItemSceneParameters {
    ISceneNode* node;
    int pool;
};

// setupSceneNode is the key function: the Item vtable is emitted here.
class Item : public Transformation {
public:
    enum {
        TYPE_HIDDEN_ON_MAP = 5,
        CallbackMetatype = 0x21
    };

    Item();
    virtual void* setupSceneNode(int, ISceneNode*, int, void**);
    virtual ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual ~Item();
    virtual void WarmUp();
    virtual void SetPosition(const ItemVector& value);
    virtual void Update(int elapsed);
    virtual void debug(glitch::video::IVideoDriver* driver);

    static void resetAchievementCounters();
    static void drop(int metatype, ItemVector position, int count, bool scatter);
    static void place(int type, ItemVector position);
    static void removeAllPlacedItems();
    void unlock();
    bool unlocked() const;
    int getId() const;
    void animate(bool start, bool loop, bool drop);
    void addWeapon(int weapon);
    void addAmmo(int weapon, int count);
    void add();
    bool isUsable();
    void playPickupSound();
    void displayCounter();
    void hide();
    void pickup();
    void lock();
    void show();
    void Load(const Structs::Item& data);

    static int s_numHealthCrate;
    static int s_numCarCollectible;
    static int s_numBoatCollectible;
    static int s_numArmorVest;
    static ItemVectorStorage s_placedItems;
    static ItemVectorStorage s_carCollectibles;
    static ItemVectorStorage s_boatCollectibles;

    ISceneNode* billboard;          // +0x4c
    int itemType;                   // +0x50
    unsigned int unlockDelay;       // +0x54
    unsigned int unlockTimer;       // +0x58
    ISceneNode* attachedNode;       // +0x5c
    short amount;                   // +0x60
    short billboardPool;            // +0x62
    unsigned char collected;        // +0x64
    int id;                         // +0x68
};

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

inline void* operator new(unsigned int size, const char* source, int line, int category)
{
    return CustomAlloc(size, source, line, category);
}

// CustomBillboardSceneNode.h
#define CUSTOM_BILLBOARD_SCENE_NODE_HEADER \
    "..\\..\\..\\project_vs2008/..\\sources/Game/GLitchExtensions/CustomBillboardSceneNode.h"

class CustomBillboardSceneNode {
public:
    CustomBillboardSceneNode(const glitch::collada::CColladaDatabase& database, glitch::collada::SNode* node);

private:
    unsigned char storage[472];
};

// Header-inline factory: its vtable, destructors and createScene are weak
// copies emitted for the file-local instance below.
class CGameBillboardFactory : public glitch::collada::CColladaFactory {
public:
    virtual ~CGameBillboardFactory() {}
    virtual void* createScene(const glitch::collada::CColladaDatabase& database)
    {
        return new (CUSTOM_BILLBOARD_SCENE_NODE_HEADER, 48, 1) CustomBillboardSceneNode(database, 0);
    }
};

namespace glitch {
namespace ps {
// Particle-system header constant.
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

static CGameBillboardFactory s_billboardFactory;

int Item::s_numHealthCrate;
int Item::s_numCarCollectible;
int Item::s_numBoatCollectible;
int Item::s_numArmorVest;
ItemVectorStorage Item::s_placedItems;
ItemVectorStorage Item::s_carCollectibles;
ItemVectorStorage Item::s_boatCollectibles;

static inline void* copyTrivial(const void* first, const void* last, void* result)
{
    unsigned int bytes = static_cast<const char*>(last) - static_cast<const char*>(first);
    if (__builtin_expect(bytes != 0, 0))
        return static_cast<char*>(memmove(result, first, bytes)) + bytes;
    return result;
}

template <class T> inline const T& maxOf(const T& a, const T& b)
{
    return a < b ? b : a;
}

// STLport vector<Item*, GameAllocator<Item*> >::_M_insert_overflow for trivially
// copyable elements. Every caller appends one element at the end, so GCC
// specialises it into a local IPA clone, as retail does.
static void itemVectorInsertOverflow(ItemVectorStorage* vector, Item** position, Item* const& value,
                                     unsigned int fillLength, bool atEnd)
{
    const unsigned int oldSize = vector->size();
    unsigned int length = oldSize + maxOf(oldSize, fillLength);
    Item** newStart = GameAllocator<Item*>::allocate(length, length);
    Item** newFinish = static_cast<Item**>(copyTrivial(vector->_M_start, position, newStart));
    for (unsigned int n = fillLength; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = static_cast<Item**>(copyTrivial(position, vector->_M_finish, newFinish));
    GameAllocator<Item*>::deallocate(vector->_M_start);
    vector->_M_start = newStart;
    vector->_M_finish = newFinish;
    vector->_M_end_of_storage = newStart + length;
}

void Item::Load(const Structs::Item& data)
{
    Transformation::Load(data, CLightFactory::getInstance());
    itemType = data.type;
    unlockDelay = data.count;
    amount = data.amount;
    if (itemType == 5 && WantedLevelManager::getInstance()->level == 0) {
        lock();
        unlockTimer = unlockDelay - 1;
    } else {
        unlock();
    }
    delete[] name;
    name = 0;
    switch (itemType) {
    case 1:
        id = s_numArmorVest;
        ++s_numArmorVest;
        break;
    case 2:
        id = s_numHealthCrate;
        ++s_numHealthCrate;
        break;
    case 3: {
        unsigned int car = s_numCarCollectible;
        id = car;
        if (car < SaveGame::s_carCollectibleSwitch.size() && SaveGame::s_carCollectibleSwitch[car]) {
            lock();
            collected = 1;
        }
        ++s_numCarCollectible;
        s_carCollectibles.push_back(this);
        break;
    }
    case 4: {
        unsigned int boat = s_numBoatCollectible;
        id = boat;
        if (boat < SaveGame::s_boatCollectibleSwitch.size() && SaveGame::s_boatCollectibleSwitch[boat]) {
            lock();
            collected = 1;
        }
        ++s_numBoatCollectible;
        s_boatCollectibles.push_back(this);
        break;
    }
    }
}

void Item::place(int type, ItemVector position)
{
    int metatype;
    switch (type) {
    case 0: metatype = 32; break;
    case 1: metatype = 7; break;
    case 2: metatype = 127; break;
    case 3: metatype = 28; break;
    case 4: metatype = 23; break;
    case 5: metatype = 175; break;
    case 6: metatype = 13; break;
    case 7: metatype = 11; break;
    case 8: metatype = 1; break;
    case 9: metatype = 95; break;
    case 10: metatype = 125; break;
    case 11: metatype = 160; break;
    case 12: metatype = 195; break;
    case 13: metatype = 246; break;
    case 14: metatype = 177; break;
    case 15: metatype = 198; break;
    case 16: metatype = 243; break;
    default: metatype = -1; break;
    }
    if (metatype == -1)
        return;
    Item* item = static_cast<Item*>(GameObjectManager::s_gom->CreateGameObjectFromMetatype(metatype));
    GameObjectManager::s_gom->AddGameObjectOfType(s_type[item->objectType]);
    item->SetPosition(position);
    item->flags |= 1;
    GameObjectManager::s_gom->Add(item, 1);
    item->unlock();
    s_placedItems.push_back(item);
}

void onDropAnimationFinished(glitch::scene::ITimelineController*, void* data)
{
    Item* item = static_cast<Item*>(data);
    Item::drop(33, item->GetPosition(), item->amount, false);
    item->lock();
}

void Item::drop(int metatype, glitch::core::vector3d<float> position, int count, bool scatter)
{
    switch (metatype) {
    case 0:
        metatype = 1;
        break;
    case 10:
        metatype = 11;
        break;
    case 32:
        if (count)
            metatype = 33;
        break;
    case 33:
        metatype = 32;
        break;
    case 77:
        metatype = 246;
        break;
    case 94:
        metatype = 95;
        break;
    case 124:
        metatype = 125;
        break;
    case 159:
        metatype = 160;
        break;
    case 176:
        metatype = 177;
        break;
    case 194:
        metatype = 195;
        break;
    case 197:
        metatype = 198;
        break;
    case 245:
        metatype = 246;
        break;
    case 12:
        metatype = 13;
        break;
    case 76:
        metatype = 13;
        break;
    }

    LevelObject* object = GameObjectManager::s_gom->CreateGameObjectFromMetatype(metatype);
    GameObjectManager::s_gom->AddGameObjectOfType(LevelObject::s_type[object->objectType]);
    if (scatter) {
        glitch::core::vector3d<float> offset(0.0f, 0.0f, 0.0f);
        offset.X = static_cast<float>(lrand48() % 201 - 100) * 0.01f;
        offset.Y = static_cast<float>(lrand48() % 201 - 100) * 0.01f;
        offset.normalize();
        offset *= 30.0f;
        offset += position;
        offset.Z += 75.0f;
        object->SetPosition(offset);
    } else {
        object->SetPosition(position);
    }
    if (count)
        static_cast<Item*>(object)->amount = count;
    object->flags |= 0x201;
    GameObjectManager::s_gom->Add(object, 1);
    static_cast<Item*>(object)->unlock();
    object->OnSpawn();
}

Item::Item()
{
    billboard = 0;
    itemType = -1;
    unlockDelay = 0;
    unlockTimer = static_cast<unsigned int>(-1);
    attachedNode = 0;
    amount = 0;
    billboardPool = -1;
    collected = 0;
    id = -1;
}

Item::~Item()
{
    Item::dropSceneNode();
}

glitch::scene::ISceneNode* Item::grabSceneNode(int, void***)
{
    void** parameters = 0;
    Transformation::grabSceneNode(2, &parameters);
    glitch::scene::ISceneNode* root = sceneNode;
    const ItemSceneParameters& values = *reinterpret_cast<ItemSceneParameters*>(parameters);
    billboardPool = values.pool;
    attachedNode = values.node;
    billboard = SceneNodeManager::getInstance()->grab(billboardPool, 0, 0, 0);
    const bool loop = attachedNode != 0;
    animate(true, loop, GetMetatype() == CallbackMetatype);
    if (attachedNode) {
        billboard->setScale(attachedNode->getScale());
        billboard->setPosition(root->getPosition() + attachedNode->getPosition());
        billboard->updateAbsolutePosition(false);
    }
    return root;
}

void Item::dropSceneNode()
{
    Transformation::dropSceneNode();
    attachedNode = 0;
    if (billboard) {
        SceneNodeManager::getInstance()->drop(billboardPool, billboard);
        billboard->setVisible(false);
        billboard = 0;
    }
}

void* Item::setupSceneNode(int id, ISceneNode* node, int count, void** parameters)
{
    void* cleanup = LevelObject::setupSceneNode(id, node, count, parameters);
    ItemSceneParameters& values = *reinterpret_cast<ItemSceneParameters*>(parameters);
    values.node = node->getSceneNodeFromUID("collectible_glow_dummy-node");
    if (!values.node) {
        values.node = node->getSceneNodeFromUID("badge_glow_dummy-node");
        values.pool = SceneNodeManager::getInstance()->findOrCreatePool(
            "./sfx_glow_badge.bdae", s_nodePoolMinimumSize[objectType], &s_billboardFactory);
    } else {
        values.pool = SceneNodeManager::getInstance()->findOrCreatePool(
            "./sfx_glow_collectible.bdae", s_nodePoolMinimumSize[objectType] * 2, &s_billboardFactory);
    }
    return cleanup;
}

void Item::removeAllPlacedItems()
{
    for (int i = 0; i < s_placedItems.size(); i++) {
        s_placedItems[i]->dropSceneNode();
        GameObjectManager::s_gom->remove(s_placedItems[i]);
    }
    s_placedItems.clear();
}

void Item::WarmUp()
{
    LevelObject::WarmUp();
    if (s_nodePoolID[objectType] != 0xff) {
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        manager->manage(s_nodePoolID[objectType], this, 2);
    }
}

void Item::SetPosition(const ItemVector& value)
{
    LevelObject::SetPosition(value);
    Transformation::SetPosition(value);
}

void Item::Update(int elapsed)
{
    if (sceneNode && (sceneNode->updateFlags & 1))
        LevelObject::Update(elapsed);

    if (unlocked()) {
        if (itemType == 5 && WantedLevelManager::getInstance()->level == 0) {
            lock();
            unlockTimer = unlockDelay - 1;
            return;
        }

        const ItemVector itemPosition = GetPosition();
        const float distanceSquared = itemPosition.getDistanceFromSQ(
            CameraManager::getInstance()->getCamera()->getPosition());
        if ((flags & 2) == 0) {
            if (__builtin_expect(distanceSquared <= 25000000.0f, 1))
                show();
        } else if (distanceSquared > 25000000.0f) {
            hide();
        }
    } else if (itemType != 5 || WantedLevelManager::getInstance()->level != 0) {
        unlockTimer += elapsed;
        if (unlockTimer >= unlockDelay && unlockDelay != 0)
            unlock();
    }
}

void Item::show()
{
    grabSceneNode(0, 0);
    flags |= FLAG_VISIBLE;
    billboard->setVisible(true);
    if (getMapIcon() != -1 && itemType != TYPE_HIDDEN_ON_MAP)
        CHudManager::displayOnMinimap(this, true, true);
    sector->update(this);
    GameObjectManager::s_gom->Add(this, 0);
}

void Item::pickup()
{
    if (unlocked() && isUsable()) {
        add();
        playPickupSound();
        lock();
        displayCounter();
    }
}

void Item::lock()
{
    unsigned short state = flags;
    if (state & FLAG_COLLECTED) {
        dropSceneNode();
        GameObjectManager::s_gom->remove(this);
        return;
    }
    if (state & FLAG_VISIBLE)
        hide();
    unlockTimer = 0;
}

void Item::hide()
{
    dropSceneNode();
    flags &= ~FLAG_VISIBLE;
    if (getMapIcon() != -1 && itemType != TYPE_HIDDEN_ON_MAP)
        CHudManager::displayOnMinimap(this, false, true);
    sector->update(this);
    GameObjectManager::s_gom->Add(this, 1);
}

#define ITEM_COUNTER_FORMAT "%d/%d "

static inline int countCollected(const ItemVectorStorage& items)
{
    int count = 0;
    for (Item** it = items._M_start; it != items._M_finish; ++it)
        count += (*it)->collected != 0;
    return count;
}

void Item::displayCounter()
{
    char text[64];
    if (GetMetatype() == 28) {
        collected = 1;
        int count = countCollected(s_carCollectibles);
        sprintf(text, ITEM_COUNTER_FORMAT, count, 10);
        strcat(text, Application::GetInstance()->GetStringManager()->getString(12608));
        MenuManager::getInstance()->setText(MenuManager::TEXT_COLLECTIBLE, text, 0);
        Player::s_collectibleTimer = 1000;
    }
    if (GetMetatype() == 23) {
        collected = 1;
        int count = countCollected(s_boatCollectibles);
        sprintf(text, ITEM_COUNTER_FORMAT, count, 10);
        strcat(text, Application::GetInstance()->GetStringManager()->getString(12606));
        MenuManager::getInstance()->setText(MenuManager::TEXT_COLLECTIBLE, text, 0);
        Player::s_collectibleTimer = 1000;
    }
    SaveGame save;
    save.SampleAndSave(SaveGame::GetDefaultFilename());
}

void Item::playPickupSound()
{
    switch (itemType) {
    case 0:
        SoundManager::getInstance()->fireAndForget(261, 0, false, 0);
        break;
    case 1:
        SoundManager::getInstance()->fireAndForget(264, 0, false, 0);
        break;
    case 5:
        SoundManager::getInstance()->fireAndForget(263, 0, false, 0);
        break;
    case 6: case 7: case 8: case 9: case 10: case 11: case 12: case 13:
    case 14: case 15:
        SoundManager::getInstance()->fireAndForget(265, 0, false, 0);
        break;
    case 2: case 3: case 4:
        SoundManager::getInstance()->fireAndForget(262, 0, false, 0);
        break;
    }
}

// The hint on the armor check changes no instruction. It makes GCC emit isUsable
// after add, which is the retail order of their two jump tables in .rodata.
bool Item::isUsable()
{
    int value = 0;
    switch (itemType) {
    case 0: case 3: case 4: case 6: case 7: case 8: case 9: case 10:
    case 11: case 12: case 13: case 14: case 15:
        value = 1;
        break;
    case 1:
        value = __builtin_expect(reinterpret_cast<PlayerArmor*>(Player::s_player)->armor < 200, 1);
        break;
    case 2:
        value = Player::s_player->getHealth() < Player::s_player->getMaxHealth();
        break;
    case 5:
        value = WantedLevelManager::getInstance()->level != 0;
        break;
    }
    return value;
}

void Item::add()
{
    switch (itemType) {
    case 0:
        Player::s_player->addCash(amount, 3000);
        AchievementManager::s_achievementManager->recordDroppedCash(amount);
        break;
    case 1:
        Player::s_player->addArmor(amount);
        AchievementManager::s_achievementManager->recordArmor(*this);
        break;
    case 2:
        Player::s_player->addHealth(amount);
        AchievementManager::s_achievementManager->recordHealthPack(*this);
        break;
    case 3:
        AchievementManager::s_achievementManager->recordCarCollectible(*this);
        break;
    case 4:
        AchievementManager::s_achievementManager->recordBoatCollectible(*this);
        break;
    case 5:
        WantedLevelManager::getInstance()->forceWantedLevel(WantedLevelManager::getInstance()->level - amount);
        AchievementManager::s_achievementManager->recordBadgesEscaped(amount);
        break;
    case 6:
        addWeapon(3);
        addAmmo(0, amount);
        break;
    case 7:
        addWeapon(2);
        addAmmo(-1, amount);
        break;
    case 8:
        addWeapon(9);
        addAmmo(1, amount);
        break;
    case 9:
        addWeapon(10);
        addAmmo(1, amount);
        break;
    case 10:
        addWeapon(12);
        addAmmo(6, amount);
        break;
    case 11:
        addWeapon(13);
        addAmmo(7, amount);
        break;
    case 12:
        addWeapon(6);
        addAmmo(3, amount);
        break;
    case 13:
        addWeapon(7);
        addAmmo(4, amount);
        break;
    case 14:
        addWeapon(11);
        addAmmo(5, amount);
        break;
    case 15:
        addWeapon(14);
        addAmmo(8, amount);
        break;
    }
}

void Item::addAmmo(int weapon, int count)
{
    WeaponManager* weaponManager = WeaponManager::s_weaponManager;
    int ammo = weaponManager->getAmmo(weapon, *Player::s_player->getWeaponInfos());
    weaponManager->setAmmo(weapon, ammo + count, *Player::s_player->getWeaponInfos());
}

void Item::addWeapon(int weapon)
{
    WeaponManager* weaponManager = WeaponManager::s_weaponManager;
    Player* player = Player::s_player;
    int unlocked = weaponManager->unlockWeapon(weapon, *player->getWeaponInfos(), true);
    Weapon* listed = weaponManager->getWeaponInList(unlocked, *player->getWeaponInfos());
    if (weaponManager->isWeaponUsable(*player, listed)) {
        if (weaponManager->isBetterThan(unlocked, player->getCurrentWeapon()->getWeaponType())) {
            CHudManager::s_hudManager->pokeWeaponSelector();
            player->selectWeapon(unlocked);
        }
    }
}

void Item::animate(bool start, bool loop, bool drop)
{
    ISceneNode* node = sceneNode;
    if (start && node) {
        const AnimatorList& animators = node->getAnimators();
        if (animators.size()) {
            ITimelineController* controller = animators.begin()->value->getTimelineController();
            if (controller) {
                if (drop) {
                    controller->setLoop(false);
                    controller->callbackData = this;
                    controller->callback = onDropAnimationFinished;
                } else {
                    controller->setLoop(loop);
                }
                controller->jumpTo(controller->startTime);
            }
        }
    }
}

void Item::resetAchievementCounters()
{
    s_numHealthCrate = 0;
    s_numCarCollectible = 0;
    s_numBoatCollectible = 0;
    s_numArmorVest = 0;
}

void Item::debug(glitch::video::IVideoDriver*)
{
}

void Item::unlock()
{
    unlockTimer = unlockDelay;
}

bool Item::unlocked() const
{
    return unlockTimer >= unlockDelay && unlockDelay != 0;
}

int Item::getId() const
{
    return id;
}
