// SaveGame.cpp: one source for the retail translation unit SaveGame.cpp
// (STT_FILE #4784), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (SaveGameBlockSizes.cpp, SaveGameBlockWeapon.cpp,
// SaveGameVectorAmmo.cpp, the earlier SaveGameMiniSave.cpp,
// SaveGameResetCollectibles.cpp, SaveGameGetDefaultFilename.cpp and
// SaveGameExists.cpp) and pool work (the mini-save accessors and the SaveGame
// constructors and destructors) on one class view. Functions appear in retail address
// order, except LoadAndApply, which retail places last. ~SaveGame and the
// block Read functions are key functions, so the four SaveGame vtables are emitted
// here, as in retail; the block destructors are inline (retail WEAK). The static
// members and the mini-save record are defined at the end of the file; their
// constructors and the header statics make up the static initializer. Exists holds a char path buffer, so -fstack-protector (retail's flag
// for this file) guards its frame.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/SaveGame.cpp, SaveGame.h, Persistence.h, Stream.h and
// DataStream.h. MIT notice retained in src/game/rendering/WCH-LICENSE.txt. Miami differences are
// reconstructed from Miami retail assembly: the mini save (mission checkpoint)
// record, the bit-by-bit reset of the collectible switches and the writable
// "Gangstar2.sav" buffer.

namespace glitch { namespace core {
template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion& operator=(const quaternion& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    float X;
    float Y;
    float Z;
    float W;
};
} }

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

class LevelObject;

class Stream {
public:
    Stream();
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* buffer, int size) = 0;
    virtual int Write(const void* buffer, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* buffer, int size);

protected:
    bool isOpen;   // +4
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream& stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void* buffer, int size);
    virtual int Write(const void* buffer, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    void WriteInt(int value);
    void WriteFloat(float value);
    void WriteByte(int value);
    int ReadInt();
    float ReadFloat();
    signed char ReadByte();

private:
    Stream* stream;   // +8
    bool swapBytes;   // +12
};

// FileStream as in FileStreamExists.cpp: 0x574 bytes, open flag at +4.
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
    virtual int Read(void* buffer, int size);
    virtual int Write(const void* buffer, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    bool IsValid() const;
    bool IsOpen() const { return isOpen; }
    int Size();

private:
    NativeFileStorage file;
    void* alternateFile;
};

typedef char FileStreamSize[sizeof(FileStream) == 0x574 ? 1 : -1];

// Player's Character base is at +4; its slot numbers come from the retail call
// offsets. Member names are placeholders.
class Character {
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
    virtual void slot21();
    virtual void slot22();
    virtual glitch::core::vector3d<float> getPosition();
    virtual const glitch::core::quaternion& getRotation();
    virtual void slot25();
    virtual void slot26();
    virtual void setPosition(const glitch::core::vector3d<float>& position);
    virtual void slot28();
    virtual void setRotation(const glitch::core::quaternion& rotation);
    void reparentToWorld();
};

class PlayerBase {
public:
    virtual ~PlayerBase();
};

class WeaponInfos;

class Player : public PlayerBase, public Character {
public:
    enum eContext { CONTEXT_ANY = -1, CONTEXT_LAST = 0x7fffffff };

    virtual void playerSlot2();
    virtual void playerSlot3();
    virtual void playerSlot4();
    virtual void playerSlot5();
    virtual void playerSlot6();
    virtual void playerSlot7();
    virtual void playerSlot8();
    virtual void playerSlot9();
    virtual void playerSlot10();
    virtual void playerSlot11();
    virtual void playerSlot12();
    virtual void playerSlot13();
    virtual void playerSlot14();
    virtual void playerSlot15();
    virtual void playerSlot16();
    virtual void playerSlot17();
    virtual void playerSlot18();
    virtual void playerSlot19();
    virtual void playerSlot20();
    virtual void playerSlot21();
    virtual void playerSlot22();
    virtual void playerSlot23();
    virtual void playerSlot24();
    virtual void playerSlot25();
    virtual void playerSlot26();
    virtual void playerSlot27();
    virtual void playerSlot28();
    virtual void playerSlot29();
    virtual void playerSlot30();
    virtual void playerSlot31();
    virtual void playerSlot32();
    virtual void playerSlot33();
    virtual void playerSlot34();
    virtual void playerSlot35();
    virtual WeaponInfos* getWeaponInfos() const;   // slot 36 (+0x90)

