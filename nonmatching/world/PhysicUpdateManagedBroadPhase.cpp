// Inactive research source; no credit. See PhysicUpdateManagedBroadPhase.md.
// First the additions to the class views of src/game/world/PhysicAttributes.cpp (they include
// those of ContactFilterShouldCollide.cpp), then the function. managedPairs() is in that file.

// In `class CBatchMesh`, after: struct SSegment;
    core::vector3d<float> getSegmentCenter(void* segment) const;

// In `class ISceneNode`, after: public:
    ISceneNode* getParent() const;

// In `template <class T, class A> class vector`, after: ~vector();
    size_t size() const { return finish - start; }
    T& operator[](size_t i) { return start[i]; }

// In `struct PhysicsBodyData`, replacing: unsigned char unknown4[24 - 4];
    float bottom;                   // +4, -999999 without a lower limit
    float top;                      // +8, 999999 without an upper limit
    unsigned char unknown12[24 - 12];

// At file scope
class b2Shape;


// In `class b2Body`, after: void* GetUserData() const { return userData; }
    b2Shape* GetShapeList() const { return shapeList; }

// In `class b2Body`, replacing: unsigned char unknown28[144 - 28];
    unsigned char unknown28[100 - 28];
    b2Shape* shapeList;             // +0x64
    unsigned char unknown104[144 - 104];

// At file scope
struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};


// In `class b2Shape`, replacing: virtual void v0();
    virtual bool TestPoint(const b2XForm& xf, const b2Vec2& p) const;

// In `class b2Shape`, replacing: unsigned char unknown16[24];
    unsigned char unknown16[18];
    b2FilterData filter;            // +0x22

// In `class b2World`, after: void SetContinuousPhysics(bool flag) { m_continuousPhysics = flag; }
    void Refilter(b2Shape* shape);

// In `class LevelObject`, replacing: virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v28(); virtual void v29(); virtual void v30();
    virtual b2Body* getBody();                      // +0x7c

// In `class LevelObject`, replacing: unsigned char unknown1c[0x2a4 - 0x1c];
    unsigned char unknown1c[0x24 - 0x1c];
    unsigned char objectType;       // +0x24
    unsigned char unknown25[0x34 - 0x25];
    LevelObject* carrier;           // +0x34
    unsigned char unknown38[0x2a4 - 0x38];

// In `class LevelObject`, after: int sensorContactCount;         // +0x2a4 (vehicles)

    static const signed char s_type[];

// At file scope
class Vehicle;

// Partial view of the character members the contact filter reads.
class Character : public LevelObject {
public:
    virtual void v40(); virtual void v41(); virtual void v42(); virtual void v43();
    virtual void v44(); virtual void v45(); virtual void v46(); virtual void v47();
    virtual void v48(); virtual void v49(); virtual void v50(); virtual void v51();
    virtual void v52(); virtual void v53(); virtual void v54(); virtual void v55();
    virtual void v56(); virtual void v57(); virtual void v58(); virtual void v59();
    virtual void v60(); virtual void v61(); virtual void v62(); virtual void v63();
    virtual void v64(); virtual void v65(); virtual void v66();
    virtual LevelObject* getVehicle();  // +0x10c
    bool isInWater() const;
    bool isInAVehicle() const;
    unsigned char unknown680[0x455 - 0x2a8];
    bool unknown1109;               // +0x455
    bool enterFlags[5];             // +0x456
    unsigned char unknown1115;
    bool ignoresContacts;           // +0x45c
    unsigned char unknown1117[0x4bc - 0x45d];
    Vehicle* m_roofVehicle;         // +0x4bc
    unsigned char unknown1216[0x584 - 0x4c0];
    int stateFlags;                 // +0x584
    unsigned char unknown1416[0x6f1 - 0x588];
    bool usesEnterFlags;            // +0x6f1
};

class PlayerBase {
public:
    virtual void trackable();
};

class Player : public PlayerBase, public Character {
public:
    static Player* s_player;
};


// In `class GameObjectManager`, after: public:
    static bool isProjectile(const LevelObject* object);

