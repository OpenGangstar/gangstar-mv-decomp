// Reconstructed from Miami retail assembly.
// GS3DStuff::checkPickableProximity: walk the game object list and pick up
// every pickable item (LevelObject class 24) close enough to the player.
// The pickup radius is 300 while the player is in a vehicle, otherwise 100
// for items flagged 0x200 (whose reference point is also lowered by 75) and
// 200 for the rest. Squared distances are compared. Field and slot names
// are inferred from use.

namespace glitch {
namespace core {
template <typename T>
struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T X;
    T Y;
    T Z;
};
}
}

class Positioned {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual glitch::core::vector3d<float> getPosition();   // slot 23
};

class LevelObject : public Positioned {
public:
    static signed char s_type[];

    unsigned short flags;          // +0x04
    unsigned char unknown6[0xc - 6];
    LevelObject* next;             // +0x0c
    unsigned char unknown10[0x24 - 0x10];
    unsigned char typeId;          // +0x24
};

class Item : public LevelObject {
public:
    void pickup();
};

class Character : public Positioned {
public:
    bool isInAVehicle() const;
};

class PlayerPrimary {
public:
    virtual void p0();
};

class Player : public PlayerPrimary, public Character {
public:
    static Player* s_player;
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    LevelObject* GetFirst(int list);
};

class GS3DStuff {
public:
    static void checkPickableProximity();
};

enum { CLASS_ITEM = 24 };

void GS3DStuff::checkPickableProximity()
{
    LevelObject* object = GameObjectManager::s_gom->GetFirst(0);
    while (object) {
        LevelObject* next = object->next;
        if (LevelObject::s_type[object->typeId] == CLASS_ITEM) {
            const float heightOffset = (object->flags & 0x200) ? 75.0f : 0.0f;
            float radiusSq;
            if (Player::s_player->isInAVehicle())
                radiusSq = 300.0f * 300.0f;
            else if (object->flags & 0x200)
                radiusSq = 100.0f * 100.0f;
            else
                radiusSq = 200.0f * 200.0f;

            glitch::core::vector3d<float> playerPosition = Player::s_player->getPosition();
            glitch::core::vector3d<float> itemPosition = object->getPosition();
            itemPosition.Z -= heightOffset;
            if (radiusSq > (playerPosition - itemPosition).getLengthSQ())
                static_cast<Item*>(object)->pickup();
        }
        object = next;
    }
}
