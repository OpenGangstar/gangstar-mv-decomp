// Player deleting destructor (D0).
// Reconstructed from Miami retail assembly.
// Only D0 is selected. Defining the destructor also emits D1 and D2. Their
// bodies are not reconstructed here (the base destructor call stands in for
// them). The generic GOT profile links them as uncredited extra definitions at
// their retail addresses, so D0's call to D1 resolves exactly as in retail.
// An undefined virtual comes first in each class, so no vtable is emitted.

class LevelObject {
public:
    virtual void levelObjectKeyFunction();
    virtual ~LevelObject();

    unsigned char unknown4[976 - 4];
};

class IEventReceiver {
public:
    virtual void eventReceiverKeyFunction();
    virtual ~IEventReceiver() {}
};

class Character : public LevelObject, public IEventReceiver {
public:
    virtual void characterKeyFunction();
    virtual ~Character();
};

class MarkerInterface {
public:
    virtual int getMarkerType();
};

// Character sits at Player+4 and its IEventReceiver at Player+980, so GCC
// emits the ARM this-adjusting thunks _ZThn4_ and _ZThn980_ with D1 and D0.
class Player : public MarkerInterface, public Character {
public:
    virtual void playerKeyFunction();
    virtual ~Player();
};

Player::~Player()
{
}
