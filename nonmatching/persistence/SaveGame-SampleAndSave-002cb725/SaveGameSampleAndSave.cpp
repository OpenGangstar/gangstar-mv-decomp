// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/SaveGame.cpp:300-433, SaveGame.h, Persistence.h,
// Stream.h, DataStream.h and the supporting game interfaces.
// The MIT notice is in src/game/world/WCH-LICENSE.txt.

// Private partial ARM ABI views. Opaque ranges stand for unobserved fields.
class Stream {
public:
    Stream();
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void*, int) = 0;
    virtual int Write(const void*, int) = 0;
    virtual void Seek(int, int) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream&, int);
    virtual int Peek(void*, int);
protected:
    bool isOpen;
};

// Same embedded storage hypothesis as Miami FileStreamLoad.cpp.
struct NativeFileStorage {
    unsigned int streamState[0x20 / 4];
    char path[0x400];
    unsigned int pathFlags;
    unsigned int implementationState[(0x564 - 0x424) / 4];
    void* implementation;
};

class FileStream : public Stream {
public:
    FileStream(const char* name, int flags);
    virtual ~FileStream();
    virtual void Close();
    virtual int Read(void*, int);
    virtual int Write(const void*, int);
    virtual void Seek(int, int);
    virtual int Tell() const;
    bool IsValid() const;
private:
    NativeFileStorage file;
    void* alternateFile;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };
    DataStream(Stream&, endian);
    virtual ~DataStream() {}
    virtual int Read(void*, int);
    virtual int Write(const void*, int);
    virtual void Seek(int, int);
    virtual int Tell() const;
private:
    Stream* stream;
    bool swapBytes;
};

class Persistence {
public:
    struct Block {
        virtual ~Block() {}
        virtual void Read(DataStream*);
        virtual void Write(DataStream*) const;
        virtual int Size() const;
        int id;
        int payloadSize;
    };

    struct BlockInt : Block {
        virtual ~BlockInt() {}
        virtual void Read(DataStream*);
        virtual void Write(DataStream*) const;
        virtual int Size() const;
        int value;
    };

    struct BlockIntPair : Block {
        virtual ~BlockIntPair() {}
        virtual void Read(DataStream*);
        virtual void Write(DataStream*) const;
        virtual int Size() const;
        int first, second;
    };

    virtual ~Persistence();
    void SetDataStream(DataStream*);
    bool WriteBlock(const Block&);
private:
    DataStream* stream;
};

// Only the two range pointers are used. The third word is unobserved here.
template <class T> struct SaveRange {
    T* begin;
    T* end;
    void* unknown;
    unsigned int size() const { return end - begin; }
    T* getEnd() const { return end; }
};

class SaveGame : public Persistence {
public:
    struct BlockV3D : Block {
        virtual ~BlockV3D() {}
        virtual void Read(DataStream*);
        virtual void Write(DataStream*) const;
        virtual int Size() const;
        float x, y, z;
    };
    struct BlockAmmo : Block {
        virtual ~BlockAmmo() {}
        virtual void Read(DataStream*);
        virtual void Write(DataStream*) const;
        virtual int Size() const;
        int type, context, count;
    };
    struct BlockWeapon : Block {
        virtual ~BlockWeapon() {}
        virtual void Read(DataStream*);
        virtual void Write(DataStream*) const;
        virtual int Size() const;
        int weaponId, context, clipSize, clip;
        char locked;
    };

    virtual ~SaveGame();
    bool SampleAndSave(const char* name);
    static SaveRange<int> s_missionInterLockID;
    static SaveRange<int> s_missionInterLockValue;
};

struct GSLoading { static bool isGameLoaded(); };
struct GSFailure {
    static unsigned char s_bCutsceneDie, s_bCutsceneBusted, s_bCutsceneMissionFailed;
};
struct CControlManager { static unsigned char s_cameraTutorial, s_sniperTutorial; };
struct WantedLevelManager { static unsigned char s_bTutoWantedLevel; };
struct Moto { static unsigned char s_motoTutorial; };
struct Helicopter { static unsigned char s_helicopterTutorial; };

struct Mission { int* getMissionMasks(); };
struct StoryManager {
    static StoryManager* getInstance();
    unsigned int unknown;
    Mission* mission;
};

struct Script {
    enum eType { Type0 = 0 };
    Script* getParent() const;
    int getState() const;
    unsigned int unknown[0x20 / 4];
    int context;
};

struct ScriptManager {
    static unsigned char s_bTutoCallContact;
    static ScriptManager* getInstance();
    Script* getScript(int, Script::eType) const;
    unsigned int unknown[0x2f8 / 4];
    int scriptCount;
    unsigned int gap[(0x3b0 - 0x2fc) / 4];
    int maskCount;
};

