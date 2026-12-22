// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/vehicles/Vehicle.cpp:1008. See src/game/world/WCH-LICENSE.txt.

class Vehicle;

class LevelObject
{
public:
    static signed char s_type[];

    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6();
    virtual void SetTarget(LevelObject* target);
    virtual LevelObject* getTarget();

    char m_pad04[0x0c - 0x04];
    LevelObject* next;          // 0x0c
    char m_pad10[0x24 - 0x10];
    unsigned char m_objectType; // 0x24
};

class GameObjectManager
{
public:
    static GameObjectManager* s_gom;
    LevelObject* GetFirst(int list);
    static bool isVehicle(const LevelObject* object);
};

class Character : public LevelObject
{
public:
    virtual void c9(); virtual void c10(); virtual void c11(); virtual void c12();
    virtual void c13(); virtual void c14(); virtual void c15(); virtual void c16();
    virtual void c17(); virtual void c18(); virtual void c19(); virtual void c20();
    virtual void c21(); virtual void c22(); virtual void c23(); virtual void c24();
    virtual void c25(); virtual void c26(); virtual void c27(); virtual void c28();
    virtual void c29(); virtual void c30(); virtual void c31(); virtual void c32();
    virtual void c33(); virtual void c34(); virtual void c35(); virtual void c36();
    virtual void c37(); virtual void c38(); virtual void c39(); virtual void c40();
    virtual void c41(); virtual void c42(); virtual void c43(); virtual void c44();
    virtual void c45(); virtual void c46(); virtual void c47(); virtual void c48();
    virtual void c49(); virtual void c50(); virtual void c51(); virtual void c52();
    virtual void c53(); virtual void c54(); virtual void c55(); virtual void c56();
    virtual void c57(); virtual void c58(); virtual void c59(); virtual void c60();
    virtual void c61(); virtual void c62(); virtual void c63(); virtual void c64();
    virtual void c65();
    virtual void setVehicle(Vehicle* vehicle);
    virtual Vehicle* getVehicle();

    char m_pad25[0x560 - 0x25];
    Vehicle* lastHitVehicle;    // 0x560
    char m_pad564[0x64c - 0x564];
    Vehicle* chaseVehicle;      // 0x64c
};

class Vehicle : public LevelObject
{
public:
    void cleanTargets();

    char m_pad25[0x74 - 0x25];
    Vehicle* aiTarget;          // 0x74
};

void Vehicle::cleanTargets()
{
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next)
    {
        if (LevelObject::s_type[object->m_objectType] == 8)
        {
            Character* character = static_cast<Character*>(object);
            if (this == static_cast<LevelObject*>(character->chaseVehicle))
                character->chaseVehicle = 0;
            if (this == static_cast<LevelObject*>(character->lastHitVehicle))
                character->lastHitVehicle = 0;
            if (this == character->getVehicle())
                character->setVehicle(0);
            if (this == character->getTarget())
                character->SetTarget(0);
        }
        else if (GameObjectManager::isVehicle(object))
        {
            Vehicle* other = static_cast<Vehicle*>(object);
            if (this == static_cast<LevelObject*>(other->aiTarget))
                other->aiTarget = 0;
        }
    }
}
