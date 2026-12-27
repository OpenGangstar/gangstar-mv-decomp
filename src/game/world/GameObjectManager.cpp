// GameObjectManager.cpp: one source for the retail translation unit GameObjectManager.cpp
// (STT_FILE #2104), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// bodies of the former per-function units (GameObjectManagerLists.cpp,
// GameObjectManagerMetatypeKinds.cpp, StructsRecordReads.cpp and the others listed in
// docs/matches/tu-game-object-manager.md) on one class view. Functions appear in retail
// address order.
//
// It also absorbs the former bespoke-profile units (got-tools v3.7.7): LoadMetatypes,
// CreateGameObjectFromMetatype, spawnNPC at a position, LoadSpawnPoints,
// Structs::SpawnPoint::Read and Structs::Vehicle::Read.
//
// Retail built this TU without -fdata-sections: the three kind-check switch tables share
// one section anchor, and _ZTV17GameObjectManager sits in plain .data.rel.ro.
//
// Reconstructed from Miami retail assembly. Where an operation matches, names and shapes
// follow gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984
// (src/game/world/GameObjectManager.cpp and ObjectData.h); the WCH MIT notice is retained
// at src/game/world/WCH-LICENSE.txt. Miami metatype ids, layouts and line numbers are
// independently observed.
//
// The Structs readers come from the generated header readstrct_GameplayPrimitives.h and
// are retail-WEAK copies kept from this TU. Retail never inlines them (Marker::Read stays
// a call even inside Item::Read), so they are written as COMDAT inline members marked
// noinline. The three-argument tracked operator new and AnimationManager::getInstance
// are retail-WEAK out-of-line copies too and are written the same way.
//
// Class views are partial: offsets are those of the retail loads and stores, gaps are
// unobserved padding, and only consumed members are declared. Allocation sizes passed to
// the tracked operator new are the retail constants; the class views are padded to them.

typedef unsigned int size_t;

extern "C" long lrand48();
extern "C" int strncasecmp(const char* left, const char* right, unsigned int size);

static inline int rand()
{
    return (int)lrand48();
}

void* CustomAlloc(size_t size, const char* file, int line, int category);
void operator delete(void*) throw();
void operator delete[](void*) throw();

// Tracked allocation. The four-argument form is inlined; the three-argument form defaults
// the category and stays an out-of-line WEAK copy in retail.
inline void* operator new(size_t size, const char* file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

inline __attribute__((noinline)) void* operator new(size_t size, const char* file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

// Retail keeps this TU's read-only data in one anchored .rodata block: the switch tables,
// unreferenced gameloft::ai arrays from a shared header, then the source-path strings, with
// strings of the bespoke-profile functions in between. The three strings used here are
// named arrays, each in its own section, so that each can be placed at its retail address
// inside that block. The sections use GCC's default name for each object
// (.rodata._ZL<length><name>), as -fdata-sections would.
#define GOM_STRING(name, length) \
    static const char name[] __attribute__((section(".rodata._ZL" #length #name)))
GOM_STRING(kGeneratedPrimitivesFile, 24) =
    "..\\..\\..\\project_vs2008/..\\sources/Generated/readstrct_GameplayPrimitives.h";
GOM_STRING(kGameObjectManagerFile, 22) =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\World\\GameObjectManager.cpp";
GOM_STRING(kAnimationManagerFile, 21) =
    "..\\..\\..\\project_vs2008/..\\sources/Game/Gangstar/AnimationManager.h";

#define GOM_FILE kGameObjectManagerFile

// ---------------------------------------------------------------------------
// glitch: partial value types.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;

    // User-provided, as in the verified spawnNPC-at-position unit: retail passes the
    // by-value vector3d argument by invisible reference.
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
} // namespace core
namespace collada {
class CColladaFactory;
} // namespace collada
} // namespace glitch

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

typedef glitch::core::vector3d<float> Vector3;

class CLightFactory {
public:
    static glitch::collada::CColladaFactory* getInstance();
};

// ---------------------------------------------------------------------------
// Data streams and the generated readers.

class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    BufferStream(int mode, int size, void* buffer);
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream& source, int size);
    const char* GetPtr() const;

private:
    char localBuffer[1024];
    int mode;
    char* data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char* filename, int mode);
    virtual ~ResStream();

private:
    bool unknown1053;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream& stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    int ReadInt();
    float ReadFloat();
    bool ReadBoolean();
    char* ReadAndAllocateString();
    int Peek4();

private:
    Stream* stream;
    bool swapBytes;
};

typedef char BufferStreamStackSize[sizeof(BufferStream) == 1056 ? 1 : -1];
typedef char ResStreamStackSize[sizeof(ResStream) == 1056 ? 1 : -1];
typedef char DataStreamStackSize[sizeof(DataStream) == 16 ? 1 : -1];

#define GOM_READER __attribute__((noinline))

