// Inactive research source; no credit. See ContactFilterShouldCollide.md.
// First the additions to the class views of src/game/world/PhysicAttributes.cpp, then the function.

// In `struct PhysicsBodyData`, replacing: unsigned char unknown4[24 - 4];
    float bottom;                   // +4, -999999 without a lower limit
    float top;                      // +8, 999999 without an upper limit
    unsigned char unknown12[24 - 12];

// At file scope
struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};


// In `class b2Shape`, replacing: unsigned char unknown16[24];
    unsigned char unknown16[18];
    b2FilterData filter;            // +0x22

// In `class LevelObject`, replacing: unsigned char unknown1c[0x2a4 - 0x1c];
    unsigned char unknown1c[0x24 - 0x1c];
    unsigned char objectType;       // +0x24
    unsigned char unknown25[0x34 - 0x25];
    LevelObject* carrier;           // +0x34
    unsigned char unknown38[0x2a4 - 0x38];

// In `class LevelObject`, after: int sensorContactCount;         // +0x2a4 (vehicles)

    static const signed char s_type[];

// At file scope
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
    unsigned char unknown680[0x456 - 0x2a8];
    bool enterFlags[4];             // +0x456
    unsigned char unknown1114[2];
    bool ignoresContacts;           // +0x45c
    unsigned char unknown1117[0x584 - 0x45d];
    int stateFlags;                 // +0x584
    unsigned char unknown1416[0x6f1 - 0x588];
    bool usesEnterFlags;            // +0x6f1
};


// In `class ManagedBroadPhasePair`, replacing: private:
    bool isIntersectingZ();

// In `class Vehicle`, replacing: unsigned char pad[0x344];
    bool isOnWater() const;
    unsigned char pad[0x280];
    void* m_driver;                 // +0x280
    unsigned char pad284[0x344 - 0x284];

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
    void push_back(const T& value) { insert(end(), value); }
private:
    stlp_priv::_List_node_base head;
};
}
typedef std::list<ManagedBroadPhasePair, GameAllocator<ManagedBroadPhasePair> > BroadPhasePairs;


static inline bool isEmptyFilter(const b2FilterData& filter)
{
    return filter.categoryBits == 0 && filter.groupIndex == 0 && filter.maskBits == 0;
}

static inline BroadPhasePairs* managedPairs()
{
    return reinterpret_cast<BroadPhasePairs*>(PhysicAttributes::s_managedBroadPhasePairList);
}

