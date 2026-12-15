// Miami Vehicle::startChase, reconstructed from the pinned Miami listing
// (no WCH counterpart). Observed offsets: chase target +0x74, state flags
// +0x180, speeds +0x29c/+0x2a0. Flag names describe observed use only.
extern "C" long lrand48();

#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

class LevelObject {
public:
    VSLOT10(0) VSLOT10(1) VSLOT10(2) VSLOT10(3) VSLOT10(4) VSLOT10(5)
    VSLOT(60) VSLOT(61) VSLOT(62) VSLOT(63) VSLOT(64) VSLOT(65) VSLOT(66)
    virtual LevelObject* getVehicle(); // vtable +0x10c
};

class Character : public LevelObject {
public:
    bool isInAVehicle() const;
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
};

enum {
    VEHICLE_FLAG_SPEED_SET = 0x1000,
    VEHICLE_FLAG_CHASE_LEFT = 0x100000,
    VEHICLE_FLAG_CHASE_RIGHT = 0x200000,
    VEHICLE_FLAG_CHASING = 0x400000,
    VEHICLE_FLAG_KEEP_SPEED = 0x20000000
};

class Vehicle : public LevelObject {
public:
    void startChase(LevelObject* target);
    void setSpeed();
    void setTargetSpeed(float speed)
    {
        if (!(m_flags & VEHICLE_FLAG_KEEP_SPEED))
            m_targetSpeed = speed;
        m_flags |= VEHICLE_FLAG_SPEED_SET;
    }

    unsigned char pad0[0x74 - 4];
    LevelObject* m_chaseTarget;
    unsigned char pad1[0x180 - 0x78];
    unsigned int m_flags;
    unsigned char pad2[0x29c - 0x184];
    float m_targetSpeed;
    float m_maxSpeed;
};

void Vehicle::startChase(LevelObject* target)
{
    if (target && GameObjectManager::isCharacter(target)
        && static_cast<Character*>(target)->isInAVehicle())
        m_chaseTarget = target->getVehicle();
    else
        m_chaseTarget = target;
    m_flags |= VEHICLE_FLAG_CHASING;
    m_flags |= !(lrand48() & 1) ? VEHICLE_FLAG_CHASE_RIGHT : VEHICLE_FLAG_CHASE_LEFT;
    setTargetSpeed(m_maxSpeed);
    setSpeed();
}