    void Respawn();
    void setCash(int cash);
    void addArmor(int amount);
    void setArmor(int amount)
    {
        armor = 0;
        addArmor(amount);
    }
    void switchContext(eContext context, bool force);

    static Player* s_player;
    static bool s_weaponTutoPopped;
    static bool s_minisaveTutoPopped;

    unsigned char unknown8[0x580 - 8];
    int armor;     // +0x580
    unsigned char unknown584[0x74c - 0x584];
    int cash;      // +0x74c
    unsigned char unknown750[0x754 - 0x750];
    int context;   // +0x754
};

class Script {
public:
    enum eType { Type0 = 0 };
    enum eState { State2 = 2, StateLast = 0x7fffffff };

    Script* getParent() const;
    int getState() const;
    void run();
    void setState(eState state, Player::eContext context);

    unsigned char unknown0[8];
    int state;     // +8
    unsigned char unknown12[0x20 - 12];
    int context;   // +0x20
};

class Mission {
public:
    int* getMissionMasks();
    bool startSilent(int missionId);

    int unknown0;
    int state;           // +4
    unsigned char unknown8[0x18 - 8];
    int unknown18;       // +0x18
    unsigned char unknown1c[0x7c - 0x1c];
    int unknown7c;       // +0x7c
};

// The mini save (mission checkpoint) is a global record.
struct MiniSave {
    MiniSave() {}

    glitch::core::vector3d<float> position;   // +0
    glitch::core::quaternion rotation;        // +12
    Script* script;                           // +28
    int scriptState;                          // +32
    Mission* mission;                         // +36
    int missionState;                         // +40, the current mission id
    bool valid;                               // +44
};

extern MiniSave minisave;

// STLport 5.1 bit iterator of vector<bool>. It has a user copy constructor, so calls take
// it by address. __copy is library code and only declared.
namespace std {
struct random_access_iterator_tag {};
}

namespace stlp_priv {
struct _Bit_reference;

struct _Bit_iterator_base {
    _Bit_iterator_base(unsigned int* p, unsigned int offset) : p(p), offset(offset) {}
    int subtract(const _Bit_iterator_base& other) const
    {
        return 32 * (p - other.p) + offset - other.offset;
    }
    unsigned int* p;
    unsigned int offset;
};

template <class Reference, class Pointer>
struct _Bit_iter : public _Bit_iterator_base {
    typedef _Bit_iter<_Bit_reference, _Bit_reference*> iterator;
    _Bit_iter() : _Bit_iterator_base(0, 0) {}
    _Bit_iter(const iterator& other) : _Bit_iterator_base(other) {}
    _Bit_iter& operator=(const iterator& other)
    {
        p = other.p;
        offset = other.offset;
        return *this;
    }
    int operator-(const _Bit_iter& other) const { return subtract(other); }
    bool operator!=(const _Bit_iter& other) const { return p != other.p || offset != other.offset; }
    void operator++()
    {
        if (offset++ == 31) {
            offset = 0;
            ++p;
        }
    }
};

template <class InputIterator, class OutputIterator, class Distance>
OutputIterator __copy(InputIterator first, InputIterator last, OutputIterator result,
                      const std::random_access_iterator_tag&, Distance*);
}

typedef stlp_priv::_Bit_iter<stlp_priv::_Bit_reference, stlp_priv::_Bit_reference*> BitIterator;

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator&) {}
    ~GameAllocator() {}
};

void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int category);
extern "C" void* memmove(void* destination, const void* source, unsigned int size);

