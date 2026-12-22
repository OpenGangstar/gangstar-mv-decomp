// Adapted from gangstar-wch-decomp 69988911, src/game/app/GSLoading.cpp:39-89. See src/game/world/WCH-LICENSE.txt.
// GSLoading's static loaded flag accessors and its constructor/destructor
// vtable stores. The vtables and the flag are defined elsewhere and reached
// through the GOT.

class StateMachine;

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine*);
};

class GSLoading : public StateBase {
public:
    static bool isGameLoaded();
    static void setGameLoaded(bool loaded);

    virtual void ctor(const StateMachine* machine);
    GSLoading();
    virtual ~GSLoading();

private:
    static bool s_bGameLoaded;
};

bool GSLoading::isGameLoaded()
{
    return s_bGameLoaded;
}

void GSLoading::setGameLoaded(bool loaded)
{
    s_bGameLoaded = loaded;
}

GSLoading::GSLoading() {}

GSLoading::~GSLoading() {}
