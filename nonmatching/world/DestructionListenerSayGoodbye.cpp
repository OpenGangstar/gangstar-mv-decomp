// Reconstructed from Miami retail assembly (PhysicAttributes.cpp).
// Box2D destruction callback for a shape: every managed broad-phase pair
// that references it is dropped (resetting a character owner's contact
// state first), and a destructible slot that tracks the shape is cleared.

class b2Shape;

class b2Body {
public:
    unsigned char unknown0[144];
    void* userData;     // +0x90
};

class b2Shape {
public:
    unsigned char unknown0[12];
    b2Body* body;       // +0x0c
};

struct PairList;
struct DestructibleInfo;

class PhysicAttributes {
public:
    void ClearBroadPhasePairs();

    static PairList* s_managedBroadPhasePairList;
    static DestructibleInfo s_destructibleInfos[5];
};

class LevelObject {
public:
    unsigned char unknown0[24];
    PhysicAttributes* physics;      // +0x18
    unsigned char unknown1c[0x3d4 - 0x1c];
    bool contactFlag3d4;            // +0x3d4
    unsigned char unknown3d5[2];
    bool contactFlag3d7;            // +0x3d7
    bool contactFlag3d8;            // +0x3d8
    bool contactFlag3d9;            // +0x3d9
    unsigned char unknown3da[2];
    int contactState;               // +0x3dc
    int contactIndex;               // +0x3e0
    float contactAmount;            // +0x3e4
    unsigned char unknown3e8[0x42c - 0x3e8];
    int contactTarget;              // +0x42c
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
};

class ManagedBroadPhasePair {
public:
    ~ManagedBroadPhasePair();

    b2Shape* shapeA;    // +0x00
    b2Shape* shapeB;    // +0x04
};

void CustomFree(void* pointer, int hint);

struct PairNode {
    PairNode* next;
    PairNode* prev;
    ManagedBroadPhasePair pair;
};

struct PairList {
    PairNode* end() { return reinterpret_cast<PairNode*>(this); }
    PairNode* begin() { return reinterpret_cast<PairNode*>(this)->next; }
    PairNode* erase(PairNode* node)
    {
        PairNode* next = node->next;
        PairNode* prev = node->prev;
        prev->next = next;
        next->prev = prev;
        node->pair.~ManagedBroadPhasePair();
        CustomFree(node, 0);
        return next;
    }
};

struct DestructibleInfo {
    int unknown0;
    b2Shape* shape;             // +0x04
    unsigned char unknown8[20];
    float value1c;              // +0x1c
    float value20;              // +0x20
    float value24;              // +0x24
    int index;                  // +0x28
    unsigned char unknown2c[0x98c - 0x2c];
    int value98c;               // +0x98c
};

class DestructionListener {
public:
    virtual void SayGoodbye(b2Shape* shape);
};

void DestructionListener::SayGoodbye(b2Shape* shape)
{
    PairNode* node = PhysicAttributes::s_managedBroadPhasePairList->begin();
    while (node != PhysicAttributes::s_managedBroadPhasePairList->end()) {
        if (shape == node->pair.shapeA || shape == node->pair.shapeB) {
            LevelObject** owner = static_cast<LevelObject**>(node->pair.shapeB->body->userData);
            if (owner) {
                LevelObject* object = *owner;
                if (object) {
                    if (GameObjectManager::isCharacter(object)) {
                        object->contactFlag3d4 = false;
                        object->contactFlag3d7 = true;
                        object->contactFlag3d8 = false;
                        object->contactFlag3d9 = false;
                        object->contactState = 4;
                        object->contactIndex = -1;
                        object->contactAmount = 0.0f;
                        object->contactTarget = 0;
                    }
                    if (object->physics)
                        object->physics->ClearBroadPhasePairs();
                }
            }
            node = PhysicAttributes::s_managedBroadPhasePairList->erase(node);
        } else {
            node = node->next;
        }
    }

    for (int i = 0; i < 5; ++i) {
        if (PhysicAttributes::s_destructibleInfos[i].shape == shape) {
            DestructibleInfo& info = PhysicAttributes::s_destructibleInfos[i];
            info.value98c = 0;
            info.index = -1;
            info.value1c = 0.0f;
            info.value20 = 0.0f;
            info.value24 = 0.0f;
            info.shape = 0;
            break;
        }
    }
}