// STLport 5.1 vectors.
namespace std {
// Both helpers are always_inline because GCC otherwise keeps them as calls; the two levels
// give the iterator arguments retail's stack slots.
template <class InputIterator, class OutputIterator>
inline __attribute__((always_inline)) OutputIterator __copy_aux(InputIterator first, InputIterator last,
                                                                OutputIterator result)
{
    return stlp_priv::__copy(first, last, result, random_access_iterator_tag(),
                             static_cast<int*>(0));
}

template <class InputIterator, class OutputIterator>
inline __attribute__((always_inline)) OutputIterator copy(InputIterator first, InputIterator last,
                                                          OutputIterator result)
{
    return __copy_aux(first, last, result);
}

template <class T, class Allocator> class vector;

namespace priv {
template <class Value, class Allocator> class _STLP_alloc_proxy : public Allocator {
public:
    _STLP_alloc_proxy(const Allocator& allocator, Value value) : Allocator(allocator), _M_data(value) {}
    Value _M_data;
};

template <class T, class Allocator> class _Vector_base {
public:
    _Vector_base(const Allocator& allocator)
        : _M_start(0), _M_finish(0), _M_end_of_storage(allocator, static_cast<T*>(0)) {}

    T* _M_start;
    T* _M_finish;
    _STLP_alloc_proxy<T*, Allocator> _M_end_of_storage;
};

template <class Allocator> class _Bvector_base {
public:
    _Bvector_base(const Allocator& allocator)
        : _M_start(), _M_finish(), _M_end_of_storage(allocator, static_cast<unsigned int*>(0)) {}

    BitIterator _M_start;
    BitIterator _M_finish;
    _STLP_alloc_proxy<unsigned int*, Allocator> _M_end_of_storage;
};
}

template <class T, class Allocator> class vector : public priv::_Vector_base<T, Allocator> {
public:
    explicit vector(const Allocator& allocator = Allocator())
        : priv::_Vector_base<T, Allocator>(allocator) {}
    // Library code; the static initializer takes its address.
    ~vector();

    unsigned int size() const { return this->_M_finish - this->_M_start; }
    T& operator[](unsigned int index) { return this->_M_start[index]; }
    void push_back(const T& value);
};

template <class Allocator> class vector<bool, Allocator> : public priv::_Bvector_base<Allocator> {
public:
    explicit vector(const Allocator& allocator = Allocator())
        : priv::_Bvector_base<Allocator>(allocator) {}
    ~vector();
    BitIterator begin() const { return this->_M_start; }
    BitIterator end() const { return this->_M_finish; }
    unsigned int size() const { return static_cast<unsigned int>(end() - begin()); }
    void push_back(bool value);
};
}

typedef std::vector<bool, GameAllocator<bool> > BitVector;
typedef std::vector<int, GameAllocator<int> > IntVector;

// STLport vector<int, GameAllocator<int> >::_M_insert_overflow; see its definition.
static void saveIntVectorInsertOverflow(IntVector* vector, int* position, const int& value,
                                        unsigned int fillLength, bool atEnd);

namespace std {
template <> inline void vector<int, GameAllocator<int> >::push_back(const int& value)
{
    if (_M_finish != _M_end_of_storage._M_data) {
        *_M_finish = value;
        ++_M_finish;
    } else {
        saveIntVectorInsertOverflow(this, _M_finish, value, 1, true);
    }
}
}

class Persistence {
public:
    // Block vtable: +8 Read, +12 Write, +16 Size.
    struct Block {
        virtual ~Block() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int id;          // +4
        int payloadSize; // +8
    };

    struct BlockInt : public Block {
        virtual ~BlockInt() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int value;   // +12
    };

    struct BlockIntPair : public Block {
        virtual ~BlockIntPair() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int first;    // +12
        int second;   // +16
    };

    struct BlockString : public Block {
        BlockString();
        virtual ~BlockString();
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int length;   // +12
        char* text;   // +16
    };

    Persistence();
    virtual ~Persistence();
    void SetDataStream(DataStream* stream);
    bool WriteBlock(const Block& block);
    // Return 0 or 1. LoadAndApply keeps their result as an int; the mangled names do not
    // show the return type.
    int PeekBlock(Block& block);
    int ReadBlock(Block& block);

private:
    int stream; // +4
};

// The begin and end pointers of an STLport vector; the third word is not used here.
template <class T>
struct SaveRange {
    T* begin;
    T* end;
    T* endOfStorage;
    unsigned int size() const { return end - begin; }
    T* getEnd() const { return end; }
};

class GSLoading {
public:
    static bool isGameLoaded();
};

class GSFailure {
public:
    static bool s_bCutsceneDie;
    static bool s_bCutsceneBusted;
    static bool s_bCutsceneMissionFailed;
};

class CControlManager {
public:
    static bool s_cameraTutorial;
    static bool s_sniperTutorial;
};

class WantedLevelManager {
public:
    static bool s_bTutoWantedLevel;
};

class Moto {
public:
    static bool s_motoTutorial;
};

