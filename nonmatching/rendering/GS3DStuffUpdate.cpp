// GS3DStuff::update (0x293cbc), near miss.
// Relative to src/game/rendering/GS3DStuff.cpp at commit bb1863f6. The first part lists the
// class-view additions, each near the line named above it; the function follows. This is a
// reference, not a compilable unit.

// near line 48: void* memset(void*, int, unsigned int);
void* memmove(void*, const void*, unsigned int);

// near line 441: virtual void slot61(); virtual void slot62(); virtual void slot63(); virtual void slot64();
// replaces: virtual void slot65(); virtual void slot66(); virtual void slot67(); virtual void slot68();
    virtual void slot65();
    virtual core::vector3d<float>& getTarget();           // slot 66 (+0x108)
    virtual void slot67(); virtual void slot68();

// near line 647: } else {
// replaces: insertSceneNodeOverflow(this, _M_finish, value);
            _M_insert_overflow(_M_finish, value);
    void erase(T* first, T* last)
    {
        if (first != last)
            _M_finish = first;
    }
    void _M_insert_overflow(T* position, const T& value);

// near line 654: };
template <class T> inline const T& min(const T& a, const T& b) { return b < a ? b : a; }
template <class T> inline const T& max(const T& a, const T& b) { return a < b ? b : a; }
template <class T, class A>
void vector<T, A>::_M_insert_overflow(T* position, const T& value)
{
    const unsigned int oldSize = size();
    const unsigned int length = oldSize + max(oldSize, 1u);
    T* start = static_cast<T*>(CustomAlloc(length * sizeof(T)));
    T* finish = start;
    const int bytes = reinterpret_cast<char*>(position) - reinterpret_cast<char*>(_M_start);
    if (bytes != 0)
        finish = reinterpret_cast<T*>(static_cast<char*>(memmove(start, _M_start, bytes)) + bytes);
    *finish = value;
    ++finish;
    CustomFree(_M_start, 0);
    _M_start = start;
    _M_finish = finish;
    _M_end_of_storage = start + length;
}
template <>
inline void NodeVector::_M_insert_overflow(glitch::scene::ISceneNode** position,
                                           glitch::scene::ISceneNode* const& value)
{
    insertSceneNodeOverflow(this, position, value);
}

// near line 680: public:
    void attach(int type, IEventReceiver* receiver);

// near line 709: static StateMachine* getInstance();
    double getTimeStamp() const;
    static bool s_isInMainMenu;

// near line 768: virtual const glitch::core::aabbox3d<float>& getBoundingBox();   // slot 39 (+0x9c)
// replaces: virtual void unknownVirtual40(); virtual void unknownVirtual41();
    virtual void update(unsigned int dt);     // slot 40 (+0xa0)
    virtual void unknownVirtual41();

// near line 774: int getType() const { return s_type[m_typeIndex]; }
    bool isEnabled() const;
    int GetMetatype();
    bool isVisible() const { return sceneNode && sceneNode->isVisible(); }

// near line 778: LevelObject* m_next;            // +12
// replaces: unsigned char unknown16[20];
    glitch::scene::ISceneNode* sceneNode;   // +16
    unsigned char unknown20[16];

// near line 827: 
class MenuManager {
public:
    enum eText { TEXT_9 = 9 };
};
class HudScreen {
public:
    void setupScreenZones();
};
    void setMessage(int text, int duration, MenuManager::eText type);

// near line 835: void show();
    void showRetro(bool visible);

// near line 838: 
// replaces: private:
// replaces: unsigned char unobserved0[196];
    unsigned char unobserved0[144];
    HudScreen* screen;            // +144
    unsigned char unobserved148[48];

// near line 928: int value12;   // streaming radius
// replaces: int value16; int value20; int value24; int value28; int value32; int value36;
    int value16; int value20; unsigned int value24; int value28; int value32; int value36;

// near line 955: extern PhonePerf gPhonePerf;
extern bool g_useMetro;
extern bool gUseBatching;
extern bool gPayFine;
extern int gNumPhysicIteration;
extern float gTimeAccumulator;

