// FactionsManager.cpp: one source for the retail translation unit FactionsManager.cpp
// (STT_FILE #12454), verified in miami_tu_v1. Functions appear in retail address order.
// Retail builds this file with -fstack-protector.
//
// Reconstructed from Miami retail assembly; adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984 (src/game/meta/FactionsManager.cpp and
// src/game/persistence). See src/game/world/WCH-LICENSE.txt.
//
// Reputation is kept per faction pair, scaled by 100. init() reads the 11x11 symmetric
// faction relation table (the diagonal is 100) and marks every faction active.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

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
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream& source, int size);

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
    int Peek4();

private:
    Stream* stream;
    bool swapBytes;
};

typedef char DataStreamStackSize[sizeof(DataStream) == 16 ? 1 : -1];
typedef char ResStreamStackSize[sizeof(ResStream) == 1056 ? 1 : -1];

class FactionsManager {
public:
    enum {
        FACTION_COUNT = 11
    };

    FactionsManager();
    ~FactionsManager();

    void raiseReputation(int faction, int other);
    void lowerReputation(int faction, int other);
    bool isFriendly(int faction, int other);
    bool isNeutral(int faction, int other);
    bool isHostile(int faction, int other);
    int getReputationLevel(int faction, int other);
    void setReputationLevel(int faction, int other, int level);
    void debug();
    static void init();

    static FactionsManager* s_factionsManager;
    static int s_factions[FACTION_COUNT][FACTION_COUNT];
    static bool s_factionStatus[FACTION_COUNT];
};

FactionsManager::FactionsManager() {}

FactionsManager::~FactionsManager() {}

void FactionsManager::raiseReputation(int faction, int other)
{
    if (faction == other)
        return;
    int reputation = s_factions[faction][other] + 100;
    s_factions[faction][other] = reputation;
    if (reputation > 100) {
        reputation = 100;
        s_factions[faction][other] = reputation;
    }
    s_factions[other][faction] = reputation;
}

void FactionsManager::lowerReputation(int faction, int other)
{
    if (faction == other)
        return;
    int reputation = s_factions[faction][other] - 100;
    s_factions[faction][other] = reputation;
    if (reputation < -100) {
        reputation = -100;
        s_factions[faction][other] = reputation;
    }
    s_factions[other][faction] = reputation;
}

bool FactionsManager::isFriendly(int faction, int other)
{
    return s_factions[faction][other] > 0;
}

bool FactionsManager::isNeutral(int faction, int other)
{
    return s_factions[faction][other] == 0;
}

bool FactionsManager::isHostile(int faction, int other)
{
    return s_factions[faction][other] < 0;
}

int FactionsManager::getReputationLevel(int faction, int other)
{
    return s_factions[faction][other] / 100;
}

void FactionsManager::setReputationLevel(int faction, int other, int level)
{
    s_factions[faction][other] = level * 100;
}

void FactionsManager::debug() {}

void FactionsManager::init()
{
    ResStream resource("./Factions.array", 1);
    DataStream data(resource, DataStream::LittleEndian);
    data.ReadInt();
    for (int i = 0; i < 11; ++i) {
        for (int j = 0; j < 11; ++j) {
            int value = data.ReadInt();
            if (i == j) {
                s_factions[i][i] = 100;
            } else {
                s_factions[i][j] = value * 100;
                s_factions[j][i] = value * 100;
            }
        }
    }
    data.Close();
    resource.Close();
    for (int i = 0; i < 11; ++i)
        s_factionStatus[i] = true;
}

FactionsManager* FactionsManager::s_factionsManager;
int FactionsManager::s_factions[FACTION_COUNT][FACTION_COUNT];
bool FactionsManager::s_factionStatus[FACTION_COUNT];
