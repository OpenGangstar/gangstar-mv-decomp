// Reconstructed from Miami retail assembly.
// Spawns an object of the given metatype at the player's position and
// rotation, registers its type, and initialises its physics with the
// player's collision filter. Uncalled virtuals are placeholders.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;
};

class quaternion {
public:
    float X, Y, Z, W;
};
} // namespace core
} // namespace glitch

class PhysicAttributes {
public:
    void Init(unsigned short group, unsigned short mask,
              const glitch::core::vector3d<float>& position);
};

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
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17(); // +68
    virtual void slot18();
    virtual void setType(int type); // +76
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual glitch::core::vector3d<float> getPosition() const; // +92
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void setPosition(const glitch::core::vector3d<float>& position); // +108
    virtual void slot28();
    virtual void setRotation(const glitch::core::quaternion& rotation); // +116
    int GetMetatype();

    static signed char s_type[];

    char unknown4[20];
    PhysicAttributes* physicAttributes; // +24
    char* name;                         // +28
    int unknown32;
    unsigned char objectType; // +36
};

class PlayerBase {
public:
    virtual void slot0();
};

class PlayerState {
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
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual unsigned short getCollisionGroup() const; // +84
    virtual unsigned short getCollisionMask() const; // +88
    virtual glitch::core::vector3d<float> getPosition() const; // +92
    virtual const glitch::core::quaternion& getRotation() const; // +96
};

class Player : public PlayerBase, public PlayerState {
public:
    static Player* s_player;
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    LevelObject* SpawnGameObject(int metatype);
    void AddGameObjectOfType(int type);
};

class SpawnPoint {
public:
    static LevelObject* spawn(int metatype);
};

LevelObject* SpawnPoint::spawn(int metatype)
{
    Player* player = Player::s_player;
    glitch::core::vector3d<float> playerPosition = player->getPosition();
    glitch::core::quaternion rotation = player->getRotation();
    unsigned short group = player->getCollisionGroup();
    unsigned short mask = player->getCollisionMask();
    glitch::core::vector3d<float> position = playerPosition;
    GameObjectManager* gom = GameObjectManager::s_gom;
    LevelObject* object = gom->SpawnGameObject(metatype);
    if (object) {
        gom->AddGameObjectOfType(LevelObject::s_type[object->objectType]);
        object->setType(LevelObject::s_type[object->objectType]);
        object->slot17();
        object->setRotation(rotation);
        object->setPosition(position);
        object->physicAttributes->Init(group, mask, object->getPosition());
        object->GetMetatype();
        delete[] object->name;
        object->name = 0;
    }
    return object;
}