class Helicopter {
public:
    static bool s_helicopterTutorial;
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void gameReset(bool all, int slot);
    void setup();

    unsigned int flags;
    Mission* mission;   // +4
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    Script* getScript(int index, Script::eType type) const;
    void freezeRunningScripts(const Script* except, Player::eContext context, int value);

    static bool s_bTutoCallContact;

    unsigned char unknown0[0x2f8];
    int scriptCount;   // +0x2f8
    unsigned char unknown2fc[0x3b0 - 0x2fc];
    int maskCount;     // +0x3b0
    unsigned char unknown3b4[0x3bc - 0x3b4];
    int savedMasks[1];   // +0x3bc, indexed by the saved script id
};

class AchievementManager {
public:
    class Stat {
    public:
        int getValue() const;

        unsigned int unknown0[3];
        int value;   // +12
        unsigned int unknown16[3];
    };

    struct Achievement {
        unsigned int unknown0[5];
        unsigned int flags;   // +0x14, bit 1 = unlocked
    };

    static int getStatCount() { return s_statCount; }
    static int getAchievementCount() { return s_achievementCount; }
    Achievement* getAchievementFromID(int id) const;
    void updateStat(int id);
    void completeAchievement(int id);
    bool hasNewCompletedAchievements();
    void popCompletedAchievement();

    static AchievementManager* s_achievementManager;
    static int s_achievementCount;
    static int s_statCount;
    static Stat* s_stats;
};

class Item {
public:
    int getId() const;

    static SaveRange<Item*> s_carCollectibles;
    static SaveRange<Item*> s_boatCollectibles;

    unsigned char unknown0[0x64];
    unsigned char field64;   // +0x64
};

class Weapon {
public:
    bool isLocked() const;
    int getClip() const;
    int getClipSize() const;
    void setClip(int clip);
    void setClipSize(int clipSize);
};

class WeaponManager {
public:
    int getAmmo(int type, WeaponInfos& infos);
    Weapon* getWeaponInList(int id, WeaponInfos& infos);
    void setAmmo(int type, int count, WeaponInfos& infos);
    void unlockWeapon(int id, WeaponInfos& infos, bool notify);

    static WeaponManager* s_weaponManager;
};

class SaveGame : public Persistence {
public:
    // Declared in this order, GCC emits the vtables in retail order.
    struct BlockWeapon : public Persistence::Block {
        virtual ~BlockWeapon() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int weaponId;
        int context;
        int clipSize;
        int clip;
        signed char locked;
    };

    struct BlockAmmo : public Persistence::Block {
        virtual ~BlockAmmo() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int type, context, count;
    };

    struct BlockV3D : public Persistence::Block {
        virtual ~BlockV3D() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        float x, y, z;
    };

    SaveGame();
    virtual ~SaveGame();

    void SampleObject(LevelObject* object);
    static char* GetDefaultFilename();
    static void ResetCollectibles();
    static MiniSave* GetMiniSave();
    bool MiniSaveExists() const;
    int MiniSaveCurrentMissionID() const;
    void MiniSaveSave(Script* script, Mission* mission);
    void MiniSaveErase();
    bool MiniSaveLoad();
    static bool Exists();
    bool SampleAndSave(const char* name);
    int LoadAndApply(const char* name);

    static BitVector s_carCollectibleSwitch;
    static BitVector s_boatCollectibleSwitch;
    static IntVector s_missionInterLockID;
    static IntVector s_missionInterLockValue;
};

static bool s_isEndGame;

void SaveGame::SampleObject(LevelObject*) {}

// Returns a writable 14-byte buffer; the function-local static is in .data.
char* SaveGame::GetDefaultFilename()
{
    static char saveGameFile[14] = "Gangstar2.sav";
    return saveGameFile;
}

static inline void SetAll(BitVector& bits)
{
    for (BitIterator it = bits.begin(); it != bits.end(); ++it)
        *it.p |= 1u << it.offset;
}

// Sets every bit of the car and boat collectible switches.
void SaveGame::ResetCollectibles()
{
    SetAll(s_carCollectibleSwitch);
    SetAll(s_boatCollectibleSwitch);
}

MiniSave* SaveGame::GetMiniSave()
{
    return &minisave;
}

bool SaveGame::MiniSaveExists() const
{
    return minisave.valid;
}