// near line 983: static CStreamTextureManager* Get();
    bool isActive() const;

// near line 991: static ScriptManager* getInstance();
    bool isInCinematic() const;
    void update(int dt);

// near line 1040: public:
// replaces: unsigned char unknown4[0x344];
    virtual void vehicle40(); virtual void vehicle41(); virtual void vehicle42(); virtual void
    vehicle43(); virtual void vehicle44(); virtual void vehicle45(); virtual void vehicle46();
    virtual void vehicle47(); virtual void vehicle48(); virtual void vehicle49(); virtual void
    vehicle50(); virtual void vehicle51(); virtual void vehicle52(); virtual void vehicle53();
    virtual void vehicle54(); virtual void vehicle55(); virtual void vehicle56(); virtual void
    vehicle57(); virtual void vehicle58(); virtual void vehicle59(); virtual void vehicle60();
    virtual void vehicle61(); virtual void vehicle62(); virtual void vehicle63(); virtual void
    vehicle64(); virtual void vehicle65(); virtual void vehicle66(); virtual void vehicle67();
    virtual void vehicle68(); virtual void vehicle69();
    virtual void updatePostPhysics();         // slot 70 (+0x118)
    virtual void updatePostStep();            // slot 71 (+0x11c)
    virtual void vehicle72(); virtual void vehicle73(); virtual void vehicle74(); virtual void
    vehicle75(); virtual void vehicle76(); virtual void vehicle77(); virtual void vehicle78();
    virtual void vehicle79(); virtual void vehicle80(); virtual void vehicle81(); virtual void
    vehicle82(); virtual void vehicle83(); virtual void vehicle84(); virtual void vehicle85();
    virtual void vehicle86(); virtual void vehicle87(); virtual void vehicle88(); virtual void
    vehicle89();
    virtual void updatePrePhysics(float dt);  // slot 90 (+0x168)
    unsigned char unknown4[0x14];
    class PhysicAttributes* physics;          // +0x18
    unsigned char unknown1c[0x348 - 0x1c];

// near line 1067: inline bool isInAVehicle() const __attribute__((used));
// replaces: 
// replaces: unsigned char unobserved4[0x584 - 4];
    bool isPlayer() const;
    void updateSceneNode();
    bool hasFlag(unsigned int flag) const { return (movementFlags & flag) == flag; }

    unsigned char unobserved4[0x10 - 4];
    glitch::scene::ISceneNode* sceneNode;    // +0x10
    unsigned char unobserved14[4];
    class PhysicAttributes* physics;         // +0x18
    unsigned char unobserved1c[0x584 - 0x1c];

// near line 1081: virtual void p0();  virtual void p1();  virtual void p2();  virtual void p3();
// replaces: virtual void p4();  virtual void p5();  virtual void p6();  virtual void p7();
    virtual void p4();  virtual void p5();  virtual void p6();
    virtual void update(unsigned int dt);   // slot 7 (+0x1c)

