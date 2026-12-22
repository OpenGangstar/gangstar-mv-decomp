// Vehicle::notifyCharactersOfDespawn(), Miami reconstruction from retail assembly.
// Clears every character and player reference to a vehicle that is about to despawn, and
// refilters the collision shapes of characters that were riding it.
// Partial ABI views only: virtual slots and fields without a known name are placeholders named
// by slot index or offset.

class b2Shape;

struct b2Body {
    unsigned char unobserved0[100];
    b2Shape* shapeList;                        // +100
};

class b2Shape {
public:
    void* vtable;                              // +0
    int type;                                  // +4
    b2Shape* next;                             // +8
    b2Body* body;                              // +12
};

class b2World {
public:
    void Refilter(b2Shape* shape);
};

class PhysicAttributes {
public:
    static b2World* s_world;
};

class Vehicle;

class LevelObject {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void setTarget(LevelObject* target); // slot 11 (+44)
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual b2Body* GetBody();                 // slot 31 (+124)

    unsigned char unobserved4[8];
    LevelObject* next;                         // +12
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    LevelObject* GetFirst(int type);
    static bool isCharacter(const LevelObject* object);
};

class Character : public LevelObject {
public:
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void setVehicle(Vehicle* vehicle); // slot 66 (+264)
    virtual Vehicle* GetVehicle();             // slot 67 (+268)

    void setTaggedVehicle(Vehicle* vehicle);

    unsigned char unobserved10[0x42c - 0x10];
    b2Shape* groundShape;                      // 0x42c
    unsigned char unobserved430[0x460 - 0x430];
    unsigned int drivingFlags;                 // 0x460
    unsigned char unobserved464[0x4bc - 0x464];
    Vehicle* ridingVehicle;                    // 0x4bc
    unsigned char unobserved4c0[0x560 - 0x4c0];
    LevelObject* targetVehicle;                // 0x560
    unsigned char unobserved564[0x64c - 0x564];
    LevelObject* target;                       // 0x64c
    unsigned char unobserved650[0x6f1 - 0x650];
    bool riding;                               // 0x6f1
    unsigned char unobserved6f2[0x6fc - 0x6f2];
};

class PlayerInterface {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void setHoveredObject(LevelObject* object); // slot 9 (+36)
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual LevelObject* GetHoveredObject();  // slot 17 (+68)
};

class Player : public PlayerInterface, public Character {
public:
    static Player* s_player;
    void _SetTarget(LevelObject* target, bool force);
    void setLastUsedVehicle(Vehicle* vehicle);

    unsigned char unobserved700[4];
    Vehicle* stealVehicle;                     // 0x704
    LevelObject* lastUsedVehicle;              // 0x708
    unsigned char unobserved70c[4];
    Vehicle* enterVehicle;                     // 0x710
};

class Vehicle : public LevelObject {
public:
    void notifyCharactersOfDespawn();

    unsigned char unobserved10[0x114 - 0x10];
    LevelObject* taggedBy;                     // 0x114
};

static inline void refilterShapes(Character* character)
{
    for (b2Shape* shape = character->GetBody()->shapeList; shape; shape = shape->next)
        PhysicAttributes::s_world->Refilter(shape);
}

void Vehicle::notifyCharactersOfDespawn()
{
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        if (!GameObjectManager::isCharacter(object))
            continue;
        Character* character = static_cast<Character*>(object);
        if (this == character->targetVehicle)
            character->targetVehicle = 0;
        if (this == character->target)
            character->target = 0;
        if (character->GetVehicle() == this)
            character->setVehicle(0);
        if (b2Shape* shape = character->groundShape) {
            b2Body* body = shape->body;
            if (GetBody() == body)
                character->groundShape = 0;
        }
        if (taggedBy == character) {
            character->setTaggedVehicle(0);
            character->setTarget(0);
        }
        if (character->ridingVehicle == this) {
            character->riding = false;
            character->ridingVehicle = 0;
            refilterShapes(character);
        }
    }

    Player* player = Player::s_player;
    if (this == player->targetVehicle)
        player->targetVehicle = 0;
    if (this == player->target) {
        player->target = 0;
        player->_SetTarget(0, true);
    }
    if (player->GetHoveredObject() == this) {
        player->setHoveredObject(0);
        player->drivingFlags &= ~2u;
    }
    if (player->enterVehicle == this)
        player->enterVehicle = 0;
    if (player->stealVehicle == this)
        player->stealVehicle = 0;
    if (b2Shape* shape = player->groundShape) {
        b2Body* body = shape->body;
        if (GetBody() == body)
            player->groundShape = 0;
    }
    if (this == player->lastUsedVehicle)
        player->setLastUsedVehicle(0);
    if (player->ridingVehicle == this) {
        player->ridingVehicle = 0;
        player->riding = false;
        refilterShapes(player);
    }
}
