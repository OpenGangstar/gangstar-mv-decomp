// Reconstructed from Miami retail assembly (no WCH counterpart).

class LevelObject;

class Script {
public:
    enum eState { STATE_0 = 0, STATE_2 = 2 };
    void reset(eState state);
    void update(int elapsed);

    unsigned char unknown00[0x14];
    LevelObject* owner;     // +0x14
};

class Behavior {
public:
    class Child {
    public:
        ~Child();
        void applyTransition(LevelObject* object) const;

    private:
        int unknown00;          // +0x00
        int unknown04;          // +0x04
        int unknown08;          // +0x08
        int* data;              // +0x0c
        Script* transition;     // +0x10
    };
};

Behavior::Child::~Child()
{
    if (data)
        delete[] data;
    data = 0;
}

void Behavior::Child::applyTransition(LevelObject* object) const
{
    if (transition) {
        transition->reset(Script::STATE_2);
        transition->owner = object;
        transition->update(0);
        transition->reset(Script::STATE_0);
    }
}
