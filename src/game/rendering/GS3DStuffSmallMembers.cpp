// Reconstructed from Miami retail assembly.

class StateMachine;
class IEvent;
class EventManager;
class LevelObject;

class GameObjectManager {
public:
    void despawn(LevelObject* object);
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent* event, const EventManager* manager) = 0;
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine*) {}
    virtual void dtor(const StateMachine*) {}
    virtual void pause(const StateMachine*) {}
    virtual void resume(const StateMachine*) {}
    virtual void update(StateMachine*) {}
    virtual void draw(const StateMachine*) {}
    virtual void draw2d(const StateMachine*) {}
    virtual void sleep(const StateMachine*) {}
    virtual void wakeup(const StateMachine*) {}
    virtual bool IsKindOf(int) { return false; }
    virtual bool isDrawable() { return true; }
};

void operator delete(void*) throw();

class GS3DStuff : public StateBase, public IEventReceiver {
public:
    GS3DStuff();
    virtual void ctor(const StateMachine*);
    virtual ~GS3DStuff();
    virtual void dtor(const StateMachine*);
    virtual void resume(const StateMachine*);
    virtual void update(StateMachine*);
    virtual void draw(const StateMachine*);
    virtual void draw2d(const StateMachine*);
    virtual void wakeup(const StateMachine*);
    virtual bool isDrawable();
    virtual void onEvent(const IEvent* event, const EventManager* manager);

    static void forceDespawn(LevelObject* object);
    void streamingDraw2d();

    static void streamingInit();

    static GameObjectManager* gom;
    static int s_streamingState;
    static int s_streamingTimer;
    static int s_streamingDuration;

private:
    unsigned char unknown8[8];
    bool m_flag16;      // +16
    bool m_drawable;    // +17
    int m_value20;      // +20
};

GS3DStuff::GS3DStuff()
    : m_flag16(false), m_drawable(false), m_value20(0)
{
}

void GS3DStuff::forceDespawn(LevelObject* object)
{
    gom->despawn(object);
}

void GS3DStuff::draw2d(const StateMachine*)
{
    if (s_streamingState)
        streamingDraw2d();
}

class CHudManager {
public:
    void show();
    static CHudManager* s_hudManager;
};

class TouchScreenBase {
public:
    void clear();
    static TouchScreenBase* s_touchScreenBase;
};

class GSMainMenu;

class StateMachine {
public:
    static StateMachine* getInstance();
    template <class T> T* pushState();
};

void GS3DStuff::ctor(const StateMachine*)
{
    CHudManager::s_hudManager->show();
    TouchScreenBase::s_touchScreenBase->clear();
    StateMachine::getInstance()->pushState<GSMainMenu>();
}

void GS3DStuff::streamingInit()
{
    s_streamingState = 3;
    s_streamingTimer = 0;
    s_streamingDuration = 500;
}