namespace Structs {

struct SVector3 {
    int X, Y, Z;
    GOM_READER void Read(DataStream& stream)
    {
        X = stream.ReadInt();
        Y = stream.ReadInt();
        Z = stream.ReadInt();
    }
};

struct SColor {
    int r, g, b, a;
    GOM_READER void Read(DataStream& stream)
    {
        r = stream.ReadInt();
        g = stream.ReadInt();
        b = stream.ReadInt();
        a = stream.ReadInt();
    }
};

struct GameObjectHeader {
    int type;
    char* name;
};

// Miami's observed serialized prefix is 64 bytes, with two vectors and a final integer.
// Field meanings inherited from WCH remain provisional.
struct GameObjectBasic : GameObjectHeader {
    int flags;
    int list;
    int unknown16;
    int highlight;
    char* sceneName;
    char* nodeName;
    int poolSize;
    SVector3 position;
    SVector3 rotation;
    int unknown60;
    GOM_READER void Read(DataStream& stream)
    {
        type = stream.ReadInt();
        name = stream.ReadAndAllocateString();
        flags = stream.ReadInt();
        list = stream.ReadInt();
        unknown16 = stream.ReadInt();
        highlight = stream.ReadInt();
        sceneName = stream.ReadAndAllocateString();
        nodeName = stream.ReadAndAllocateString();
        poolSize = stream.ReadInt();
        position.Read(stream);
        rotation.Read(stream);
        unknown60 = stream.ReadInt();
    }
};

struct Marker : GameObjectBasic {
    int unknown64, unknown68;
    GOM_READER void Read(DataStream& stream)
    {
        GameObjectBasic::Read(stream);
        unknown64 = stream.ReadInt();
        unknown68 = stream.ReadInt();
    }
};

struct Item : Marker {
    int unknown72, unknown76, unknown80;
    GOM_READER void Read(DataStream& stream)
    {
        Marker::Read(stream);
        unknown72 = stream.ReadInt();
        unknown76 = stream.ReadInt();
        unknown80 = stream.ReadInt();
    }
};

struct Rocket : GameObjectBasic {
    int unknown64, unknown68, unknown72, unknown76, unknown80, unknown84, unknown88;
    GOM_READER void Read(DataStream& stream)
    {
        GameObjectBasic::Read(stream);
        unknown64 = stream.ReadInt();
        unknown68 = stream.ReadInt();
        unknown72 = stream.ReadInt();
        unknown76 = stream.ReadInt();
        unknown80 = stream.ReadInt();
        unknown84 = stream.ReadInt();
        unknown88 = stream.ReadInt();
    }
};

struct Grenade : GameObjectBasic {
    int values[7]; // +0x40
    GOM_READER void Read(DataStream& stream)
    {
        GameObjectBasic::Read(stream);
        values[0] = stream.ReadInt();
        values[1] = stream.ReadInt();
        values[2] = stream.ReadInt();
        values[3] = stream.ReadInt();
        values[4] = stream.ReadInt();
        values[5] = stream.ReadInt();
        values[6] = stream.ReadInt();
    }
};

struct Molotov : GameObjectBasic {
    int values[7]; // +0x40
    GOM_READER void Read(DataStream& stream)
    {
        GameObjectBasic::Read(stream);
        values[0] = stream.ReadInt();
        values[1] = stream.ReadInt();
        values[2] = stream.ReadInt();
        values[3] = stream.ReadInt();
        values[4] = stream.ReadInt();
        values[5] = stream.ReadInt();
        values[6] = stream.ReadInt();
    }
};

// Basic object data followed by a counted int array.
struct Path : GameObjectBasic {
    int count;   // +0x40
    int* values; // +0x44
    GOM_READER void Read(DataStream& stream)
    {
        GameObjectBasic::Read(stream);
        count = stream.ReadInt();
        values = static_cast<int*>(CustomAlloc(static_cast<unsigned int>(count) * sizeof(int),
            kGeneratedPrimitivesFile, 213, 2));
        for (int i = 0; i < count; ++i)
            values[i] = stream.ReadInt();
    }
};

struct Character : GameObjectBasic {
    int values[8]; // +0x40
    GOM_READER void Read(DataStream& stream)
    {
        GameObjectBasic::Read(stream);
        values[0] = stream.ReadInt();
        values[1] = stream.ReadInt();
        values[2] = stream.ReadInt();
        values[3] = stream.ReadInt();
        values[4] = stream.ReadInt();
        values[5] = stream.ReadInt();
        values[6] = stream.ReadInt();
        values[7] = stream.ReadInt();
    }
};

struct Player : Character {
    float value96;  // +0x60
    int value100;   // +0x64
    float value104; // +0x68
    int value108;   // +0x6c
    GOM_READER void Read(DataStream& stream)
    {
        Character::Read(stream);
        value96 = stream.ReadFloat();
        value100 = stream.ReadInt();
        value104 = stream.ReadFloat();
        value108 = stream.ReadInt();
    }
};

struct SpawnPoint : GameObjectBasic {
    int unknown64;
    int count;
    int* values;
    int unknown76;
    int unknown80;
    GOM_READER void Read(DataStream& stream)
    {
        GameObjectBasic::Read(stream);
        unknown64 = stream.ReadInt();
        count = stream.ReadInt();
        values = static_cast<int*>(
            CustomAlloc(static_cast<unsigned int>(count) * sizeof(int), kGeneratedPrimitivesFile, 310, 2));
        for (int i = 0; i < count; ++i)
            values[i] = stream.ReadInt();
        unknown76 = stream.ReadInt();
        unknown80 = stream.ReadInt();
    }
};

struct SpawnZone : SpawnPoint {
    int unknown84;    // +0x54
    int unknown88;    // +0x58
    SVector3 minimum; // +0x5c
    SVector3 maximum; // +0x68
    GOM_READER void Read(DataStream& stream)
    {
        SpawnPoint::Read(stream);
        unknown84 = stream.ReadInt();
        unknown88 = stream.ReadInt();
        minimum.Read(stream);
        maximum.Read(stream);
    }
};

struct NPC : GameObjectBasic {
    int unknown64, unknown68, unknown72, unknown76, unknown80, unknown84;
    char* unknown88;
    int unknown92;
    float unknown96;
    int unknown100;
    float unknown104;
    int unknown108;
    float unknown112, unknown116, unknown120, unknown124;
    int unknown128, unknown132;
    float unknown136;
    int unknown140;
    float unknown144;
    int unknown148, unknown152, unknown156, unknown160, unknown164;
    GOM_READER void Read(DataStream& stream)
    {
        GameObjectBasic::Read(stream);
        unknown64 = stream.ReadInt();
        unknown68 = stream.ReadInt();
        unknown72 = stream.ReadInt();
        unknown76 = stream.ReadInt();
        unknown80 = stream.ReadInt();
        unknown84 = stream.ReadInt();
        unknown88 = stream.ReadAndAllocateString();
        unknown92 = stream.ReadInt();
        unknown96 = stream.ReadFloat();
        unknown100 = stream.ReadInt();
        unknown104 = stream.ReadFloat();
        unknown108 = stream.ReadInt();
        unknown112 = stream.ReadFloat();
        unknown116 = stream.ReadFloat();
        unknown120 = stream.ReadFloat();
        unknown124 = stream.ReadFloat();
        unknown128 = stream.ReadInt();
        unknown132 = stream.ReadInt();
        unknown136 = stream.ReadFloat();
        unknown140 = stream.ReadInt();
        unknown144 = stream.ReadFloat();
        unknown148 = stream.ReadInt();
        unknown152 = stream.ReadInt();
        unknown156 = stream.ReadInt();
        unknown160 = stream.ReadInt();
        unknown164 = stream.ReadInt();
    }
};

struct EnvZone : GameObjectBasic {
    SColor color64;     // +0x40
    char* name80;       // +0x50
    SColor color84;     // +0x54
    SVector3 vector100; // +0x64
    SVector3 vector112; // +0x70
    char* name124;      // +0x7c
    char* name128;      // +0x80
    SColor color132;    // +0x84
    GOM_READER void Read(DataStream& stream)
    {
        GameObjectBasic::Read(stream);
        color64.Read(stream);
        name80 = stream.ReadAndAllocateString();
        color84.Read(stream);
        vector100.Read(stream);
        vector112.Read(stream);
        name124 = stream.ReadAndAllocateString();
        name128 = stream.ReadAndAllocateString();
        color132.Read(stream);
    }
};

// From the generated header readstrct_Vehicles.h.
struct Vehicle : GameObjectBasic {
    int unknown64, unknown68, unknown72;
    float unknown76;
    int unknown80, unknown84, unknown88, unknown92, unknown96;
    int count100;
    int* values104;
    int unknown108, unknown112;
    float unknown116, unknown120;
    int unknown124;
    float unknown128;
    int unknown132, unknown136;
    char* unknown140;
    int unknown144, unknown148;
    bool unknown152;
    unsigned char unobserved153[3];
    int unknown156, unknown160, unknown164, unknown168, unknown172, unknown176, unknown180;
    char* unknown184;
    int unknown188;
    float unknown192, unknown196, unknown200, unknown204, unknown208, unknown212, unknown216, unknown220;
    int unknown224, unknown228, unknown232;
    GOM_READER void Read(DataStream& stream)
    {
        GameObjectBasic::Read(stream);
        unknown64 = stream.ReadInt();
        unknown68 = stream.ReadInt();
        unknown72 = stream.ReadInt();
        unknown76 = stream.ReadFloat();
        unknown80 = stream.ReadInt();
        unknown84 = stream.ReadInt();
        unknown88 = stream.ReadInt();
        unknown92 = stream.ReadInt();
        unknown96 = stream.ReadInt();
        count100 = stream.ReadInt();
        values104 = static_cast<int*>(CustomAlloc(static_cast<unsigned int>(count100) * sizeof(int),
            "..\\..\\..\\project_vs2008/..\\sources/Generated/readstrct_Vehicles.h", 194, 2));
        for (int i = 0; i < count100; ++i)
            values104[i] = stream.ReadInt();
        unknown108 = stream.ReadInt();
        unknown112 = stream.ReadInt();
        unknown116 = stream.ReadFloat();
        unknown120 = stream.ReadFloat();
        unknown124 = stream.ReadInt();
        unknown128 = stream.ReadFloat();
        unknown132 = stream.ReadInt();
        unknown136 = stream.ReadInt();
        unknown140 = stream.ReadAndAllocateString();
        unknown144 = stream.ReadInt();
        unknown148 = stream.ReadInt();
        unknown152 = stream.ReadBoolean();
        unknown156 = stream.ReadInt();
        unknown160 = stream.ReadInt();
        unknown164 = stream.ReadInt();
        unknown168 = stream.ReadInt();
        unknown172 = stream.ReadInt();
        unknown176 = stream.ReadInt();
        unknown180 = stream.ReadInt();
        unknown184 = stream.ReadAndAllocateString();
        unknown188 = stream.ReadInt();
        unknown192 = stream.ReadFloat();
        unknown196 = stream.ReadFloat();
        unknown200 = stream.ReadFloat();
        unknown204 = stream.ReadFloat();
        unknown208 = stream.ReadFloat();
        unknown212 = stream.ReadFloat();
        unknown216 = stream.ReadFloat();
        unknown220 = stream.ReadFloat();
        unknown224 = stream.ReadInt();
        unknown228 = stream.ReadInt();
        unknown232 = stream.ReadInt();
    }
};

// Moto adds one integer; its reader is small enough that retail inlines it.
struct Moto : Vehicle {
    int unknown236; // +0xec
    void Read(DataStream& stream)
    {
        Vehicle::Read(stream);
        unknown236 = stream.ReadInt();
    }
};

struct Boat : Vehicle {
    bool flag;     // +0xec
    int values[3]; // +0xf0
    GOM_READER void Read(DataStream& stream)
    {
        Vehicle::Read(stream);
        flag = stream.ReadBoolean();
        values[0] = stream.ReadInt();
        values[1] = stream.ReadInt();
        values[2] = stream.ReadInt();
    }
};

struct Helicopter : Vehicle {
};

struct Weapon : GameObjectBasic {
    int unknown64, unknown68, unknown72, unknown76, unknown80;
    int unknown84, unknown88, unknown92, unknown96;
    char* unknown100;
    bool unknown104, unknown105, unknown106, unknown107;
    int unknown108, unknown112, unknown116, unknown120, unknown124, unknown128;
    GOM_READER void Read(DataStream& stream)
    {
        GameObjectBasic::Read(stream);
        unknown64 = stream.ReadInt();
        unknown68 = stream.ReadInt();
        unknown72 = stream.ReadInt();
        unknown76 = stream.ReadInt();
        unknown80 = stream.ReadInt();
        unknown84 = stream.ReadInt();
        unknown88 = stream.ReadInt();
        unknown92 = stream.ReadInt();
        unknown96 = stream.ReadInt();
        unknown100 = stream.ReadAndAllocateString();
        unknown104 = stream.ReadBoolean();
        unknown105 = stream.ReadBoolean();
        unknown106 = stream.ReadBoolean();
        unknown107 = stream.ReadBoolean();
        unknown108 = stream.ReadInt();
        unknown112 = stream.ReadInt();
        unknown116 = stream.ReadInt();
        unknown120 = stream.ReadInt();
        unknown124 = stream.ReadInt();
        unknown128 = stream.ReadInt();
    }
};

struct Checkpoint : Marker {
    int unknown72, unknown76, unknown80;
    bool unknown84;
    GOM_READER void Read(DataStream& stream)
    {
        Marker::Read(stream);
        unknown72 = stream.ReadInt();
        unknown76 = stream.ReadInt();
        unknown80 = stream.ReadInt();
        unknown84 = stream.ReadBoolean();
    }
};

struct CheckpointShop : Checkpoint {
};

struct CheckpointTeleport : Checkpoint {
};

struct SceneCamera : GameObjectBasic {
    bool unknown64;
    unsigned char unobserved65[3];
    float unknown68, unknown72, unknown76;
    SVector3 unknown80;
    GOM_READER void Read(DataStream& stream)
    {
        GameObjectBasic::Read(stream);
        unknown64 = stream.ReadBoolean();
        unknown68 = stream.ReadFloat();
        unknown72 = stream.ReadFloat();
        unknown76 = stream.ReadFloat();
        unknown80.Read(stream);
    }
};

struct CoverObject : GameObjectBasic {
};

struct Metro : GameObjectBasic {
};

} // namespace Structs