struct AchievementManager {
    struct Stat {
        int getValue() const;
        unsigned int words[0x1c / 4];
    };
    struct Achievement {
        unsigned int unknown[0x14 / 4];
        unsigned int flags;
    };
    static AchievementManager* s_achievementManager;
    static int s_achievementCount, s_statCount;
    static int getStatCount() { return s_statCount; }
    static int getAchievementCount() { return s_achievementCount; }
    static Stat* s_stats;
    Achievement* getAchievementFromID(int) const;
};

struct Item {
    static SaveRange<Item*> s_carCollectibles, s_boatCollectibles;
    int getId() const;
    unsigned int unknown[0x64 / 4];
    unsigned char field64;
};

struct WeaponInfos;
struct Weapon {
    bool isLocked() const;
    int getClip() const;
    int getClipSize() const;
};
struct WeaponManager {
    static WeaponManager* s_weaponManager;
    int getAmmo(int, WeaponInfos&);
    Weapon* getWeaponInList(int, WeaponInfos&);
};

// Partial address-point views for the two observed dispatches. Returning
// three floats as a struct gives the position call its hidden result pointer.
struct Position { float x, y, z; };
struct PositionReceiver;
struct PositionDispatch {
    void (*unused[0x5c / 4])();
    Position (*getPosition)(const PositionReceiver*);
};
struct PositionReceiver { const PositionDispatch* dispatch; };

struct Player;
struct PlayerDispatch {
    void (*unused[0x90 / 4])();
    WeaponInfos& (*getWeaponInfos)(const Player*);
};
struct Player {
    static Player* s_player;
    static unsigned char s_weaponTutoPopped, s_minisaveTutoPopped;
    const PlayerDispatch* dispatch;
    PositionReceiver position;
    unsigned int unknown[(0x580 - 8) / 4];
    int armor;
    unsigned int gap[(0x74c - 0x584) / 4];
    int cash;
    unsigned int field750;
    int context;

    Position getPosition() const { return position.dispatch->getPosition(&position); }
    WeaponInfos& getWeaponInfos() const { return dispatch->getWeaponInfos(this); }
};

typedef char CheckStreams[sizeof(Stream) == 8 && sizeof(FileStream) == 0x574 &&
                          sizeof(DataStream) == 0x10 ? 1 : -1];
typedef char CheckRecords[sizeof(Persistence::BlockInt) == 16 &&
                          sizeof(Persistence::BlockIntPair) == 20 &&
                          sizeof(SaveGame::BlockV3D) == 24 &&
                          sizeof(SaveGame::BlockAmmo) == 24 &&
                          sizeof(SaveGame::BlockWeapon) == 32 ? 1 : -1];
typedef char CheckPlayer[__builtin_offsetof(Player, position) == 4 &&
                         __builtin_offsetof(Player, armor) == 0x580 &&
                         __builtin_offsetof(Player, cash) == 0x74c &&
                         __builtin_offsetof(Player, context) == 0x754 ? 1 : -1];
typedef char CheckScript[__builtin_offsetof(ScriptManager, scriptCount) == 0x2f8 &&
                         __builtin_offsetof(ScriptManager, maskCount) == 0x3b0 &&
                         __builtin_offsetof(Script, context) == 0x20 ? 1 : -1];

static bool s_isEndGame;