// At file scope
class BatchSceneNode {
public:
    const glitch::scene::CBatchMesh* batchMesh() const { return reinterpret_cast<const glitch::scene::CBatchMesh*>(mesh); }
    unsigned char unknown0[300];
    BatchMesh* mesh;                // +0x12c
};


// In `class GS3DStuff`, after: public:
    static BatchSceneNode* s_batchSceneNode;
    static std::vector<Vehicle*, GameAllocator<Vehicle*> > s_vehicles;

// In `class ManagedBroadPhasePair`, replacing: private:
    bool isIntersectingZ();
    float getGroundHeight(const vector3df& position);

// At file scope
struct Wheel {
    unsigned char unknown0[12];
    vector3df position;             // +12
};

class VehicleNode {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
    virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37(); virtual void v38(); virtual void v39();
    virtual void v40();
    virtual void setPosition(const vector3df& position);       // +0xa4
    virtual void v42(); virtual void v43(); virtual void v44(); virtual void v45();
    virtual void updateAbsolutePosition(bool recursive);        // +0xb8
};


// In `class Vehicle`, replacing: unsigned char pad[0x344];
    bool isOnWater() const;
    Wheel* getWheel(int index);
    unsigned char pad[0x10];
    VehicleNode* m_node;            // +0x10
    unsigned char pad14[0x84 - 0x14];
    int m_wheelCount;               // +0x84
    unsigned char pad88[0x24c - 0x88];
    float m_wheelOffset;            // +0x24c
    unsigned char pad250[0x280 - 0x250];
    void* m_driver;                 // +0x280
    unsigned char pad284[0x344 - 0x284];

// In `class Vehicle`, after: CollisionMesh m_collisionMesh;  // +0x348
    unsigned char pad384[0x458 - 0x384];
    float m_roofHeight;             // +0x458

// At file scope
namespace std {
template <class T> struct _Nonconst_traits {};
template <class T> struct _Const_traits {};
}
namespace stlp_priv {
struct _List_node_base {
    _List_node_base* next;
    _List_node_base* prev;
};
template <class T> struct _List_node : public _List_node_base {
    T data;
};
template <class T, class Traits> struct _List_iterator {
    typedef _List_iterator<T, std::_Nonconst_traits<T> > iterator;
    typedef _List_iterator<T, std::_Const_traits<T> > const_iterator;
    _List_iterator(_List_node_base* n) : node(n) {}
    _List_iterator(const iterator& other) : node(other.node) {}
    T& operator*() const { return static_cast<_List_node<T>*>(node)->data; }
    T* operator->() const { return &(operator*()); }
    _List_iterator& operator++() { node = node->next; return *this; }
    bool operator!=(const_iterator other) const { return node != other.node; }
    _List_node_base* node;
};
}
namespace std {
// STLport list; the sentinel node is its first member.
template <class T, class A> class list {
public:
    typedef stlp_priv::_List_iterator<T, _Nonconst_traits<T> > iterator;
    iterator begin() { return iterator(head.next); }
    iterator end() { return iterator(&head); }
    iterator insert(iterator position, const T& value);
    iterator erase(iterator position)
    {
        stlp_priv::_List_node_base* next = position.node->next;
        stlp_priv::_List_node_base* prev = position.node->prev;
        stlp_priv::_List_node<T>* node = static_cast<stlp_priv::_List_node<T>*>(position.node);
        prev->next = next;
        next->prev = prev;
        if (node)
            node->data.~T();
        CustomFree(node, 0);
        return iterator(next);
    }
    void push_back(const T& value) { insert(end(), value); }
private:
    stlp_priv::_List_node_base head;
};
}
typedef std::list<ManagedBroadPhasePair, GameAllocator<ManagedBroadPhasePair> > BroadPhasePairs;

