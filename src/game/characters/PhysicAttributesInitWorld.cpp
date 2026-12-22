// PhysicAttributes::InitWorld(), Miami reconstruction.
// Adapted from gangstar-wch 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/PhysicAttributes.cpp:152 (see src/game/world/WCH-LICENSE.txt).
// Miami allocates through the tagged CustomAlloc operator new, also installs a destruction
// listener, initialises the destructible-info pool and creates the managed broad-phase pair list.
// Box2D declarations are partial ABI views of Box2D 2.0 (zlib licence, Erin Catto).

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

#define PHYSIC_ATTRIBUTES_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\World\\PhysicAttributes.cpp"

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    float x, y;
};

struct b2AABB {
    b2Vec2 lowerBound, upperBound;
};

class b2Body;

class b2ContactListener {
public:
    virtual ~b2ContactListener();
};

class b2ContactFilter {
public:
    virtual ~b2ContactFilter();
};

class b2DestructionListener {
public:
    virtual ~b2DestructionListener();
};

class b2World {
public:
    b2World(const b2AABB& worldAABB, const b2Vec2& gravity, bool doSleep);
    void SetContactListener(b2ContactListener* listener);
    void SetContactFilter(b2ContactFilter* filter);
    void SetDestructionListener(b2DestructionListener* listener);
    void SetPositionCorrection(bool flag) { m_positionCorrection = flag; }
    void SetContinuousPhysics(bool flag) { m_continuousPhysics = flag; }
    b2Body* GetGroundBody() { return m_groundBody; }

    unsigned char unknown0[0x19254];
    b2Body* m_groundBody;                    // 0x19254
    unsigned char unknown19258[0x19275 - 0x19258];
    bool m_positionCorrection;               // 0x19275
    bool m_continuousPhysics;                // 0x19276
    unsigned char unknown19277[1];
};

class ContactListener : public b2ContactListener {
public:
    virtual void Add();
};

class ContactFilter : public b2ContactFilter {
public:
    virtual void ShouldCollide();
};

class DestructionListener : public b2DestructionListener {
public:
    virtual void SayGoodbye();
};

class DestructibleInfo {
public:
    void Init();
    unsigned char unknown0[0x990];
};

struct ManagedPairList {
    ManagedPairList() : next(this), prev(this) {}
    ManagedPairList* next;
    ManagedPairList* prev;
};

class PhysicAttributes {
public:
    static void InitWorld();

    static b2World* s_world;
    static ContactListener* s_contactListener;
    static ContactFilter* s_contactFilter;
    static DestructionListener* s_destructionListener;
    static b2Body* s_groundBody;
    static DestructibleInfo s_destructibleInfos[5];
    static ManagedPairList* s_managedBroadPhasePairList;
};

void PhysicAttributes::InitWorld()
{
    b2AABB bounds;
    bounds.lowerBound.x = -2000.0f;
    bounds.lowerBound.y = -2000.0f;
    bounds.upperBound.x = 2000.0f;
    bounds.upperBound.y = 2000.0f;
    const b2Vec2 gravity(0.0f, 0.0f);
    s_world = new (PHYSIC_ATTRIBUTES_FILE, 3295, 1) b2World(bounds, gravity, true);
    s_world->SetPositionCorrection(true);
    s_world->SetContinuousPhysics(false);
    s_contactListener = new (PHYSIC_ATTRIBUTES_FILE, 3300, 1) ContactListener;
    s_contactFilter = new (PHYSIC_ATTRIBUTES_FILE, 3301, 1) ContactFilter;
    s_destructionListener = new (PHYSIC_ATTRIBUTES_FILE, 3302, 1) DestructionListener;
    s_world->SetContactListener(s_contactListener);
    s_world->SetContactFilter(s_contactFilter);
    s_world->SetDestructionListener(s_destructionListener);
    s_groundBody = s_world->GetGroundBody();
    for (int i = 0; i < 5; ++i)
        s_destructibleInfos[i].Init();
    s_managedBroadPhasePairList = new (PHYSIC_ATTRIBUTES_FILE, 3317, 1) ManagedPairList;
}