// ---------------------------------------------------------------------------
// LevelObject (44 bytes): virtual slots in retail order as far as this TU calls them.

class GameObjectList;

class PhysicAttributes {
public:
    void Init(unsigned short region, unsigned short surface, const Vector3& position);
};

class LevelObject {
public:
    LevelObject();

    virtual void v00();
    virtual void v01();
    virtual void v02();
    virtual ~LevelObject();
    virtual void v05();
    virtual void v06();
    virtual void v07();
    virtual void v08();
    virtual void v09();
    virtual void v10();
    virtual void v11();
    virtual void v12();
    virtual void v13();
    virtual void v14();
    virtual void v15();
    virtual void WarmUp();                          // 16 (+0x40)
    virtual void OnSpawn();                         // 17 (+0x44)
    virtual void OnDespawn();                       // 18 (+0x48)
    virtual void v19();
    virtual void v20();
    virtual void v21();
    virtual void v22();
    virtual Vector3 GetPosition() const;            // 23 (+0x5c)
    virtual void v24();
    virtual void v25();
    virtual void v26();
    virtual void SetPosition(const Vector3& position); // 27 (+0x6c)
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
    virtual void v41();
    virtual void v42();
    virtual void disable();                         // 43 (+0xac)

    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);
    int GetMetatype();
    int GetMetatype() const;
    int getFrameActions() const;

    static signed char s_type[];

    unsigned short flags;           // +0x04
    unsigned char unobserved6[0x0c - 0x06];
    LevelObject* next;              // +0x0c
    unsigned char unobserved10[0x18 - 0x10];
    PhysicAttributes* physicAttributes; // +0x18
    char* pendingData;              // +0x1c
    GameObjectList* objectList;     // +0x20
    unsigned char objectType;       // +0x24, index into s_type
    unsigned char unobserved25[0x2c - 0x25];
};

