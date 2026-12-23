// SaveGame.cpp: one source for the retail translation unit SaveGame.cpp
// (STT_FILE #4784), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (SaveGameBlockSizes.cpp, SaveGameBlockWeapon.cpp,
// SaveGameVectorAmmo.cpp, the earlier SaveGameMiniSave.cpp,
// SaveGameResetCollectibles.cpp, SaveGameGetDefaultFilename.cpp and
// SaveGameExists.cpp) and pool work (the mini-save accessors and the SaveGame
// constructors and destructors) on one class view. Functions appear in retail address
// order. Not defined here yet: MiniSaveLoad (nonmatching/persistence/
// SaveGameMiniSaveLoad.cpp), SampleAndSave and LoadAndApply. ~SaveGame and the
// block Read functions are key functions, so the four SaveGame vtables are emitted
// here, as in retail; the block destructors are inline (retail WEAK). The static
// members and the mini-save record are declared only, so this source emits no static
// initializer. Exists holds a char path buffer, so -fstack-protector (retail's flag
// for this file) guards its frame.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/SaveGame.cpp, SaveGame.h and Persistence.h. MIT notice
// retained in src/game/rendering/WCH-LICENSE.txt. Miami differences are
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

// Referenced only by the open SampleAndSave; `used` keeps its .bss slot.
static bool s_isEndGame __attribute__((used));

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

class DataStream {
public:
    void WriteInt(int value);
    void WriteFloat(float value);
    void WriteByte(int value);
    int ReadInt();
    float ReadFloat();
    signed char ReadByte();
};

// FileStream as in FileStreamExists.cpp: 0x574 bytes, open flag at +4.
struct NativeFileStorage {
    unsigned int streamState[0x20 / 4];
    char path[0x400];
    unsigned int pathFlags;
    unsigned int implementationState[(0x564 - 0x424) / 4];
    void* implementation;
};

class FileStream {
public:
    FileStream(const char* name, int flags);
    virtual ~FileStream();
    bool IsOpen() const { return isOpen; }

private:
    bool isOpen;   // +4
    unsigned char streamPadding[3];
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
};

class PlayerBase {
public:
    virtual ~PlayerBase();
};

class Player : public PlayerBase, public Character {
public:
    static Player* s_player;
};

class Script {
public:
    unsigned char unknown0[8];
    int state;   // +8
};

class Mission {
public:
    int unknown0;
    int state;   // +4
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

// STLport vector<bool>, iterated bit by bit.
struct BitIterator {
    BitIterator() : p(0), offset(0) {}

    bool operator!=(const BitIterator& other) const { return p != other.p || offset != other.offset; }
    void operator++()
    {
        if (offset++ == 31) {
            offset = 0;
            ++p;
        }
    }
    unsigned int* p;
    unsigned int offset;
};

template <class T> class GameAllocator;

namespace std {
template <class T, class Allocator> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    // Library code; the static initializer takes its address.
    ~vector();

private:
    T* start;
    T* finish;
    T* endOfStorage;
};

template <class Allocator> class vector<bool, Allocator> {
public:
    vector() : endOfStorage(0) {}
    ~vector();
    BitIterator begin() const { return start; }
    BitIterator end() const { return finish; }

private:
    BitIterator start;
    BitIterator finish;
    unsigned int* endOfStorage;
};
}

typedef std::vector<bool, GameAllocator<bool> > BitVector;
typedef std::vector<int, GameAllocator<int> > IntVector;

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

    Persistence();
    virtual ~Persistence();

private:
    int stream; // +4
};

class SaveGame : public Persistence {
public:
    struct BlockV3D : public Persistence::Block {
        virtual ~BlockV3D() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        float x, y, z;
    };

    struct BlockAmmo : public Persistence::Block {
        virtual ~BlockAmmo() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int type, context, count;
    };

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
    static bool Exists();

    static BitVector s_carCollectibleSwitch;
    static BitVector s_boatCollectibleSwitch;
    static IntVector s_missionInterLockID;
    static IntVector s_missionInterLockValue;
};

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

// Reports whether the default save file opens for reading (FileStream flags 129).
bool SaveGame::Exists()
{
    FileStream file(GetDefaultFilename(), 129);
    return file.IsOpen();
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
