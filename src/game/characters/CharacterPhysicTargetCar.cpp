// Character::cleanPhysic, Player::justStoleCar and Player::_SetTarget.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only: no virtual classes are declared, so no vtable is
// emitted; field names are provisional.

class Character;

class LevelObject {
public:
    static signed char s_type[];

    unsigned char unknown0[0x24];
    unsigned char type;             // +36
};

class NPC {
public:
    void notifyTargeted(bool targeted, Character* by);
};

class Lock {
public:
    static Lock* getInstance();
    void setTarget(LevelObject* target);
};

class AchievementManager {
public:
    void recordAllCar(int car);
    void recordCarStolen(int car);
    static AchievementManager* s_achievementManager;
};

struct DriverView {
    unsigned char unknown0[0x584];
    unsigned int movementFlags;     // +0x584
};

class Vehicle {
public:
    int getcarAchievementID();
    bool getHasBeenStolen();
    void setHasBeenStolen();
    void resetPreviousPos();

    unsigned char unknown0[0x180];
    unsigned int flags;             // +0x180
    unsigned char unknown384[0x280 - 0x184];
    DriverView* driver;             // +0x280
};

class Box2DUserInfo {
public:
    ~Box2DUserInfo();
    static void Free(void* pointer);
};

class b2Body {
public:
    void* GetUserData() { return m_userData; }
    void SetUserData(void* data) { m_userData = data; }

private:
    unsigned char unknown0[0x90];
    void* m_userData;               // +144
};

class b2World {
public:
    void DestroyBody(b2Body* body);
};

class PhysicAttributes {
public:
    ~PhysicAttributes();
    void ResetPlaneGrounds();
    static b2World* s_world;
};

class Character {
public:
    void cleanPhysic();
    void removeCollisions();
    bool isPlayer() const;

private:
    unsigned char unknown0[0x18];
    PhysicAttributes* physics;      // +24
    unsigned char unknown28[0x550 - 0x1c];
    b2Body* body;                   // +0x550
};

class Player {
public:
    void justStoleCar(Vehicle* car);
    void _SetTarget(LevelObject* target, bool force);

private:
    Character* character() { return (Character*)((unsigned char*)this + 4); }

    unsigned char unknown0[0x650];
    LevelObject* target;            // +0x650
    unsigned char unknown654[0x67a - 0x654];
    bool hasTarget;                 // +0x67a
};

void Character::cleanPhysic()
{
    removeCollisions();
    if (physics)
        physics->ResetPlaneGrounds();
    if (!isPlayer()) {
        if (body) {
            Box2DUserInfo* info = (Box2DUserInfo*)body->GetUserData();
            if (info) {
                info->~Box2DUserInfo();
                Box2DUserInfo::Free(info);
                body->SetUserData(0);
            }
            PhysicAttributes::s_world->DestroyBody(body);
            body = 0;
        }
        if (physics) {
            delete physics;
            physics = 0;
        }
    }
}

void Player::justStoleCar(Vehicle* car)
{
    if (!car)
        return;
    AchievementManager* achievements = AchievementManager::s_achievementManager;
    achievements->recordAllCar(car->getcarAchievementID());
    if (!car->getHasBeenStolen() && !(car->flags & 0x10000))
        achievements->recordCarStolen(car->getcarAchievementID());
    car->setHasBeenStolen();
    car->resetPreviousPos();
    DriverView* driver = car->driver;
    if (driver && !(driver->movementFlags & 4))
        driver->movementFlags &= ~0x800000;
}

void Player::_SetTarget(LevelObject* newTarget, bool)
{
    if (target && LevelObject::s_type[target->type] == 8)
        ((NPC*)target)->notifyTargeted(false, character());
    target = newTarget;
    hasTarget = newTarget != 0;
    if (hasTarget && __builtin_expect(LevelObject::s_type[newTarget->type] == 8, 0))
        ((NPC*)newTarget)->notifyTargeted(true, character());
    Lock::getInstance()->setTarget(target);
}