class Character : public LevelObject {
public:
    void initInVehicle(class Vehicle* vehicle);
};

// Vehicle: LevelObject plus a marker base; slot 57 loads the shared vehicle record and the
// concrete vehicles add their own loader as slot 101.
class Vehicle : public LevelObject {
public:
    virtual void v44();
    virtual void v45();
    virtual void v46();
    virtual void v47();
    virtual void v48();
    virtual void v49();
    virtual void v50();
    virtual void v51();
    virtual void v52();
    virtual void v53();
    virtual void v54();
    virtual void v55();
    virtual void v56();
    virtual void Load(const Structs::Vehicle& data); // 57 (+0xe4)
    virtual void v58();
    virtual void v59();
    virtual void v60();
    virtual void v61();
    virtual void v62();
    virtual void v63();
    virtual void v64();
    virtual void v65();
    virtual void v66();
    virtual void v67();
    virtual void v68();
    virtual void v69();
    virtual void v70();
    virtual void v71();
    virtual void v72();
    virtual void v73();
    virtual void v74();
    virtual void v75();
    virtual void v76();
    virtual void v77();
    virtual void v78();
    virtual void v79();
    virtual void v80();
    virtual void v81();
    virtual void v82();
    virtual void v83();
    virtual void v84();
    virtual void v85();
    virtual void v86();
    virtual void v87();
    virtual void v88();
    virtual void v89();
    virtual void v90();
    virtual void v91();
    virtual void v92();
    virtual void v93();
    virtual void v94();
    virtual void v95();
    virtual void v96();
    virtual void v97();
    virtual void v98();
    virtual void v99();
    virtual void v100();

    void setDriver(Character* driver);
    unsigned int metatypeCount() const { return metatypesEnd - metatypes; }

    unsigned char unobserved2c[0x338 - 0x2c];
    int* metatypes;    // +0x338
    int* metatypesEnd; // +0x33c
    unsigned char unobserved340[0x424 - 0x340];
};

class Car : public Vehicle {
public:
    Car();
};

class Moto : public Vehicle {
public:
    Moto();
    virtual void Load(const Structs::Moto& data);       // 101 (+0x194)

    unsigned char unobserved424[0x464 - 0x424];
};

class Boat : public Vehicle {
public:
    Boat();
    virtual void Load(const Structs::Boat& data);       // 101 (+0x194)

    unsigned char unobserved424[0x45c - 0x424];
};

class Helicopter : public Vehicle {
public:
    Helicopter();
    virtual void Load(const Structs::Helicopter& data); // 101 (+0x194)

    unsigned char unobserved424[0x45c - 0x424];
};

class Weapon : public LevelObject {
public:
    Weapon();
    void Load(const Structs::Weapon& data);

    unsigned char unobserved2c[164 - 0x2c];
};

class Molotov : public LevelObject {
public:
    Molotov();
    void Load(const Structs::Molotov& data);

    unsigned char unobserved2c[196 - 0x2c];
};

class Grenade : public LevelObject {
public:
    Grenade();
    void Load(const Structs::Grenade& data);

    unsigned char unobserved2c[192 - 0x2c];
};

class Rocket : public LevelObject {
public:
    Rocket();
    void Load(const Structs::Rocket& data);

    unsigned char unobserved2c[116 - 0x2c];
};

// SceneCamera keeps its LevelObject base at +0x2c.
class SceneCameraBase {
public:
    virtual void s00();

    unsigned char unobserved4[0x2c - 4];
};

class SceneCamera : public SceneCameraBase, public LevelObject {
public:
    SceneCamera();
    void Load(const Structs::SceneCamera& data);

    unsigned char unobserved58[156 - 0x58];
};

