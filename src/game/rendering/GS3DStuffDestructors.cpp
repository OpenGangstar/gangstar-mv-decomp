// Reconstructed from Miami retail assembly.
//
// StateBase and IEventReceiver are header-inline (weak vtables in retail); the
// inlined base destructors emit their weak vtables and virtuals as uncredited
// extra definitions linked at retail addresses. GS3DStuff's key function is
// declared elsewhere, so its own vtable stays external.

class StateMachine;
class IEvent;
class EventManager;

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent* event, const EventManager* manager) = 0;
};

class EventManager {
public:
    void detach(int type, IEventReceiver* receiver);
    static EventManager* s_eventManager;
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
};

GS3DStuff::~GS3DStuff()
{
    EventManager::s_eventManager->detach(4, this);
}