int SaveGame::MiniSaveCurrentMissionID() const
{
    return minisave.missionState;
}

// Records the player's position and rotation, the script and mission with their
// current states, and marks the save valid. The transform copies are member-wise
// (Irrlicht-style operator=).
void SaveGame::MiniSaveSave(Script* script, Mission* mission)
{
    minisave.position = Player::s_player->getPosition();
    minisave.rotation = Player::s_player->getRotation();
    minisave.script = script;
    minisave.scriptState = script->state;
    minisave.mission = mission;
    minisave.missionState = mission->state;
    minisave.valid = true;
}

void SaveGame::MiniSaveErase()
{
    minisave.valid = false;
}

int SaveGame::BlockV3D::Size() const { return Block::Size() + 12; }
int SaveGame::BlockAmmo::Size() const { return Block::Size() + 12; }
int SaveGame::BlockWeapon::Size() const { return Block::Size() + 17; }

void SaveGame::BlockV3D::Write(DataStream* stream) const
{
    Block::Write(stream);
    stream->WriteFloat(x);
    stream->WriteFloat(y);
    stream->WriteFloat(z);
}

void SaveGame::BlockV3D::Read(DataStream* stream)
{
    Block::Read(stream);
    x = stream->ReadFloat();
    y = stream->ReadFloat();
    z = stream->ReadFloat();
}

void SaveGame::BlockAmmo::Write(DataStream* stream) const
{
    Block::Write(stream);
    stream->WriteInt(type);
    stream->WriteInt(context);
    stream->WriteInt(count);
}

void SaveGame::BlockAmmo::Read(DataStream* stream)
{
    Block::Read(stream);
    type = stream->ReadInt();
    context = stream->ReadInt();
    count = stream->ReadInt();
}

void SaveGame::BlockWeapon::Write(DataStream* stream) const
{
    Block::Write(stream);
    stream->WriteInt(weaponId);
    stream->WriteInt(clipSize);
    stream->WriteInt(clip);
    stream->WriteInt(context);
    stream->WriteByte(locked);
}

void SaveGame::BlockWeapon::Read(DataStream* stream)
{
    Block::Read(stream);
    weaponId = stream->ReadInt();
    clipSize = stream->ReadInt();
    clip = stream->ReadInt();
    context = stream->ReadInt();
    locked = stream->ReadByte();
}

// Freezes the running scripts, returns the player to the world at the saved transform,
// restarts the mission silently in its saved state and runs the saved script.
bool SaveGame::MiniSaveLoad()
{
    if (!minisave.valid)
        return false;
    ScriptManager::getInstance()->freezeRunningScripts(0, Player::CONTEXT_ANY, -1);
    Player::s_player->reparentToWorld();
    Player::s_player->setPosition(minisave.position);
    Player::s_player->setRotation(minisave.rotation);
    minisave.mission->state = minisave.missionState;
    minisave.mission->unknown18 = minisave.mission->unknown7c = -1;
    minisave.mission->startSilent(minisave.missionState);
    minisave.script->state = minisave.scriptState;
    minisave.script->run();
    return minisave.valid;
}

// Reports whether the default save file opens for reading (FileStream flags 129).
bool SaveGame::Exists()
{
    FileStream file(GetDefaultFilename(), 129);
    return file.IsOpen();
}