// Box2D contact filter. After the category test it skips a character and its own vehicle and
// an object and its carrier. Two game objects collide when their height ranges overlap. An
// object against static geometry is answered by a broad phase pair, which is created and
// queued here the first time the two shapes meet.
bool ContactFilter::ShouldCollide(b2Shape* first, b2Shape* second)
{
    if (isEmptyFilter(first->filter))
        return false;
    if (isEmptyFilter(second->filter))
        return false;
    if (!((first->filter.categoryBits == 0 || second->filter.categoryBits == 0)
          && first->filter.groupIndex == second->filter.groupIndex)) {
        const bool collide = (first->filter.maskBits & second->filter.categoryBits) != 0
            && (first->filter.categoryBits & second->filter.maskBits) != 0;
        if (!collide && first->filter.groupIndex != 999 && second->filter.groupIndex != 999)
            return false;
    }

    PhysicsBodyData* info1 = static_cast<PhysicsBodyData*>(first->GetBody()->GetUserData());
    if (!info1)
        return true;
    PhysicsBodyData* info2 = static_cast<PhysicsBodyData*>(second->GetBody()->GetUserData());
    if (!info2)
        return true;

    if (info1->owner && info2->owner) {
        Character* character = 0;
        Vehicle* vehicle = 0;
        if (GameObjectManager::isCharacter(info1->owner) && GameObjectManager::isVehicle(info2->owner)) {
            character = static_cast<Character*>(info1->owner);
            vehicle = reinterpret_cast<Vehicle*>(info2->owner);
        } else if (GameObjectManager::isCharacter(info2->owner) && GameObjectManager::isVehicle(info1->owner)) {
            character = static_cast<Character*>(info2->owner);
            vehicle = reinterpret_cast<Vehicle*>(info1->owner);
        }
        if (vehicle && character) {
            if (reinterpret_cast<Vehicle*>(character->getVehicle()) == vehicle && (character->stateFlags & 0x20))
                return false;
            if (vehicle->m_collision && !vehicle->m_driver && character->usesEnterFlags
                && (!character->enterFlags[0] || !character->enterFlags[1]
                    || !character->enterFlags[2] || !character->enterFlags[3]))
                return false;
        }
        LevelObject* owner1 = info1->owner;
        LevelObject* owner2 = info2->owner;
        if (LevelObject::s_type[owner1->objectType] == 19 && owner1->carrier && owner1->carrier == owner2)
            return false;
        if (LevelObject::s_type[owner2->objectType] == 19 && owner2->carrier && owner2->carrier == owner1)
            return false;
    }

    bool ignored = false;
    float low1, high1, low2, high2;
    if (info1->owner) {
        if (GameObjectManager::isCharacter(info1->owner)
            && static_cast<Character*>(info1->owner)->ignoresContacts)
            ignored = true;
        const aabbox3df& box = info1->owner->getBoundingBox();
        low1 = box.MinEdge.Z;
        high1 = box.MaxEdge.Z;
    } else {
        low1 = info1->bottom;
        high1 = info1->top;
    }
    if (info2->owner) {
        if (GameObjectManager::isCharacter(info2->owner)
            && static_cast<Character*>(info2->owner)->ignoresContacts)
            ignored = true;
        const aabbox3df& box = info2->owner->getBoundingBox();
        low2 = box.MinEdge.Z;
        high2 = box.MaxEdge.Z;
    } else {
        low2 = info2->bottom;
        high2 = info2->top;
    }
    bool overlap = low1 < high2 && high1 > low2;

    intrusive_ptr<BatchMesh> mesh = GS3DStuff::s_batchMesh;
    const bool sensor = ((first->IsSensor() && info1->owner) || (second->IsSensor() && info2->owner))
        && (!first->IsSensor() || first->GetType() != 0) && (!second->IsSensor() || second->GetType() != 0);
    if (!sensor && (!info1->owner || !info2->owner)) {
        b2AABB bounds;
        first->ComputeAABB(&bounds, first->GetBody()->GetXForm());
        const float left1 = bounds.lowerBound.x * 100.0f - 10.0f;
        const float back1 = bounds.lowerBound.y * 100.0f - 10.0f;
        const float right1 = bounds.upperBound.x * 100.0f + 10.0f;
        const float front1 = bounds.upperBound.y * 100.0f + 10.0f;
        second->ComputeAABB(&bounds, second->GetBody()->GetXForm());
        const float left2 = bounds.lowerBound.x * 100.0f - 10.0f;
        const float back2 = bounds.lowerBound.y * 100.0f - 10.0f;
        const float right2 = bounds.upperBound.x * 100.0f + 10.0f;
        const float front2 = bounds.upperBound.y * 100.0f + 10.0f;
        if (!info1->owner) {
            bool floating = false;
            if (GameObjectManager::isVehicle(info2->owner)
                && LevelObject::s_type[info2->owner->objectType] == 5
                && reinterpret_cast<Vehicle*>(info2->owner)->isOnWater() && info1->bottom == -999999.0f)
                floating = true;
            const bool flying = GameObjectManager::isVehicle(info2->owner)
                && LevelObject::s_type[info2->owner->objectType] == 6 && info1->top == 999999.0f;
            bool found = false;
            for (BroadPhasePairs::iterator it = managedPairs()->begin(); it != managedPairs()->end(); ++it) {
                if (it->shapeA == first && it->shapeB == second) {
                    overlap = it->isIntersectingZ() && !floating && !flying;
                    found = true;
                    break;
                }
            }
            if (!found) {
            ManagedBroadPhasePair pair(first, aabbox3df(vector3df(left1, back1, low1), vector3df(right1, front1, high1)),
                                       second, aabbox3df(vector3df(left2, back2, low2), vector3df(right2, front2, high2)),
                                       overlap, !(low1 == -999999.0f) && !(high1 == 999999.0f), low1 == -999999.0f);
            const int index = static_cast<PhysicsBodyData*>(first->GetBody()->GetUserData())->segmentIndex;
            SSegmentExt* segment = index != -1 ? mesh->getExt(index) : 0;
            if ((!pair.flagB || !segment) && (!segment || segment->type != 10)) {
                const float distance = pair.PointCollisionDistance(info2->owner->getPosition());
                const float margin = GameObjectManager::isVehicle(info2->owner) ? 30.0f : 40.0f;
                if (pair.flagC && pair.boxA.MaxEdge.Z > info2->owner->physics->m_minHeight
                    && info2->owner->getPosition().Z - distance > info2->owner->physics->m_minHeight
                    && (pair.boxA.MaxEdge.Z - margin < pair.boxB.MinEdge.Z || margin + distance >= 0.0f)) {
                    info2->owner->physics->m_minHeight = info2->owner->getPosition().Z;
                    info2->owner->physics->m_up = pair.GetStaticCollisionNormal();
                } else if (!pair.flagC && pair.boxA.MinEdge.Z < info2->owner->physics->m_maxHeight
                    && info2->owner->getPosition().Z - distance < info2->owner->physics->m_maxHeight
                    && (margin + pair.boxA.MinEdge.Z > pair.boxB.MaxEdge.Z
                        || distance + (pair.boxB.MaxEdge.Z - pair.boxB.MinEdge.Z) - margin <= 0.0f)) {
                    info2->owner->physics->m_maxHeight = info2->owner->getPosition().Z - distance;
                }
            }
            pair.flagA = pair.isIntersectingZ();
            managedPairs()->push_back(pair);
            return pair.flagA && !ignored && !floating && !flying;
            }
        } else {
            bool floating = false;
            if (GameObjectManager::isVehicle(info1->owner)
                && LevelObject::s_type[info1->owner->objectType] == 5
                && reinterpret_cast<Vehicle*>(info1->owner)->isOnWater() && info2->bottom == -999999.0f)
                floating = true;
            const bool flying = GameObjectManager::isVehicle(info1->owner)
                && LevelObject::s_type[info1->owner->objectType] == 6 && info2->top == 999999.0f;
            bool found = false;
            for (BroadPhasePairs::iterator it = managedPairs()->begin(); it != managedPairs()->end(); ++it) {
                if (it->shapeA == second && it->shapeB == first) {
                    overlap = it->isIntersectingZ() && !floating && !flying;
                    found = true;
                    break;
                }
            }
            if (!found) {
            ManagedBroadPhasePair pair(second, aabbox3df(vector3df(left2, back2, low2), vector3df(right2, front2, high2)),
                                       first, aabbox3df(vector3df(left1, back1, low1), vector3df(right1, front1, high1)),
                                       overlap, !(low2 == -999999.0f) && !(high2 == 999999.0f), low2 == -999999.0f);
            const int index = static_cast<PhysicsBodyData*>(second->GetBody()->GetUserData())->segmentIndex;
            SSegmentExt* segment = index != -1 ? mesh->getExt(index) : 0;
            if ((!pair.flagB || !segment) && (!segment || segment->type != 10)) {
                const float distance = pair.PointCollisionDistance(info1->owner->getPosition());
                const float margin = GameObjectManager::isVehicle(info1->owner) ? 30.0f : 40.0f;
                if (pair.flagC && pair.boxA.MaxEdge.Z > info1->owner->physics->m_minHeight
                    && info1->owner->getPosition().Z - distance > info1->owner->physics->m_minHeight
                    && (pair.boxA.MaxEdge.Z - margin < pair.boxB.MinEdge.Z || margin + distance >= 0.0f)) {
                    info1->owner->physics->m_minHeight = info1->owner->getPosition().Z;
                    info1->owner->physics->m_up = pair.GetStaticCollisionNormal();
                } else if (!pair.flagC && pair.boxA.MinEdge.Z < info1->owner->physics->m_maxHeight
                    && info1->owner->getPosition().Z - distance < info1->owner->physics->m_maxHeight
                    && (margin + pair.boxA.MinEdge.Z > pair.boxB.MaxEdge.Z
                        || distance + (pair.boxB.MaxEdge.Z - pair.boxB.MinEdge.Z) - margin <= 0.0f)) {
                    info1->owner->physics->m_maxHeight = info1->owner->getPosition().Z - distance;
                }
            }
            pair.flagA = pair.isIntersectingZ();
            managedPairs()->push_back(pair);
            return pair.flagA && !ignored && !floating && !flying;
            }
        }
    }
    return overlap && !ignored;
}