bool SaveGame::SampleAndSave(const char* name)
{
    s_isEndGame = true;
    if (!GSLoading::isGameLoaded()) return false;

    FileStream file(name, 0xa0);
    if (!file.IsValid()) return false;
    DataStream stream(file, DataStream::LittleEndian);
    SetDataStream(&stream);
    WeaponManager* weapons = WeaponManager::s_weaponManager;
    AchievementManager* achievements = AchievementManager::s_achievementManager;

    BlockInt version;
    version.id = -1;
    version.value = 0x03010630;
    WriteBlock(version);

    BlockInt cash;
    cash.id = 0x43415348; // CASH
    cash.value = Player::s_player->cash;
    WriteBlock(cash);

    BlockIntPair armor;
    armor.id = 0x41524d52; // ARMR
    armor.first = 0;
    armor.second = Player::s_player->armor;
    WriteBlock(armor);

    BlockV3D position;
    position.id = 0x50504f53; // PPOS
    Position value = Player::s_player->getPosition();
    position.x = value.x;
    position.y = value.y;
    position.z = value.z;
    WriteBlock(position);

    BlockInt contact;
    contact.id = 0x54434f4e; // TCON
    contact.value = ScriptManager::s_bTutoCallContact;
    WriteBlock(contact);

    BlockInt wanted;
    wanted.id = 0x5457414e; // TWAN
    wanted.value = WantedLevelManager::s_bTutoWantedLevel;
    WriteBlock(wanted);

    BlockIntPair stat;
    stat.id = 0x53544154; // STAT
    int statCount = AchievementManager::getStatCount();
    for (int i = 0; i < statCount; ++i) {
        stat.first = i;
        stat.second = AchievementManager::s_stats[i].getValue();
        WriteBlock(stat);
    }

    BlockInt cutscene;
    cutscene.id = 0x43444945; // CDIE
    cutscene.value = GSFailure::s_bCutsceneDie;
    WriteBlock(cutscene);
    cutscene.id = 0x43425553; // CBUS
    cutscene.value = GSFailure::s_bCutsceneBusted;
    WriteBlock(cutscene);
    cutscene.id = 0x4346414c; // CFAL
    cutscene.value = GSFailure::s_bCutsceneMissionFailed;
    WriteBlock(cutscene);

    BlockInt context;
    context.id = 0x50434f4e; // PCON
    context.value = Player::s_player->context;
    WriteBlock(context);

    BlockInt limited;
    limited.id = 0x574c494d; // WLIM
    limited.value = 0;
    WriteBlock(limited);

    BlockInt weaponTutorial;
    weaponTutorial.id = 0x54574550; // TWEP
    weaponTutorial.value = Player::s_weaponTutoPopped;
    WriteBlock(weaponTutorial);

    BlockInt saveTutorial;
    saveTutorial.id = 0x54534156; // TSAV
    saveTutorial.value = Player::s_minisaveTutoPopped;
    WriteBlock(saveTutorial);

    BlockInt camera;
    camera.id = 0x5443414d; // TCAM
    camera.value = CControlManager::s_cameraTutorial;
    WriteBlock(camera);

    BlockInt sniper;
    sniper.id = 0x54534e49; // TSNI
    sniper.value = CControlManager::s_sniperTutorial;
    WriteBlock(sniper);

    BlockInt moto;
    moto.id = 0x544d4f54; // TMOT
    moto.value = Moto::s_motoTutorial;
    WriteBlock(moto);

    BlockInt helicopter;
    helicopter.id = 0x5448454c; // THEL
    helicopter.value = Helicopter::s_helicopterTutorial;
    WriteBlock(helicopter);

    BlockIntPair mask;
    mask.id = 0x4d4d534b; // MMSK
    int* masks = StoryManager::getInstance()->mission->getMissionMasks();
    for (int i = 0; i < ScriptManager::getInstance()->maskCount; ++i) {
        mask.first = i;
        mask.second = masks[i];
        WriteBlock(mask);
    }

    BlockIntPair scriptBlock;
    scriptBlock.id = 0x52555343; // RUSC
    for (int i = 0; i < ScriptManager::getInstance()->scriptCount; ++i) {
        Script* script = ScriptManager::getInstance()->getScript(i, Script::Type0);
        if (script && !script->getParent() && script->getState() != 0) {
            scriptBlock.first = i;
            scriptBlock.second = script->context;
            WriteBlock(scriptBlock);
        }
    }

    BlockIntPair interlock;
    interlock.id = 0x4d494e54; // MINT
    for (unsigned int i = 0; i < static_cast<unsigned int>(s_missionInterLockID.end - s_missionInterLockID.begin); ++i) {
        interlock.first = s_missionInterLockID.begin[i];
        interlock.second = s_missionInterLockValue.begin[i];
        WriteBlock(interlock);
    }

    BlockAmmo ammo;
    ammo.id = 0x414d4d4f; // AMMO
    BlockWeapon weaponBlock;
    weaponBlock.id = 0x5745504e; // WEPN
    for (int type = 0; type < 11; ++type) {
        ammo.type = type;
        ammo.context = 0;
        ammo.count = weapons->getAmmo(type, Player::s_player->getWeaponInfos());
        WriteBlock(ammo);
    }
    for (int id = 1; id < 16; ++id) {
        Weapon* weapon = weapons->getWeaponInList(id, Player::s_player->getWeaponInfos());
        weaponBlock.locked = weapon->isLocked();
        weaponBlock.weaponId = id;
        weaponBlock.context = 0;
        weaponBlock.clip = weapon->getClip();
        weaponBlock.clipSize = weapon->getClipSize();
        WriteBlock(weaponBlock);
    }

    BlockInt achievement;
    achievement.id = 0x41434849; // ACHI
    int achievementCount = AchievementManager::getAchievementCount();
    for (int i = 0; i < achievementCount; ++i) {
        if (achievements->getAchievementFromID(i)->flags & 2) {
            achievement.value = i;
            WriteBlock(achievement);
        }
    }

    BlockInt car;
    car.id = 0x43434f4c; // CCOL
    if (Item::s_carCollectibles.size()) {
        for (Item** it = Item::s_carCollectibles.begin; it != Item::s_carCollectibles.getEnd(); ++it) {
            int id = (*it)->getId();
            car.value = (id << 4) + (*it)->field64;
            WriteBlock(car);
        }
    }

    BlockInt boat;
    boat.id = 0x42434f4c; // BCOL
    if (Item::s_boatCollectibles.size()) {
        for (Item** it = Item::s_boatCollectibles.begin; it != Item::s_boatCollectibles.getEnd(); ++it) {
            int id = (*it)->getId();
            boat.value = (id << 4) + (*it)->field64;
            WriteBlock(boat);
        }
    }

    BlockInt end;
    end.id = 0x454e4458; // ENDX
    end.value = -1;
    WriteBlock(end);
    SetDataStream(0);
    file.Close();
    return true;
}