namespace glitch {
namespace core {
namespace detail {
template <class T> class CMatrix4Base {
public:
    void mult34(const CMatrix4Base<T>& other, CMatrix4Base<T>& out) const;
    T M[16];
};
}
// The full matrix with its identity flag.
class Matrix4 : public detail::CMatrix4Base<float> {
public:
    Matrix4()
    {
        __builtin_memset(M, 0, sizeof(M));
        M[0] = 1.0f;
        M[5] = 1.0f;
        M[10] = 1.0f;
        M[15] = 1.0f;
        identity = true;
    }
    bool identity;
};
}
}

namespace glitch { namespace scene {
class CollisionNodeBase;
} }
class CollisionNode {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13();
    virtual const glitch::core::Matrix4& getAbsoluteTransformation();   // +0x38
    virtual void v15();
    virtual const glitch::core::Matrix4& getRelativeTransformation();   // +0x40
};


// In `class PhysicAttributes`, after: static void LoadArrays(const char* path);
    static void UpdateManagedBroadPhase();

// The segment a static shape was made from, or null.
static inline SSegmentExt* segmentOf(b2Shape* shape)
{
    const int index = static_cast<PhysicsBodyData*>(shape->GetBody()->GetUserData())->segmentIndex;
    return index != -1 ? GS3DStuff::s_batchSceneNode->mesh->getExt(index) : 0;
}

