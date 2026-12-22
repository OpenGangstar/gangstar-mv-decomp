// Miami ScriptManager::findObject reconstruction.
// WCH reference: games/gangstar-wch/src/game/scripting/ScriptManager.cpp.
// Miami's findObject is static. It resolves "Player" and "Me", then asks
// the game-object manager, and finally matches the default and the
// current player by name. It returns the Character part (+4) of a player.
// MIT reference notice: src/game/world/WCH-LICENSE.txt.

extern "C" int strcmp(const char*, const char*);

class LevelObject {
};

class Character : public LevelObject {
public:
    unsigned char unknown00[28];
    const char* name;                       // +28 (Player +32)
};

class SavePositionInterface {
public:
    void* unknown00;
};

class Player : public SavePositionInterface, public Character {
public:
    static Player* s_player;
    static Player* s_defaultPlayer;
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    LevelObject* GetGameObjectByName(const char* name, bool respawnDead) const;
};

static const char scriptFindPlayer[] = "Player";
static const char scriptFindMe[] = "Me";

class ScriptManager {
public:
    static LevelObject* s_me;
    static LevelObject* findObject(const char* name);
};

LevelObject* ScriptManager::findObject(const char* name)
{
    if (strcmp(name, scriptFindPlayer) == 0)
        return Player::s_player;
    if (strcmp(name, scriptFindMe) == 0)
        return s_me;

    LevelObject* object = GameObjectManager::s_gom->GetGameObjectByName(name, false);
    if (object)
        return object;
    Player* player = Player::s_defaultPlayer;
    if (strcmp(player->name, name) == 0)
        return static_cast<Character*>(player);
    player = Player::s_player;
    if (strcmp(player->name, name) == 0)
        return static_cast<Character*>(player);
    return object;
}