class NPC : public Character {
public:
    NPC();
    void Load(const Structs::NPC& data);

    unsigned char unobserved2c[0x714 - 0x2c];
};

// Player keeps its LevelObject base at +4; slot 3 of the primary base loads the record.
class PlayerBase {
public:
    virtual void p00();
    virtual void p01();
    virtual void p02();
    virtual void Load(const Structs::Player& data, int flags); // 3 (+0x0c)
};

class Player : public PlayerBase, public Character {
public:
    Player();
    virtual void Load(const Structs::Player& data, int flags);

    unsigned char unobserved30[2032 - 0x30];
};

class Checkpoint : public LevelObject {
public:
    Checkpoint();
    void Load(const Structs::Checkpoint& data);

    unsigned char unobserved2c[92 - 0x2c];
};

class Shop : public LevelObject {
public:
    Shop();
    void Load(const Structs::CheckpointShop& data);

    unsigned char unobserved2c[100 - 0x2c];
};

class Teleport : public LevelObject {
public:
    Teleport();
    void Load(const Structs::CheckpointTeleport& data);
    static void PairUpTeleports();

    unsigned char unobserved2c[104 - 0x2c];
};

class Transformation : public LevelObject {
public:
    Transformation();
    void Load(const Structs::Marker& data, glitch::collada::CColladaFactory* factory);

    unsigned char unobserved2c[76 - 0x2c];
};

class Path : public LevelObject {
public:
    Path();
    void Load(const Structs::Path& data, glitch::collada::CColladaFactory* factory);

    unsigned char unobserved2c[128 - 0x2c];
};

class Item : public LevelObject {
public:
    Item();
    void Load(const Structs::Item& data);

    unsigned char unobserved2c[108 - 0x2c];
};

class CoverObject : public LevelObject {
public:
    CoverObject();
    void Load(const Structs::CoverObject& data);

    unsigned char unobserved2c[48 - 0x2c];
};

class Metro : public LevelObject {
public:
    Metro();
    void Load(const Structs::Metro& data);

    unsigned char unobserved2c[112 - 0x2c];
};

class EnvZone : public LevelObject {
public:
    EnvZone();
    void Load(const Structs::EnvZone& data);

    unsigned char unobserved2c[100 - 0x2c];
};

// Spawn points are not LevelObjects: LoadGameObject loads them and returns null.
class SpawnPoint {
public:
    SpawnPoint();
    void Load(const Structs::SpawnPoint& data);
    static void releaseSpawnObject(LevelObject* object);

    unsigned char unobserved0[48];
};

class SpawnZone {
public:
    SpawnZone();
    virtual void z00();
    virtual void z01();
    virtual void Load(const Structs::SpawnZone& data); // 2 (+0x08)

    unsigned char unobserved4[144 - 4];
};

class Lock {
public:
    static Lock* getInstance();
    void setTarget(LevelObject* target);
    LevelObject* getTarget() const { return target; }

    int unknown0;
    LevelObject* target; // +0x04
};

class AnimationManager {
public:
    AnimationManager();

    // Out-of-line WEAK copy of the header's singleton accessor.
    __attribute__((noinline)) static AnimationManager* getInstance()
    {
        if (!s_animMgr) {
            s_animMgr = new (kAnimationManagerFile, 180, 1)
                AnimationManager();
            s_animMgr->init();
        }
        return s_animMgr;
    }
    void init();
    const void* getDrivingAnimList(Character& character, const Vehicle& vehicle) const;

    static AnimationManager* s_animMgr;

private:
    unsigned char unobserved[0x48];
};

// ---------------------------------------------------------------------------
// GameObjectList (12 bytes): an intrusive list of LevelObjects.

class GameObjectList {
public:
    GameObjectList();
    virtual ~GameObjectList();
    virtual void Add(LevelObject* object, bool flag);           // 2 (+0x08)
    virtual LevelObject* Remove(LevelObject* object);           // 3 (+0x0c)
    virtual LevelObject* RemoveAndDestroy(LevelObject* object); // 4 (+0x10)
    LevelObject* GetFirst() const;
    LevelObject* GetGameObjectByName(const char* name, bool flag, bool respawnDead) const;
    void Clear();

private:
    LevelObject* first; // +4
    LevelObject* last;  // +8
};

// ---------------------------------------------------------------------------
// GameObjectManager (1084 bytes). The destructor is the key function, so this file emits
// the four-slot vtable _ZTV17GameObjectManager.

class GameObjectManager {
public:
    GameObjectManager();
    virtual ~GameObjectManager();
    virtual LevelObject* Remove(LevelObject* object);           // 2 (+0x08)
    virtual LevelObject* RemoveAndDestroy(LevelObject* object); // 3 (+0x0c)

    static bool isVehicle(const LevelObject* object);
    static bool isCop(int metatype);
    static bool isCritter(int metatype);
    static bool isBoat(int metatype);
    static bool isMoto(int metatype);
    static bool isHelicopter(int metatype);
    static bool isCharacter(const LevelObject* object);
    static bool isProjectile(const LevelObject* object);
    void AddGameObjectOfType(int type);
    void RemoveGameObjectOfType(int type);
    GameObjectList* getObjectList(int list);
    LevelObject* despawn(LevelObject* object);
    void Clear();
    LevelObject* GetFirst(int list);
    void Add(LevelObject* object, int list);
    LevelObject* GetGameObjectByName(const char* name, bool respawnDead) const;
    int GetMetatypeFromName(const char* name);
    void LoadMetatypes();
    void ConnectTeleportNodes();
    static bool isHelicopter(LevelObject* object);
    static bool isMoto(LevelObject* object);
    static bool isBoat(LevelObject* object);
    static bool isCar(LevelObject* object);
    static bool isCritter(LevelObject* object);
    static bool isCop(LevelObject* object);
    static bool isCop(const Character* character);
    static void Setup();
    LevelObject* LoadGameObject(DataStream& stream);
    LevelObject* CreateGameObjectFromMetatype(int metatype);
    LevelObject* SpawnGameObject(int metatype);
    NPC* spawnNPC(int metatype, int variant, int chance);
    NPC* spawnNPC(int metatype, int variant, Vector3 position, unsigned short region,
                  unsigned short surface);
    void LoadSpawnPoints(const char* filename);
    void Load(char* filename);
    Character* spawnNPCInVehicle(Vehicle* vehicle, int metatype);