// Walks the managed pairs of a moving object and a static polygon: drops the pairs that no
// longer overlap, updates the height limits of the object and of each wheel, puts vehicles on
// their wheels, refilters pairs whose height overlap changed, moves the collision meshes and
// finds the car roof below the player.
void PhysicAttributes::UpdateManagedBroadPhase()
{
    for (BroadPhasePairs::iterator it = managedPairs()->begin(); it != managedPairs()->end();) {
        ManagedBroadPhasePair& pair = *it;
        pair.updateAABB();
        if (!pair.isIntersecting2D()) {
            it = managedPairs()->erase(it);
            continue;
        }
        Box2DUserInfo* heights = static_cast<Box2DUserInfo*>(pair.shapeA->GetBody()->GetUserData());
        PhysicsBodyData* info = static_cast<PhysicsBodyData*>(pair.shapeB->GetBody()->GetUserData());
        SSegmentExt* segment = segmentOf(pair.shapeA);
        if (!pair.flagB && (!segment || segment->type != 10)) {
            const float distance = pair.PointCollisionDistance(info->owner->getPosition());
            const float margin = GameObjectManager::isVehicle(info->owner) ? 30.0f : 40.0f;
            if (pair.flagC && pair.boxA.MaxEdge.Z > info->owner->physics->m_minHeight
                && info->owner->getPosition().Z - distance > info->owner->physics->m_minHeight
                && (pair.boxA.MaxEdge.Z - margin < pair.boxB.MinEdge.Z || distance >= 0.0f)) {
                info->owner->physics->m_minHeight = info->owner->getPosition().Z;
                info->owner->physics->m_up = pair.GetStaticCollisionNormal();
            } else if (!pair.flagC && pair.boxA.MinEdge.Z < info->owner->physics->m_maxHeight
                && info->owner->getPosition().Z - distance < info->owner->physics->m_maxHeight
                && (margin + pair.boxA.MinEdge.Z > pair.boxB.MaxEdge.Z
                    || distance + (pair.boxB.MaxEdge.Z - pair.boxB.MinEdge.Z) - margin <= 0.0f)) {
                info->owner->physics->m_maxHeight = info->owner->getPosition().Z - distance;
            }
        }
        const int count = info->owner->physics->GetPhysicInfoCount();
        vector3df point(0.0f, 0.0f, 0.0f);
        for (int i = 0; i < count; ++i) {
            if (i == 0)
                point = info->owner->getPosition() * 0.01f;
            else
                point = reinterpret_cast<Vehicle*>(info->owner)->getWheel(i - 1)->position * 0.01f;
            PhysicInfo* infos = info->owner->physics->m_infos;
            if (!pair.shapeA->TestPoint(pair.shapeA->GetBody()->GetXForm(), b2Vec2(point.X, point.Y)))
                continue;
            if (!(segment && segment->type == 10)) {
                const float height = pair.flagB ? pair.boxA.MaxEdge.Z : pair.getGroundHeight(point);
                GameObjectManager::isVehicle(info->owner);
                PhysicInfo& slot = infos[i];
                if (pair.flagC || pair.flagB) {
                    if (height > slot.minHeight
                        && height < (GameObjectManager::isVehicle(info->owner)
                                         ? point.Z * 100.0f + 100.0f
                                         : (pair.boxB.MinEdge.Z + pair.boxB.MaxEdge.Z) * 0.5f)
                        && (GameObjectManager::isVehicle(info->owner)
                                || (GameObjectManager::isCharacter(info->owner)
                                    && !static_cast<Character*>(info->owner)->unknown1109
                                    && !static_cast<Character*>(info->owner)->enterFlags[1]
                                    && !static_cast<Character*>(info->owner)->enterFlags[2]
                                    && !static_cast<Character*>(info->owner)->enterFlags[3])
                                || GameObjectManager::isProjectile(info->owner))) {
                        const b2PolygonShape* ground = reinterpret_cast<const b2PolygonShape*>(pair.shapeA);
                        const b2Vec2& origin = ground->body->position;
                        const b2Vec2 corner0(origin.x + ground->getVertices()[0].x, origin.y + ground->getVertices()[0].y);
                        const b2Vec2 corner1(origin.x + ground->getVertices()[1].x, origin.y + ground->getVertices()[1].y);
                        const b2Vec2 corner2(origin.x + ground->getVertices()[2].x, origin.y + ground->getVertices()[2].y);
                        slot.planeNormal = vector3df(corner0.x, corner0.y, heights->first);
                        slot.vector176 = vector3df(corner1.x, corner1.y, heights->second);
                        slot.vector188 = vector3df(corner2.x, corner2.y, heights->third);
                        slot.unknown200 = pair.flagB;
                        slot.minHeight = height;
                        slot.normal = pair.GetStaticCollisionNormal();
                        info->owner->physics->m_minHeight = slot.minHeight;
                        info->owner->physics->m_up = slot.normal;
                    }
                } else {
                    if (height < slot.maxHeight && (GameObjectManager::isVehicle(info->owner)
                            || (GameObjectManager::isCharacter(info->owner)
                                && !static_cast<Character*>(info->owner)->unknown1109
                                && !static_cast<Character*>(info->owner)->enterFlags[1]
                                && !static_cast<Character*>(info->owner)->enterFlags[2]
                                && !static_cast<Character*>(info->owner)->enterFlags[3])
                            || GameObjectManager::isProjectile(info->owner)) && height > point.Z * 100.0f) {
                        const signed char type = LevelObject::s_type[info->owner->objectType];
                        if (type == 5)
                            slot.maxHeight = height - reinterpret_cast<Vehicle*>(info->owner)->m_roofHeight;
                        else
                            slot.maxHeight = height - (-point.Z * 100.0f + pair.boxB.MaxEdge.Z + (type == 6 ? 0.0f : 15.0f));
                        slot.offset = pair.GetStaticCollisionNormal();
                        info->owner->physics->m_maxHeight = height;
                    }
                }
            } else {
                if (GameObjectManager::isCharacter(info->owner)) {
                    if (static_cast<Character*>(info->owner)->isInWater())
                        info->owner->physics->m_waterLevel = GS3DStuff::s_batchSceneNode->batchMesh()
                            ->getSegmentCenter(reinterpret_cast<void*>(heights->segmentIndex)).Z;
                } else if (GameObjectManager::isVehicle(info->owner)) {
                    if (reinterpret_cast<Vehicle*>(info->owner)->isOnWater())
                        info->owner->physics->m_waterLevel = GS3DStuff::s_batchSceneNode->batchMesh()
                            ->getSegmentCenter(reinterpret_cast<void*>(heights->segmentIndex)).Z;
                }
            }
        }
        ++it;
    }

    for (unsigned int i = 0; i < GS3DStuff::s_vehicles.size(); ++i) {
        Vehicle* vehicle = GS3DStuff::s_vehicles[i];
        LevelObject* object = reinterpret_cast<LevelObject*>(vehicle);
        if (!object->physics)
            continue;
        for (int j = 0; j < vehicle->m_wheelCount; ++j) {
            const int index = j + 1;
            PhysicInfo& slot = object->physics->m_infos[index];
            if (slot.minHeight > vehicle->getWheel(j)->position.Z)
                vehicle->getWheel(j)->position.Z = slot.minHeight;
        }
        vector3df position = object->getPosition();
        float total = 0.0f;
        for (int j = 0; j < vehicle->m_wheelCount; ++j)
            total += vehicle->getWheel(j)->position.Z;
        position.Z = total / (float)vehicle->m_wheelCount - vehicle->m_wheelOffset;
        vehicle->m_node->setPosition(position);
        vehicle->m_node->updateAbsolutePosition(false);
    }

    for (BroadPhasePairs::iterator it = managedPairs()->begin(); it != managedPairs()->end(); ++it) {
        SSegmentExt* segment = segmentOf(it->shapeA);
        const bool intersecting = (segment && segment->type == 10) || it->isIntersectingZ();
        if (it->flagA) {
            if (intersecting)
                continue;
            s_world->Refilter(it->shapeA);
            it->flagA = false;
        } else {
            if (intersecting) {
                s_world->Refilter(it->shapeA);
                it->flagA = true;
            }
        }
    }

    for (unsigned int i = 0; i < GS3DStuff::s_vehicles.size(); ++i) {
        Vehicle* vehicle = GS3DStuff::s_vehicles[i];
        if (vehicle && vehicle->m_collision) {
            glitch::core::Matrix4 matrix;
            CollisionNode* node = static_cast<CollisionNode*>(vehicle->m_collision);
            static_cast<CollisionNode*>(node->getParent())->getAbsoluteTransformation()
                .mult34(node->getRelativeTransformation(), matrix);
            vehicle->m_collisionMesh.transform(reinterpret_cast<const glitch::core::CMatrix4<float>&>(matrix));
        }
    }

    if (!Player::s_player->isInAVehicle() && Player::s_player->getBody()) {
        Player* player = Player::s_player;
        const int count = player->physics->GetPhysicInfoCount();
        for (int i = 0; i < count; ++i)
            player->physics->m_infos[i].lowSentinel = -999999.0f;
        for (unsigned int i = 0; i < GS3DStuff::s_vehicles.size(); ++i) {
            Vehicle* vehicle = GS3DStuff::s_vehicles[i];
            LevelObject* object = reinterpret_cast<LevelObject*>(vehicle);
            if (!vehicle || !vehicle->m_collision || !object->getBody() || vehicle->m_driver)
                continue;
            PhysicsBodyData* info = static_cast<PhysicsBodyData*>(player->getBody()->GetUserData());
            object->getBody();
            const aabbox3df box = info->owner->getBoundingBox();
            const aabbox3df carBox = vehicle->m_collisionMesh.getAABB();
            if (!(box.MinEdge.X <= carBox.MaxEdge.X && box.MaxEdge.X >= carBox.MinEdge.X
                  && box.MinEdge.Y <= carBox.MaxEdge.Y && box.MaxEdge.Y >= carBox.MinEdge.Y))
                continue;
            const int slots = player->physics->GetPhysicInfoCount();
            for (int j = 0; j < slots; ++j) {
                PhysicInfo* infos = player->physics->m_infos;
                if (!player->usesEnterFlags || player->enterFlags[0]
                    || player->m_roofVehicle != vehicle)
                    continue;
                const float height = getCarHeight(player->getPosition(), box.MaxEdge.Z, vehicle,
                                                  carBox.MinEdge.Z);
                if (height == -999999.0f) {
                    if (!player->enterFlags[0]) {
                        player->usesEnterFlags = false;
                        player->m_roofVehicle = 0;
                        for (b2Shape* shape = player->getBody()->GetShapeList(); shape; shape = shape->next)
                            s_world->Refilter(shape);
                    }
                } else if (!player->enterFlags[0]) {
                    infos[j].lowSentinel = height;
                }
            }
        }
    }
    numContacts = 0;
}