// near line 1095: static Player* s_player;
// replaces: class SpawnPoint { public: static void ClearAllSpawnInstances(); };
    bool isRichAsCroesus() const;
    void subCash(int amount);
    // The Character base lies behind the primary base.
    Character* character() { return reinterpret_cast<Character*>(reinterpret_cast<char*>(this) + 4); }
    const Character* character() const
    {
        return reinterpret_cast<const Character*>(reinterpret_cast<const char*>(this) + 4);
    }
    bool isDriving() const { return hasFlag(0x400) && character()->getVehicle(); }
    bool hasFlag(unsigned int flag) const { return (movementFlags & flag) == flag; }

    unsigned char unknown18[4];
    class PhysicAttributes* physics;        // +0x1c
    unsigned char unknown20[0x588 - 0x20];
    unsigned int movementFlags;             // +0x588
};
class SpawnPoint {
public:
    static void ClearAllSpawnInstances();
    static void UpdateSpawnCenters(unsigned int dt);

// near line 1102: static SceneNodeManager* getInstance();
    void update(int time);

// near line 1112: static DayTime s_dayTime;
    void update(double dt);

// near line 1115: };
// replaces: class WantedLevelManager { public: static void CleanInstance(); };
class WantedLevelManager {
public:
    virtual ~WantedLevelManager();
    virtual void update(double dt);   // slot 2
    static WantedLevelManager* getInstance();
    static void CleanInstance();
};

// near line 1539: 
// replaces: class CameraManager { public: static void clean(); };
class CameraManager {
public:
    static void clean();
    static CameraManager* getInstance();
    const glitch::core::vector3d<float>& getPosition() const;
    void update(int dt);
};
    void Step(float timeStep, int iterations);

// near line 1549: static b2World* s_world;
// replaces: class Lock { public: static void clean(); };
// replaces: class SideMissionManager { public: static void clean(); };
// replaces: class MetroManager { public: ~MetroManager(); };
// replaces: class TrailMgr { public: virtual ~TrailMgr(); };
// replaces: class EnvZoneMgr { public: ~EnvZoneMgr(); };
    static float s_waterDt;
    static struct DestructibleInfo s_destructibleInfos[5];
    static void UpdateManagedBroadPhase();
    void ResetPlaneGrounds();
};
class Lock {
public:
    static void clean();
    static Lock* getInstance();
    void update();
};
class SideMissionManager {
public:
    static void clean();
    static void update(unsigned int dt);
};
class MetroManager {
public:
    ~MetroManager();
    static MetroManager* getInstance();
    void updatePrePhysics();
    void updatePostPhysics();
};
struct Mission;
class StoryManager {
public:
    struct State {
        unsigned char unknown0[32];
        bool flag32;       // +32
    };
    static StoryManager* getInstance();
    static int s_bribeTimer;
    int unknown0;
    State* state;          // +4
};
struct GSFailure {
    static int s_bustedFineTimer;
    static int s_deadFineTimer;
    static int s_fine;
};
struct DestructibleInfo {
    void update(unsigned int dt);
    unsigned char unknown0[2448];
};
class TrailMgr {
public:
    virtual ~TrailMgr();
    void Update();
class EnvZoneMgr {
public:
    ~EnvZoneMgr();
    static EnvZoneMgr* Get();
    void Update(int dt, const glitch::core::vector3d<float>& position);
};

// near line 1639: 
    LevelObject* checkForDespawn(LevelObject* object);
    void checkPickableProximity();
    void checkVehicleProximity(std::vector<Vehicle*, GameAllocator<Vehicle*> >& vehicles);

