// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/vehicles/Vehicle.cpp:4337. See src/game/world/WCH-LICENSE.txt.
// NONMATCHING: Vehicle::disable 0x34e660; see VehicleDisable.md.

class Vehicle;

class LevelObject
{
public:
    bool isEnabled() const;
    void disable();
};

class Character
{
public:
    virtual void c0();
    virtual void c1();
    virtual void c2();
    virtual void c3();
    virtual void c4();
    virtual void c5();
    virtual void c6();
    virtual void c7();
    virtual void c8();
    virtual void c9();
    virtual void c10();
    virtual void setLockedVehicle(Vehicle* vehicle);    // +0x2c
    virtual Vehicle* getLockedVehicle();                // +0x30
    virtual void c13();
    virtual void c14();
    virtual void c15();
    virtual void c16();
    virtual void c17();
    virtual void c18();
    virtual void c19();
    virtual void c20();
    virtual void c21();
    virtual void c22();
    virtual void c23();
    virtual void c24();
    virtual void c25();
    virtual void c26();
    virtual void c27();
    virtual void c28();
    virtual void c29();
    virtual void c30();
    virtual void c31();
    virtual void c32();
    virtual void c33();
    virtual void c34();
    virtual void c35();
    virtual void c36();
    virtual void c37();
    virtual void c38();
    virtual void c39();
    virtual void c40();
    virtual void c41();
    virtual void c42();
    virtual void c43();
    virtual void c44();
    virtual void c45();
    virtual void c46();
    virtual void c47();
    virtual void c48();
    virtual void c49();
    virtual void c50();
    virtual void c51();
    virtual void c52();
    virtual void c53();
    virtual void c54();
    virtual void c55();
    virtual void c56();
    virtual void c57();
    virtual void c58();
    virtual void c59();
    virtual void c60();
    virtual void c61();
    virtual void c62();
    virtual void c63();
    virtual void c64();
    virtual void c65();
    virtual void c66();
    virtual void c67();
    virtual void c68();
    virtual void c69();
    virtual void c70();
    virtual void c71();
    virtual void c72();
    virtual void c73();
    virtual void c74();
    virtual void c75();
    virtual void c76();
    virtual void c77();
    virtual void c78();
    virtual void c79();
    virtual void c80();
    virtual void c81();
    virtual void c82();
    virtual void c83();
    virtual void c84();
    virtual void c85();
    virtual void c86();
    virtual void c87();
    virtual void c88();
    virtual void c89();
    virtual void c90();
    virtual void c91();
    virtual void c92();
    virtual void c93();
    virtual void c94();
    virtual void c95();
    virtual void c96();
    virtual void c97();
    virtual void setAnimation(int anim, float speed, bool loop, int blend, int priority, bool force); // +0x188

    bool isInAVehicle() const;
    bool isCurrentPlayer() const;

    char m_pad04[0x1c - 0x04];
    void* m_spawnState;                 // 0x1c, a pointer (unnamed)
};

class PlayerBase
{
public:
    virtual void p0();
    virtual void p1();
    virtual void p2();
    virtual void p3();
    virtual void p4();
    virtual void p5();
    virtual void p6();
    virtual void p7();
    virtual void p8();
    virtual void p9();
    virtual void p10();
    virtual void p11();
    virtual void p12();
    virtual void p13();
    virtual void p14();
    virtual void p15();
    virtual void p16();
    virtual Vehicle* getVehicle();      // +0x44
    virtual void p18();
    virtual void p19();
    virtual void p20();
    virtual void p21();
    virtual void p22();
    virtual void p23();
    virtual void exitVehicle(bool instant); // +0x60
};

class Player : public PlayerBase, public Character
{
public:
    static Player* s_player;

    Character* asCharacter() { return this; }

    char m_pad24[0x588 - 0x24];
    unsigned int m_stateFlags;          // 0x588
};

class MiniMap
{
public:
    void setFollowedObject(Character* object) { m_followed = object; }

    char m_pad0[0x64];
    Character* m_followed;              // 0x64
};

class CHudManager
{
public:
    static CHudManager* s_hudManager;

    char m_pad0[0x9c];
    MiniMap* m_minimap;                 // 0x9c
};

class CameraManager
{
public:
    static CameraManager* getInstance();
    void enterMode(int mode, LevelObject* target, float blend, bool instant);
};

class GameObjectManager
{
public:
    static GameObjectManager* s_gom;
    void despawn(LevelObject* object);
};

class Vehicle : public LevelObject
{
public:
    virtual void v0();
    virtual void v1();
    virtual void v2();
    virtual void v3();
    virtual void v4();
    virtual void v5();
    virtual void v6();
    virtual void v7();
    virtual void v8();
    virtual void v9();
    virtual void v10();
    virtual void v11();
    virtual void v12();
    virtual void v13();
    virtual void v14();
    virtual void v15();
    virtual void v16();
    virtual void v17();
    virtual void v18();
    virtual void v19();
    virtual void v20();
    virtual void v21();
    virtual void v22();
    virtual void v23();
    virtual void v24();
    virtual void v25();
    virtual void v26();
    virtual void v27();
    virtual void v28();
    virtual void v29();
    virtual void v30();
    virtual void v31();
    virtual void v32();
    virtual void v33();
    virtual void v34();
    virtual void v35();
    virtual void v36();
    virtual void v37();
    virtual void v38();
    virtual void v39();
    virtual void v40();
    virtual void Stop();                // +0xa4
    virtual void v42();
    virtual void v43();
    virtual void v44();
    virtual void clean();               // +0xb4

    void disable();
    void tagForKill(bool kill);
    void notifyCharactersOfDespawn();
    void stopSiren();
    void _cleanupSounds(bool all);
    void repair(bool full);

    char m_pad04[0x74 - 0x04];
    Vehicle* aiTarget;                  // 0x74
    char m_pad78[0x180 - 0x78];
    unsigned int m_flags180;            // 0x180
    char m_pad184[0x280 - 0x184];
    Character* m_driver;                // 0x280

    Character* getDriver() const { return m_driver; }
};

void Vehicle::disable()
{
    if (!isEnabled())
        return;
    if (m_flags180 & 0x02000000u)
        tagForKill(false);

    Player* player = Player::s_player;
    Character* character = player->asCharacter();
    if (this == player->getVehicle())
    {
        CHudManager* hud = CHudManager::s_hudManager;
        if (hud->m_minimap)
            hud->m_minimap->setFollowedObject(character);
        if (character->isInAVehicle() || static_cast<int>(player->m_stateFlags << 15) < 0)
        {
            player->exitVehicle(false);
            character->setAnimation(83, 1.0f, false, 6, 125, false);
            hud = CHudManager::s_hudManager;
            if (hud->m_minimap)
                hud->m_minimap->setFollowedObject(character);
        }
        else
        {
            CameraManager::getInstance()->enterMode(0, reinterpret_cast<LevelObject*>(character), 0.3f, false);
        }
    }
    if (this == character->getLockedVehicle())
        character->setLockedVehicle(0);

    notifyCharactersOfDespawn();
    stopSiren();
    _cleanupSounds(true);
    repair(false);
    Stop();
    clean();

    Character* driver = getDriver();
    if (driver)
    {
        if (driver != character)
        {
            if (driver->m_spawnState)
            {
                if (driver->isCurrentPlayer())
                    static_cast<Player*>(driver)->exitVehicle(true);
            }
            else
            {
                GameObjectManager::s_gom->despawn(reinterpret_cast<LevelObject*>(driver));
            }
        }
    }
    aiTarget = 0;
    LevelObject::disable();
}