// Writes every saved value of the running game as a sequence of blocks.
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
    glitch::core::vector3d<float> value = Player::s_player->getPosition();
    position.x = value.X;
    position.y = value.Y;
    position.z = value.Z;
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
    for (int i = 0; static_cast<unsigned int>(i) < s_missionInterLockID.size(); ++i) {
        interlock.first = s_missionInterLockID[i];
        interlock.second = s_missionInterLockValue[i];
        WriteBlock(interlock);
    }

    BlockAmmo ammo;
    ammo.id = 0x414d4d4f; // AMMO
    BlockWeapon weaponBlock;
    weaponBlock.id = 0x5745504e; // WEPN
    for (int type = 0; type < 11; ++type) {
        ammo.type = type;
        ammo.context = 0;
        ammo.count = weapons->getAmmo(type, *Player::s_player->getWeaponInfos());
        WriteBlock(ammo);
    }
    for (int id = 1; id < 16; ++id) {
        Weapon* weapon = weapons->getWeaponInList(id, *Player::s_player->getWeaponInfos());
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

static inline void* copyTrivial(const void* first, const void* last, void* result)
{
    unsigned int bytes = static_cast<const char*>(last) - static_cast<const char*>(first);
    if (__builtin_expect(bytes != 0, 0))
        return static_cast<char*>(memmove(result, first, bytes)) + bytes;
    return result;
}

template <class T> inline const T& maxOf(const T& a, const T& b)
{
    return a < b ? b : a;
}

template <class T> inline const T& minOf(const T& a, const T& b)
{
    return a < b ? a : b;
}

template <class T> inline T clamp(const T& value, const T& low, const T& high)
{
    return minOf(maxOf(value, low), high);
}

// STLport vector<int, GameAllocator<int> >::_M_insert_overflow for trivially copyable elements.
// Both callers append one element at the end, so GCC specialises it into a local IPA clone, as
// retail does (0x2cbf65).
static void saveIntVectorInsertOverflow(IntVector* vector, int* position, const int& value,
                                        unsigned int fillLength, bool atEnd)
{
    const unsigned int oldSize = vector->size();
    const unsigned int length = oldSize + maxOf(oldSize, fillLength);
    int* newStart = static_cast<int*>(CustomAlloc(length * sizeof(int)));
    int* newFinish = static_cast<int*>(copyTrivial(vector->_M_start, position, newStart));
    for (unsigned int n = fillLength; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = static_cast<int*>(copyTrivial(position, vector->_M_finish, newFinish));
    CustomFree(vector->_M_start, 0);
    vector->_M_start = newStart;
    vector->_M_finish = newFinish;
    vector->_M_end_of_storage._M_data = newStart + length;
}

// Reads the blocks of the named save file and applies each one; most take effect only once
// the game is loaded. Block ids are four-character codes. Returns false when the file is
// missing or empty, when a block does not read, or for an unknown block id.
int SaveGame::LoadAndApply(const char* name)
{
    FileStream file(name, 129);
    if (!file.IsValid())
        return false;
    DataStream data(file, DataStream::LittleEndian);
    SetDataStream(&data);
    WeaponManager* weapons = 0;
    if (GSLoading::isGameLoaded())
        weapons = WeaponManager::s_weaponManager;
    AchievementManager* achievements = AchievementManager::s_achievementManager;
    int loaded = false;
    if (file.Size() > 0) {
        if (GSLoading::isGameLoaded())
            StoryManager::getInstance()->gameReset(true, -1);
        Block next;
        bool finished = false;
        loaded = true;
        while (!finished && loaded && PeekBlock(next)) {
            switch (next.id) {
            case -1: {
                BlockInt version;
                loaded = ReadBlock(version);
                break;
            }
            case 'RNSC': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    // Obsolete block.
                }
                break;
            }
            case 'CASH': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    Player::s_player->setCash(block.value);
                }
                break;
            }
            case 'WEPN': {
                BlockWeapon block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    Weapon* weapon = weapons->getWeaponInList(block.weaponId, *Player::s_player->getWeaponInfos());
                    weapon->setClip(block.clip);
                    weapon->setClipSize(block.clipSize);
                    if (!block.locked)
                        weapons->unlockWeapon(block.weaponId, *Player::s_player->getWeaponInfos(), false);
                }
                break;
            }
            case 'AMMO': {
                BlockAmmo block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    weapons->setAmmo(block.type, block.count, *Player::s_player->getWeaponInfos());
                }
                break;
            }
            case 'PPOS': {
                BlockV3D block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    float x = block.x;
                    float y = block.y;
                    float z = block.z;
                    glitch::core::vector3d<float> position;
                    position.X = clamp(x, -200000.0f, 200000.0f);
                    position.Y = clamp(y, -200000.0f, 200000.0f);
                    position.Z = clamp(z, -200000.0f, 200000.0f);
                    Player::s_player->setPosition(position);
                    Player::s_player->Respawn();
                }
                break;
            }
            case 'USHP': {
                BlockString block;
                loaded = ReadBlock(block);
                break;
            }
            case 'TCON': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    ScriptManager::s_bTutoCallContact = block.value > 0;
                }
                break;
            }
            case 'TWAN': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    WantedLevelManager::s_bTutoWantedLevel = block.value > 0;
                }
                break;
            }
            case 'STAT': {
                BlockIntPair block;
                loaded = ReadBlock(block);
                if (loaded && block.first < AchievementManager::s_statCount) {
                    AchievementManager::s_stats[block.first].value = block.second;
                    AchievementManager::s_achievementManager->updateStat(block.first);
                }
                break;
            }
            case 'CDIE': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    GSFailure::s_bCutsceneDie = block.value > 0;
                }
                break;
            }
            case 'CBUS': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    GSFailure::s_bCutsceneBusted = block.value > 0;
                }
                break;
            }
            case 'CFAL': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    GSFailure::s_bCutsceneMissionFailed = block.value > 0;
                }
                break;
            }
            case 'PCON': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    Player::s_player->switchContext(static_cast<Player::eContext>(block.value), false);
                }
                break;
            }
            case 'WLIM': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    // The weapon limit is no longer applied.
                }
                break;
            }
            case 'TWEP': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    Player::s_weaponTutoPopped = true;
                }
                break;
            }
            case 'TSAV': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    Player::s_minisaveTutoPopped = true;
                }
                break;
            }
            case 'RUSC': {
                BlockIntPair block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    Script* script = ScriptManager::getInstance()->getScript(block.first, Script::Type0);
                    if (script)
                        script->setState(Script::State2, static_cast<Player::eContext>(block.second));
                }
                break;
            }
            case 'MINT': {
                BlockIntPair block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    ScriptManager::getInstance()->savedMasks[block.first] = block.second;
                    s_missionInterLockID.push_back(block.first);
                    s_missionInterLockValue.push_back(block.second);
                }
                break;
            }
            case 'ACHI': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    achievements->completeAchievement(block.value);
                }
                break;
            }
            case 'CCOL': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    if (s_carCollectibleSwitch.size() >= 10)
                        // clear(), written out: GCC then keeps the result apart from the arguments.
                        s_carCollectibleSwitch._M_finish = std::copy(s_carCollectibleSwitch.end(), s_carCollectibleSwitch.end(),
                                                               s_carCollectibleSwitch.begin());
                    s_carCollectibleSwitch.push_back(block.value & 1);
                }
                break;
            }
            case 'BCOL': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded) {
                    if (s_boatCollectibleSwitch.size() >= 10)
                        s_boatCollectibleSwitch._M_finish = std::copy(s_boatCollectibleSwitch.end(), s_boatCollectibleSwitch.end(),
                                                               s_boatCollectibleSwitch.begin());
                    s_boatCollectibleSwitch.push_back(block.value & 1);
                }
                break;
            }
            case 'ARMR': {
                BlockIntPair block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    Player::s_player->setArmor(block.second);
                }
                break;
            }
            case 'TCAM': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    CControlManager::s_cameraTutorial = block.value > 0;
                }
                break;
            }
            case 'TSNI': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    CControlManager::s_sniperTutorial = block.value > 0;
                }
                break;
            }
            case 'TMOT': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    Moto::s_motoTutorial = block.value > 0;
                }
                break;
            }
            case 'THEL': {
                BlockInt block;
                loaded = ReadBlock(block);
                if (loaded && GSLoading::isGameLoaded()) {
                    Helicopter::s_helicopterTutorial = block.value > 0;
                }
                break;
            }
            case 'MMSK': {
                BlockIntPair block;
                loaded = ReadBlock(block);
                StoryManager* story = StoryManager::getInstance();
                if (!story->mission)
                    story->setup();
                int* masks = StoryManager::getInstance()->mission->getMissionMasks();
                if (block.first < 8)
                    masks[block.first] = block.second;
                break;
            }
            case 'ENDX':
                finished = true;
                break;
            default:
                loaded = false;
                break;
            }
        }
        AchievementManager* completed = AchievementManager::s_achievementManager;
        while (completed->hasNewCompletedAchievements())
            completed->popCompletedAchievement();
    }
    SetDataStream(0);
    file.Close();
    return loaded;
}

SaveGame::~SaveGame()
{
}

SaveGame::SaveGame()
{
}

BitVector SaveGame::s_carCollectibleSwitch;
BitVector SaveGame::s_boatCollectibleSwitch;
IntVector SaveGame::s_missionInterLockID;
IntVector SaveGame::s_missionInterLockValue;
MiniSave minisave;
