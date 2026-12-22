// Reconstructed from Miami retail assembly.
// GS3DStuff::forceDespawn: walk the game object manager's object list and
// despawn every object whose class (LevelObject::s_type, indexed by the
// object's type id) equals the requested category. An object is skipped
// unless its flags allow despawning (0x800 when it has the +0x1c link,
// otherwise any of 0x890), and the three objects referenced by the player
// (+0x704, +0x708, +0x710) are never despawned. despawn returns the next
// object in the list. Field names are inferred from use.

class LevelObject {
public:
    static signed char s_type[];

    unsigned char unknown0[4];
    unsigned short flags;          // +0x04
    unsigned char unknown6[0xc - 6];
    LevelObject* next;             // +0x0c
    unsigned char unknown10[0x1c - 0x10];
    void* link;                    // +0x1c
    unsigned char unknown20[0x24 - 0x20];
    unsigned char typeId;          // +0x24
};

class GameObjectManager {
public:
    LevelObject* GetFirst(int list);
    LevelObject* despawn(LevelObject* object);
};

class Player {
public:
    static Player* s_player;

    unsigned char unknown0[0x704];
    LevelObject* protectedA;       // +0x704
    LevelObject* protectedB;       // +0x708
    unsigned char unknown70c[0x710 - 0x70c];
    LevelObject* protectedC;       // +0x710
};

class GS3DStuff {
public:
    static GameObjectManager* gom;
    static void forceDespawn(int category);
};

void GS3DStuff::forceDespawn(int category)
{
    LevelObject* object = gom->GetFirst(0);
    Player* player = Player::s_player;
    LevelObject* next;
    for (; object; object = next) {
        next = object->next;
        if (category != LevelObject::s_type[object->typeId])
            continue;
        if (object->link) {
            if (!(object->flags & 0x800))
                continue;
        } else if (!(object->flags & 0x890)) {
            continue;
        }
        if (object == player->protectedC || object == player->protectedA
            || object == player->protectedB)
            continue;
        next = gom->despawn(object);
    }
}