    static unsigned int s_dt;
    static bool s_streamingDoneAlreadyCalled;
    static std::vector<Vehicle*, GameAllocator<Vehicle*> > s_vehicles;
    static std::vector<Character*, GameAllocator<Character*> > s_npcs;
    static std::vector<Player*, GameAllocator<Player*> > s_players;

// --------------------------------------------------------------------------

static const float physicsStep = 1.0f / 60.0f;

// Advances the world by the time since the last frame: managers, objects by
// kind, physics in fixed steps, then streaming.
void GS3DStuff::update(StateMachine* machine)
{
    using glitch::core::vector3d;
    Application* app = Application::GetInstance();
    b2World* world = PhysicAttributes::s_world;
    const unsigned int time = app->device->timer->getTime();
    s_dt = time - s_lastTime;
    if (s_streamingState)
        streamingUpdate(s_dt);
    DayTime::s_dayTime.update(s_dt);
    CHudManager* hud = CHudManager::s_hudManager;
    hud->screen->setupScreenZones();
    hud->showRetro(true);

    if (!ScriptManager::getInstance()->isInCinematic()) {
        if (StoryManager::getInstance()->s_bribeTimer != -9999) {
            if (StoryManager::getInstance()->s_bribeTimer > 0) {
                StoryManager::getInstance()->s_bribeTimer -= s_dt;
            } else {
                StateMachine::getInstance()->pushState<GSBustedMenu>();
                StoryManager::getInstance()->s_bribeTimer = -9999;
            }
        }
    }
    if (!ScriptManager::getInstance()->isInCinematic() && !StoryManager::getInstance()->state->flag32
        && IsAllStreamingDone()) {
        if (Player::s_player->isRichAsCroesus()) {
            GSFailure::s_bustedFineTimer = -9999;
            GSFailure::s_deadFineTimer = -9999;
        } else if (GSFailure::s_bustedFineTimer != -9999) {
            if (GSFailure::s_bustedFineTimer < 1700) {
                if (!gPayFine) {
                    Player::s_player->subCash(GSFailure::s_fine);
                    gPayFine = true;
                }
                if (!hud->isAnyMessageDisplayed())
                    hud->message196->setMessage(0x306f, 4000, MenuManager::TEXT_9);
            }
            GSFailure::s_bustedFineTimer -= s_dt;
            if (GSFailure::s_bustedFineTimer < 0) {
                GSFailure::s_bustedFineTimer = -9999;
                gPayFine = false;
            }
        } else if (GSFailure::s_deadFineTimer != -9999) {
            if (GSFailure::s_deadFineTimer < 1700) {
                if (!gPayFine) {
                    Player::s_player->subCash(GSFailure::s_fine);
                    gPayFine = true;
                }
                if (!hud->isAnyMessageDisplayed())
                    hud->message196->setMessage(0x306c, 4000, MenuManager::TEXT_9);
            }
            GSFailure::s_deadFineTimer -= s_dt;
            if (GSFailure::s_deadFineTimer < 0) {
                GSFailure::s_deadFineTimer = -9999;
                gPayFine = false;
            }
        }
    }

    SceneNodeManager::getInstance()->update(static_cast<int>(machine->getTimeStamp()));
    CameraManager::getInstance();
    EnvZoneMgr::Get()->Update(s_dt, CameraManager::getInstance()->getPosition());
    for (LevelObject* object = gom->GetFirst(1); object; object = object->m_next)
        object->update(s_dt);

    s_vehicles.erase(s_vehicles._M_start, s_vehicles._M_finish);
    s_npcs.erase(s_npcs._M_start, s_npcs._M_finish);
    s_players.erase(s_players._M_start, s_players._M_finish);
    LevelObject* object = gom->GetFirst(0);
    while (object) {
        LevelObject* alive = checkForDespawn(object);
        if (!alive)
            break;
        if (alive != object) {
            object = alive;
            continue;
        }
        LevelObject* next = object->m_next;
        if (object->isVisible()
            || (GameObjectManager::isCharacter(object)
                && reinterpret_cast<Character*>(object)->isInAVehicle())) {
            if (GameObjectManager::isVehicle(object))
                s_vehicles.push_back(reinterpret_cast<Vehicle*>(object));
            else if (GameObjectManager::isCharacter(object)
                     && !reinterpret_cast<Character*>(object)->isPlayer())
                s_npcs.push_back(reinterpret_cast<Character*>(object));
            else if (GameObjectManager::isCharacter(object)
                     && reinterpret_cast<Character*>(object)->isPlayer())
                s_players.push_back(
                    reinterpret_cast<Player*>(reinterpret_cast<char*>(object) - 4));
            else
                object->update(s_dt);
        }
        object = next;
    }

    for (int i = 0; static_cast<unsigned int>(i) < s_npcs.size(); ++i)
        reinterpret_cast<LevelObject*>(s_npcs[i])->update(s_dt);
    for (int i = 0; static_cast<unsigned int>(i) < s_players.size(); ++i)
        s_players[i]->update(s_dt);
    if (!StateMachine::s_isInMainMenu)
        Player::s_player->update(s_dt);
    if (Player::s_player->isDriving()) {
        const int type =
            reinterpret_cast<LevelObject*>(Player::s_player->getVehicle())->GetMetatype();
        if (type == 74 || type == 5 || type == 242)
            SideMissionManager::update(s_dt);
    }
    for (int i = 0; static_cast<unsigned int>(i) < s_vehicles.size(); ++i)
        reinterpret_cast<LevelObject*>(s_vehicles[i])->update(s_dt);

    if (g_useMetro)
        MetroManager::getInstance()->updatePrePhysics();
    gNumPhysicIteration = 0;
    gTimeAccumulator += (s_dt >= gPhonePerf.value24 ? static_cast<float>(gPhonePerf.value24)
                                                   : static_cast<float>(s_dt)) / 1000.0f;
    PhysicAttributes::s_waterDt += physicsStep;
    while (gTimeAccumulator >= physicsStep) {
        for (int i = 0; static_cast<unsigned int>(i) < s_vehicles.size(); ++i)
            s_vehicles[i]->updatePrePhysics(physicsStep);
        world->Step(physicsStep, 10);
        for (int i = 0; static_cast<unsigned int>(i) < s_vehicles.size(); ++i)
            s_vehicles[i]->updatePostStep();
        gTimeAccumulator -= physicsStep;
        ++gNumPhysicIteration;
    }

    for (int i = 0; static_cast<unsigned int>(i) < s_npcs.size(); ++i) {
        if (s_npcs[i] && reinterpret_cast<LevelObject*>(s_npcs[i])->isEnabled()
            && !s_npcs[i]->isInAVehicle() && !s_npcs[i]->hasFlag(0x10000) && s_npcs[i]->sceneNode) {
            s_npcs[i]->updateSceneNode();
            s_npcs[i]->physics->ResetPlaneGrounds();
        }
    }
    for (int i = 0; static_cast<unsigned int>(i) < s_players.size(); ++i) {
        if (s_players[i] && reinterpret_cast<LevelObject*>(s_players[i]->character())->isEnabled()
            && !s_players[i]->character()->isInAVehicle()
            && !s_players[i]->hasFlag(0x10000) && s_players[i]->sceneNode) {
            s_players[i]->character()->updateSceneNode();
            s_players[i]->physics->ResetPlaneGrounds();
        }
    }
    if (!Player::s_player->character()->isInAVehicle() && !Player::s_player->hasFlag(0x10000)) {
        Player::s_player->character()->updateSceneNode();
        Player::s_player->physics->ResetPlaneGrounds();
    }
    for (int i = 0; static_cast<unsigned int>(i) < s_vehicles.size(); ++i) {
        s_vehicles[i]->updatePostPhysics();
        s_vehicles[i]->physics->ResetPlaneGrounds();
    }
    if (g_useMetro)
        MetroManager::getInstance()->updatePostPhysics();

    if (!Player::s_player->character()->isInAVehicle())
        checkVehicleProximity(s_vehicles);
    checkPickableProximity();
    ScriptManager::getInstance()->update(s_dt);
    CameraManager::getInstance()->update(s_dt);
    WantedLevelManager::getInstance()->update(s_dt);
    s_TrailMgr->Update();
    SpawnPoint::UpdateSpawnCenters(s_dt);
    updateVisibility(s_dt);
    Lock::getInstance()->update();
    for (int i = 0; i < 5; ++i)
        PhysicAttributes::s_destructibleInfos[i].update(s_dt);

    if (!m_drawable) {
        if (m_value20 > 0) {
            m_drawable = true;
            EventManager::s_eventManager->attach(4, this);
        }
        ++m_value20;
    }

    // The first frame streams around the start position, with a larger budget.
    static bool isFirstFrame = true;
    vector3d<float> position = isFirstFrame
        ? vector3d<float>(63400.0f, 19300.0f, 0.0f)
        : app->device->sceneManager->activeCamera->getPosition();
    vector3d<float> direction = isFirstFrame
        ? vector3d<float>(63400.0f, 19300.0f, 0.0f)
        : app->device->sceneManager->activeCamera->getTarget();
    const glitch::scene::SViewFrustum* frustum =
        app->device->sceneManager->activeCamera->getViewFrustum();
    direction.normalize();
    direction *= 5000.0f;
    if (gUseBatching)
        updateStreaming(frustum, position);
    if (CStreamTextureManager::Get()->isActive())
        CStreamTextureManager::Get()->Update(isFirstFrame ? 5000000 : 5000);
    PhysicAttributes::UpdateManagedBroadPhase();
    isFirstFrame = false;
    s_lastTime = time;
    s_streamingDoneAlreadyCalled = false;
}