    static GameObjectManager* s_gom;

private:
    unsigned char unobserved4[0x408 - 4];
    int metatypeCount;          // +0x408
    unsigned char** metatypeData; // +0x40c
    int* metatypeSizes;         // +0x410
    int* typeCounts;            // +0x414
    GameObjectList list0;       // +0x418
    GameObjectList list2;       // +0x424
    GameObjectList list1;       // +0x430
};

// ---------------------------------------------------------------------------
// Functions, in retail address order.

// The kind checks map LevelObject::s_type through switches that GCC converts into byte
// lookup tables. Switching on the object-type enum keeps forwprop from narrowing the
// switch to signed char.
enum ObjectType { OBJECT_TYPE_COUNT = 31, OBJECT_TYPE_FORCE_DWORD = 0x7fffffff };

bool GameObjectManager::isVehicle(const LevelObject* object)
{
    if (!object)
        return false;
    switch (static_cast<ObjectType>(LevelObject::s_type[object->objectType])) {
    case 2:
    case 3:
    case 4:
    case 5:
    case 6:
        return true;
    default:
        return false;
    }
}

bool GameObjectManager::isCop(int metatype)
{
    switch (metatype) {
    case 59: case 60: case 61:
    case 90: case 91: case 92:
    case 168: case 169: case 170: case 171:
    case 190: case 191:
    case 196:
        return true;
    default:
        return false;
    }
}

bool GameObjectManager::isCritter(int metatype)
{
    switch (metatype) {
    case 4:
    case 118:
        return true;
    default:
        return false;
    }
}

bool GameObjectManager::isBoat(int metatype)
{
    switch (metatype) {
    case 58: case 59:
    case 96:
    case 184:
    case 193:
    case 253:
        return true;
    default:
        return false;
    }
}

bool GameObjectManager::isMoto(int metatype)
{
    switch (metatype) {
    case 66:
    case 75:
    case 137:
        return true;
    default:
        return false;
    }
}

bool GameObjectManager::isHelicopter(int metatype)
{
    switch (metatype) {
    case 62:
    case 129:
        return true;
    default:
        return false;
    }
}

bool GameObjectManager::isCharacter(const LevelObject* object)
{
    if (!object)
        return false;
    switch (static_cast<ObjectType>(LevelObject::s_type[object->objectType])) {
    case 1:
    case 8:
    case 11:
    case 25:
        return true;
    default:
        return false;
    }
}

bool GameObjectManager::isProjectile(const LevelObject* object)
{
    if (!object)
        return false;
    switch (static_cast<ObjectType>(LevelObject::s_type[object->objectType])) {
    case 18:
    case 19:
    case 20:
        return true;
    default:
        return false;
    }
}

void GameObjectManager::AddGameObjectOfType(int type)
{
    ++typeCounts[type];
}

void GameObjectManager::RemoveGameObjectOfType(int type)
{
    --typeCounts[type];
}

LevelObject* GameObjectManager::Remove(LevelObject* object)
{
    // Miami adds a null check that WCH lacks.
    if (object->objectList)
        return object->objectList->Remove(object);
    return 0;
}

LevelObject* GameObjectManager::RemoveAndDestroy(LevelObject* object)
{
    if (!object)
        return 0;
    RemoveGameObjectOfType(LevelObject::s_type[object->objectType]);
    return object->objectList->RemoveAndDestroy(object);
}

GameObjectList* GameObjectManager::getObjectList(int list)
{
    if (list == 0)
        return &list0;
    if (list == 2)
        return &list2;
    return &list1;
}

// Removes an object from play and returns the next object to visit. Spawned cops and
// vehicles go back to their spawn point first.
LevelObject* GameObjectManager::despawn(LevelObject* object)
{
    if (object == Lock::getInstance()->getTarget())
        Lock::getInstance()->setTarget(0);
    if (object->pendingData) {
        LevelObject* next = object->next;
        object->disable();
        return next;
    }
    object->OnDespawn();
    if ((object->flags & 0x100)
        && (LevelObject::s_type[object->objectType] == 8 || isVehicle(object))) {
        SpawnPoint::releaseSpawnObject(object);
        return Remove(object);
    }
    return RemoveAndDestroy(object);
}

// Clears the three tracked lists, then deletes the singleton.
void GameObjectManager::Clear()
{
    if (s_gom) {
        list0.Clear();
        list2.Clear();
        list1.Clear();
    }
    delete this;
    s_gom = 0;
}

LevelObject* GameObjectManager::GetFirst(int list)
{
    switch (list) {
    case 0: return list0.GetFirst();
    case 1: return list1.GetFirst();
    default: return list2.GetFirst();
    }
}

void GameObjectManager::Add(LevelObject* object, int list)
{
    switch (list) {
    case 0: list0.Add(object, false); break;
    case 1: list1.Add(object, false); break;
    default: list2.Add(object, false); break;
    }
}

LevelObject* GameObjectManager::GetGameObjectByName(const char* name, bool respawnDead) const
{
    LevelObject* object = list0.GetGameObjectByName(name, true, respawnDead);
    if (object)
        return object;
    object = list2.GetGameObjectByName(name, true, respawnDead);
    if (object)
        return object;
    return list1.GetGameObjectByName(name, true, respawnDead);
}

// Finds the metatype whose name is the longest prefix of the given name, ignoring case.
// Returns its index, or -1 if there is none.
int GameObjectManager::GetMetatypeFromName(const char* name)
{
    int result = -1;
    int bestLength = 0;
    for (int i = 0; i < metatypeCount; i++) {
        BufferStream bufferStream(1, metatypeSizes[i], metatypeData[i]);
        DataStream dataStream(bufferStream, DataStream::LittleEndian);
        if (dataStream.ReadInt() != -1) {
            int length = dataStream.ReadInt();
            const char* metatypeName = bufferStream.GetPtr();
            if (length > bestLength && !strncasecmp(name, metatypeName, length)) {
                bestLength = length;
                result = i;
            }
        }
    }
    return result;
}

