// Reconstructed from Miami retail assembly. Simple Vehicle (and Wheel)
// members: empty hooks, constant answers and field accessors.
// Vehicle offsets used here:
//   +0x126 low-vehicle flag, +0x150 left door node, +0x160 skin mesh,
//   +0x174 turning-right flag, +0x178 turn intensity, +0x17c motion pitch,
//   +0x21c stolen flag, +0x220 AI destination, +0x250 body,
//   +0x280 driver, +0x2a0 max speed, +0x39c health, +0x3a0 achievement id.
// Virtual slot 41 (+164) is the chase-clearing hook used by stopChase.

namespace glitch { namespace scene {
class ISceneNode;
class ITimelineController;
} }

class LevelObject;
class Character;
class b2Body;

class Wheel {
public:
    void setHand(bool hand);
};

void Wheel::setHand(bool) {}

class Vehicle {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual void unknownSlot17();
    virtual void unknownSlot18();
    virtual void unknownSlot19();
    virtual void unknownSlot20();
    virtual void unknownSlot21();
    virtual void unknownSlot22();
    virtual void unknownSlot23();
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual void unknownSlot26();
    virtual void unknownSlot27();
    virtual void unknownSlot28();
    virtual void unknownSlot29();
    virtual void unknownSlot30();
    virtual void unknownSlot31();
    virtual void unknownSlot32();
    virtual void unknownSlot33();
    virtual void unknownSlot34();
    virtual void unknownSlot35();
    virtual void unknownSlot36();
    virtual void unknownSlot37();
    virtual void unknownSlot38();
    virtual void unknownSlot39();
    virtual void unknownSlot40();
    virtual void clearChase();              // +164

    void loadExtraNodeElements();
    void spinWheels(float speed);
    void removeWheelCollisions();
    void enableBackfaceCulling(bool enable);
    void AddTurboSounds();
    void Init4CylTurboSounds();
    void _resetLights();
    int getTargetingOffset() const;
    bool shouldOverrideCharacterTurn() const;
    bool shouldOverrideCharacterLean() const;
    bool hasWheels() const;
    b2Body* getBody() const;
    void motionPitch(float pitch);
    float getTurnIntensity() const;
    int getMaxSpeed() const;
    void aiSetDestination(LevelObject* destination);
    LevelObject* aiGetDestination() const;
    glitch::scene::ISceneNode* getSkinMesh();
    bool isLeftDoor(int door) const;
    bool isLeftDoor(const glitch::scene::ISceneNode* node) const;
    bool isLowVehicle() const;
    void setDriver(Character* driver);
    bool getHasBeenStolen();
    void setHasBeenStolen();
    int getcarAchievementID();
    bool isDead() const;
    void stopChase();
    float turningRight() const;
    void postExplosion();

private:
    unsigned char unknown004[0x126 - 0x004];
    bool lowVehicle;                        // +0x126
    unsigned char unknown127[0x150 - 0x127];
    glitch::scene::ISceneNode* leftDoorNode; // +0x150
    unsigned char unknown154[0x160 - 0x154];
    glitch::scene::ISceneNode* skinMesh;    // +0x160
    unsigned char unknown164[0x174 - 0x164];
    unsigned char turningRightFlag;         // +0x174
    unsigned char unknown175[0x178 - 0x175];
    float turnIntensity;                    // +0x178
    float pitch;                            // +0x17c
    unsigned char unknown180[0x21c - 0x180];
    bool stolen;                            // +0x21c
    unsigned char unknown21d[0x220 - 0x21d];
    LevelObject* destination;               // +0x220
    unsigned char unknown224[0x250 - 0x224];
    b2Body* body;                           // +0x250
    unsigned char unknown254[0x280 - 0x254];
    Character* driver;                      // +0x280
    unsigned char unknown284[0x2a0 - 0x284];
    int maxSpeed;                           // +0x2a0
    unsigned char unknown2a4[0x39c - 0x2a4];
    int health;                             // +0x39c
    int achievementId;                      // +0x3a0
};

void Vehicle::loadExtraNodeElements() {}
void Vehicle::spinWheels(float) {}
void Vehicle::removeWheelCollisions() {}
void Vehicle::enableBackfaceCulling(bool) {}
void Vehicle::AddTurboSounds() {}
void Vehicle::Init4CylTurboSounds() {}
void Vehicle::_resetLights() {}
int Vehicle::getTargetingOffset() const { return 100; }
bool Vehicle::shouldOverrideCharacterTurn() const { return false; }
bool Vehicle::shouldOverrideCharacterLean() const { return false; }
bool Vehicle::hasWheels() const { return true; }
b2Body* Vehicle::getBody() const { return body; }
void Vehicle::motionPitch(float value) { pitch = value; }
float Vehicle::getTurnIntensity() const { return turnIntensity; }
int Vehicle::getMaxSpeed() const { return maxSpeed; }
void Vehicle::aiSetDestination(LevelObject* object) { destination = object; }
LevelObject* Vehicle::aiGetDestination() const { return destination; }
glitch::scene::ISceneNode* Vehicle::getSkinMesh() { return skinMesh; }
bool Vehicle::isLeftDoor(int door) const { return door == 1; }
bool Vehicle::isLeftDoor(const glitch::scene::ISceneNode* node) const { return leftDoorNode == node; }
bool Vehicle::isLowVehicle() const { return lowVehicle; }
void Vehicle::setDriver(Character* character) { driver = character; }
bool Vehicle::getHasBeenStolen() { return stolen; }
void Vehicle::setHasBeenStolen() { stolen = true; }
int Vehicle::getcarAchievementID() { return achievementId; }
bool Vehicle::isDead() const { return health <= 0; }
void Vehicle::stopChase() { clearChase(); }
float Vehicle::turningRight() const { return turningRightFlag; }

void VehicleExplosionAnimCallback(glitch::scene::ITimelineController*, void* user)
{
    static_cast<Vehicle*>(user)->postExplosion();
}