void GameObjectManager::LoadMetatypes()
{
    ResStream buffer("./metatypes.gmap", 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    metatypeCount = stream.ReadInt();
    metatypeData = static_cast<unsigned char**>(
        CustomAlloc(static_cast<unsigned int>(metatypeCount) * sizeof(*metatypeData), GOM_FILE, 419, 2));
    metatypeSizes = static_cast<int*>(
        CustomAlloc(static_cast<unsigned int>(metatypeCount) * sizeof(*metatypeSizes), GOM_FILE, 420, 2));
    for (int i = 0; i < metatypeCount; ++i) {
        metatypeSizes[i] = stream.ReadInt();
        metatypeData[i] = static_cast<unsigned char*>(
            CustomAlloc(static_cast<unsigned int>(metatypeSizes[i]), GOM_FILE, 424, 2));
        stream.Read(metatypeData[i], metatypeSizes[i]);
    }
}

void GameObjectManager::ConnectTeleportNodes()
{
    Teleport::PairUpTeleports();
}

bool GameObjectManager::isHelicopter(LevelObject* object)
{
    return object && isHelicopter(object->GetMetatype());
}

bool GameObjectManager::isMoto(LevelObject* object)
{
    return object && isMoto(object->GetMetatype());
}

bool GameObjectManager::isBoat(LevelObject* object)
{
    return object && isBoat(object->GetMetatype());
}

bool GameObjectManager::isCar(LevelObject* object)
{
    if (!isVehicle(object))
        return false;
    return !isMoto(object) && !isBoat(object) && !isHelicopter(object);
}

bool GameObjectManager::isCritter(LevelObject* object)
{
    return object && isCritter(object->GetMetatype());
}

bool GameObjectManager::isCop(LevelObject* object)
{
    return object && isCop(object->GetMetatype());
}

bool GameObjectManager::isCop(const Character* character)
{
    return character && isCop(character->GetMetatype());
}

// Sets up the three object lists, loads metatypes and allocates the zeroed 30-entry
// type-count table.
GameObjectManager::GameObjectManager()
    : metatypeCount(0), metatypeData(0)
{
    LoadMetatypes();
    typeCounts = static_cast<int*>(CustomAlloc(30 * sizeof(int), GOM_FILE, 73, 2));
    for (int i = 0; i < 30; ++i)
        typeCounts[i] = 0;
}

void GameObjectManager::Setup()
{
    s_gom = new (GOM_FILE, 105, 1) GameObjectManager;
}

// Frees the metatype records and the two lookup buffers, then destroys the lists.
GameObjectManager::~GameObjectManager()
{
    for (int i = 0; i < metatypeCount; i++) {
        unsigned char*& data = metatypeData[i];
        delete[] data;
        data = 0;
    }
    delete[] metatypeData;
    metatypeData = 0;
    delete[] metatypeSizes;
    metatypeSizes = 0;
    delete[] typeCounts;
    typeCounts = 0;
}

// Reads one serialized object record and builds the matching game object. The tracked
// allocation line numbers are the retail ones (490 to 530).
LevelObject* GameObjectManager::LoadGameObject(DataStream& stream)
{
    LevelObject* object = 0;
    int type = stream.Peek4();
    if (type == 0) {
        Structs::GameObjectBasic data;
        data.Read(stream);
        object = new (GOM_FILE, 490, 1) LevelObject;
        object->Load(data, 0);
        object->WarmUp();
    } else if (type == 4) {
        Structs::Moto data;
        data.Read(stream);
        object = new (GOM_FILE, 491) Moto;
        static_cast<Moto*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 5) {
        Structs::Boat data;
        data.Read(stream);
        object = new (GOM_FILE, 492) Boat;
        static_cast<Boat*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 6) {
        Structs::Helicopter data;
        data.Read(stream);
        object = new (GOM_FILE, 493) Helicopter;
        static_cast<Helicopter*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 3) {
        Structs::Vehicle data;
        data.Read(stream);
        object = new (GOM_FILE, 494) Car;
        static_cast<Car*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 7) {
        Structs::Weapon data;
        data.Read(stream);
        object = new (GOM_FILE, 495) Weapon;
        static_cast<Weapon*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 8) {
        Structs::NPC data;
        data.Read(stream);
        object = new (GOM_FILE, 496) NPC;
        static_cast<NPC*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 9) {
        Structs::Checkpoint data;
        data.Read(stream);
        object = new (GOM_FILE, 497) Checkpoint;
        static_cast<Checkpoint*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 21) {
        Structs::CheckpointShop data;
        data.Read(stream);
        object = new (GOM_FILE, 498) Shop;
        static_cast<Shop*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 22) {
        Structs::CheckpointTeleport data;
        data.Read(stream);
        object = new (GOM_FILE, 499) Teleport;
        static_cast<Teleport*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 10) {
        Structs::SceneCamera data;
        data.Read(stream);
        object = new (GOM_FILE, 500) SceneCamera;
        static_cast<SceneCamera*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 14) {
        Structs::Marker data;
        data.Read(stream);
        object = new (GOM_FILE, 502) Transformation;
        static_cast<Transformation*>(object)->Load(data, CLightFactory::getInstance());
        object->WarmUp();
    } else if (type == 18) {
        Structs::Rocket data;
        data.Read(stream);
        object = new (GOM_FILE, 503) Rocket;
        static_cast<Rocket*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 19) {
        Structs::Grenade data;
        data.Read(stream);
        object = new (GOM_FILE, 504) Grenade;
        static_cast<Grenade*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 20) {
        Structs::Molotov data;
        data.Read(stream);
        object = new (GOM_FILE, 505) Molotov;
        static_cast<Molotov*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 23) {
        Structs::Path data;
        data.Read(stream);
        object = new (GOM_FILE, 506) Path;
        static_cast<Path*>(object)->Load(data, CLightFactory::getInstance());
        object->WarmUp();
    } else if (type == 24) {
        Structs::Item data;
        data.Read(stream);
        object = new (GOM_FILE, 507) Item;
        static_cast<Item*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 26) {
        Structs::CoverObject data;
        data.Read(stream);
        object = new (GOM_FILE, 508) CoverObject;
        static_cast<CoverObject*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 11) {
        Structs::Player data;
        data.Read(stream);
        object = new (GOM_FILE, 509) Player;
        static_cast<Player*>(object)->Load(data, 0);
        object->WarmUp();
    } else if (type == 28) {
        Structs::Metro data;
        data.Read(stream);
        object = new (GOM_FILE, 510) Metro;
        static_cast<Metro*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 29) {
        Structs::EnvZone data;
        data.Read(stream);
        object = new (GOM_FILE, 511) EnvZone;
        static_cast<EnvZone*>(object)->Load(data);
        object->WarmUp();
    } else if (type == 12) {
        Structs::SpawnPoint data;
        data.Read(stream);
        SpawnPoint* point = new (GOM_FILE, 518) SpawnPoint;
        point->Load(data);
    } else if (type == 13) {
        Structs::SpawnZone data;
        data.Read(stream);
        SpawnZone* zone = new (GOM_FILE, 526) SpawnZone;
        zone->Load(data);
    } else {
        Structs::GameObjectBasic data;
        data.Read(stream);
        object = new (GOM_FILE, 530) LevelObject;
        object->Load(data, 0);
        object->WarmUp();
    }
    return object;
}

LevelObject* GameObjectManager::CreateGameObjectFromMetatype(int metatype)
{
    BufferStream buffer(1, metatypeSizes[metatype], metatypeData[metatype]);
    DataStream stream(buffer, DataStream::LittleEndian);
    LevelObject* object = LoadGameObject(stream);
    object->objectType = static_cast<unsigned char>(metatype);
    return object;
}

LevelObject* GameObjectManager::SpawnGameObject(int metatype)
{
    LevelObject* object = CreateGameObjectFromMetatype(metatype);
    Add(object, object->getFrameActions());
    delete[] object->pendingData;
    object->pendingData = 0;
    return object;
}

// Algorithm lead: WCH GameObjectManager.cpp:41-75. Miami's metatype values and
// probability boundaries are independently observed.
NPC* GameObjectManager::spawnNPC(int metatype, int variant, int chance)
{
    if (metatype == -1) {
        if (variant == -1)
            variant = lrand48() % 2;
        if (chance == -1)
            chance = lrand48() % 100;
        const unsigned int roll = lrand48() % 100;

        if (variant == 0) {
            if (chance <= 70) {
                if (roll < 30) metatype = 165;
                else if (roll - 30 <= 9) metatype = 233;
                else if (roll - 40 <= 9) metatype = 234;
                else if (roll - 50 <= 9) metatype = 235;
                else if (roll - 60 <= 9) metatype = 236;
                else if (roll - 70 <= 29) metatype = 252;
            } else {
                if (roll < 15) metatype = 104;
                else if (roll - 15 <= 17) metatype = 105;
                else if (roll - 33 <= 10) metatype = 101;
                else if (roll - 44 <= 10) metatype = 102;
                else if (roll - 55 <= 10) metatype = 103;
                else if (roll - 66 <= 10) metatype = 109;
                else if (roll - 77 <= 10) metatype = 110;
                else if (roll - 88 <= 11) metatype = 111;
            }
        } else if (chance <= 70) {
            metatype = 166;
        } else {
            if (roll < 35) metatype = 107;
            else if (roll - 35 <= 34) metatype = 108;
            else if (roll - 70 <= 14) metatype = 152;
            else if (roll - 85 <= 14) metatype = 153;
        }
    }
    // The observed return is SpawnGameObject's unadjusted pointer.
    return reinterpret_cast<NPC*>(SpawnGameObject(metatype));
}

NPC* GameObjectManager::spawnNPC(int metatype, int variant, Vector3 position,
                                 unsigned short region, unsigned short surface)
{
    NPC* npc = spawnNPC(metatype, variant, -1);
    npc->OnSpawn();
    npc->SetPosition(position);
    npc->physicAttributes->Init(region, surface, npc->GetPosition());
    npc->SetPosition(position);
    AddGameObjectOfType(LevelObject::s_type[npc->objectType]);
    return npc;
}

namespace {
enum SpawnRecordType { SpawnPointRecord = 12, SpawnZoneRecord = 13 };
}

void GameObjectManager::LoadSpawnPoints(const char* filename)
{
    ResStream buffer(filename, 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    int count = stream.ReadInt();
    for (int i = 0; i < count; ++i) {
        int size = stream.ReadInt();
        int end = stream.Tell() + size;
        int type = stream.Peek4();
        if (type == SpawnPointRecord || type == SpawnZoneRecord)
            LoadGameObject(stream);
        if (stream.Tell() != end)
            stream.Seek(end, 0);
    }
}

extern int gNumGameObjects;

// Loads the level's objects; the spawn points are left to LoadSpawnPoints.
void GameObjectManager::Load(char* filename)
{
    ResStream buffer(filename, 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    int count = stream.ReadInt();
    gNumGameObjects += count;
    int size;
    LevelObject* object;
    for (int i = 0; i < count; ++i) {
        size = stream.ReadInt();
        int end = stream.Tell() + size;
        int type = stream.Peek4();
        if (type == SpawnPointRecord || type == SpawnZoneRecord) {
            if (stream.Tell() != end)
                stream.Seek(end, 0);
        } else {
            object = LoadGameObject(stream);
            if (stream.Tell() != end)
                stream.Seek(end, 0);
            if (object) {
                unsigned int mask = 1;
                if ((object->flags & mask) == mask || (object->flags & 2))
                    Add(object, object->getFrameActions());
                else
                    Add(object, 2);
            }
        }
    }
    ConnectTeleportNodes();
}

// Spawns an NPC (a random metatype from the vehicle's list when none is given), seats it
// as the driver, moves it to the vehicle and registers its object type.
Character* GameObjectManager::spawnNPCInVehicle(Vehicle* vehicle, int metatype)
{
    if (metatype == -1) {
        int random = rand();
        metatype = vehicle->metatypes[random % vehicle->metatypeCount()];
    }
    Character* character = static_cast<Character*>(SpawnGameObject(metatype));
    vehicle->setDriver(character);
    character->SetPosition(vehicle->GetPosition());
    character->OnSpawn();
    character->SetPosition(vehicle->GetPosition());
    AnimationManager::getInstance()->getDrivingAnimList(*character, *vehicle);
    character->initInVehicle(vehicle);
    AddGameObjectOfType(LevelObject::s_type[character->objectType]);
    return character;
}

GameObjectManager* GameObjectManager::s_gom;
int gNumGameObjects;
