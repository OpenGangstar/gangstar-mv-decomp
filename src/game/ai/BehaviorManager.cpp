// Reconstructed from Miami retail assembly.
// BehaviorManager.cpp translation unit (retail file symbol index 4575).
// getInstance and tearDown are adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ai/BehaviorManager.cpp
// (legacy-a's unit); setup and loadBehavior are from misc-2's unit.
// setup() creates the manager once and loads ./Behaviors_pyarray.bin.
// loadBehavior() reads one 56-byte Data::Behavior record from the stream
// into a stack copy and builds the runtime Behavior from it. Behaviors are
// deleted through their virtual deleting destructor (slot 6).
// load() reads the behaviour table and remembers the five named behaviours.
// The Data records are header-inline (WEAK in retail).
// Their destructors must test every buffer before delete[]: the number of
// freed SSA names decides whether GCC keeps the array loop's own variable.
// The unit also carries glitch::ps::vHalf from the particle headers.
// Partial Miami ABI views; field names are placeholders.

class IStreamBase {
public:
    virtual ~IStreamBase();
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(unsigned char* destination, unsigned long long size) = 0; // +20
    virtual unsigned long long write(const unsigned char* source, unsigned long long size) = 0;
};

class IFileStream : public IStreamBase {
};

class StreamReader {
public:
    static void readStringEx(IStreamBase* stream, char* buffer, unsigned long long length);

    template <typename T>
    __attribute__((noinline)) static void readAs(IStreamBase* stream, T* value)
    {
        stream->read(reinterpret_cast<unsigned char*>(value), sizeof(T));
    }
};

void* CustomAlloc(unsigned int size, const char* file, int line, int tag);
inline void* operator new(unsigned int, void* place) { return place; }
inline void* operator new[](unsigned int size, const char* file, int line, int tag)
{
    return CustomAlloc(size, file, line, tag);
}

template <class T> inline void FromLittleEndian(T& value)
{
    int probe = 1;
    if (*reinterpret_cast<unsigned char*>(&probe) == 0) {
        unsigned char* first = reinterpret_cast<unsigned char*>(&value);
        unsigned char* last = first + sizeof(T) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

// Integers and lengths are converted from little-endian in place.
template <class T> inline void ReadField(IStreamBase* stream, T& value)
{
    StreamReader::readAs(stream, &value);
    FromLittleEndian(value);
}

#define BEHAVIOR_READ_FILE "..\\..\\..\\project_vs2008/..\\data\\build_data\\pydata/strct/Behavior_pystruct_read.h"

#define BEHAVIOR_MANAGER_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\AI\\BehaviorManager.cpp"

// The retail linker merged this string into another file's literals.
static const char kPlayerName[] = "Player";

extern "C" int strcmp(const char* first, const char* second);

class FileSystemBase {
public:
    static FileSystemBase* s_fileSystemBase;

    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void close(IFileStream*& stream);           // +20
    virtual void unknownSlot6();
    virtual IFileStream* open(const char* filename);    // +28
};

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

namespace Data {

class IBehavior {
public:
    IBehavior() : name(0) {}
    virtual ~IBehavior()
    {
        if (name)
            delete[] name;
    }

    virtual void finalize()
    {
        if (name) {
            delete[] name;
            name = 0;
            length = 0;
        }
    }

    virtual void read(IStreamBase* stream)
    {
        ReadField(stream, unknown04);
        ReadField(stream, length);
        if (name)
            delete[] name;
        name = (char*)CustomAlloc(length + 1, BEHAVIOR_READ_FILE, 56, 2);
        StreamReader::readStringEx(stream, name, length);
        name[length] = 0;
    }

    int unknown04;
    unsigned int length;        // +0x08
    char* name;                 // +0x0c
};

// One little-endian field of a generated record.
#define READ_FIELD(stream, field)             \
    StreamReader::readAs(stream, &field);     \
    FromLittleEndian(field)

// Reads a counted int array: the count, then the values.
#define READ_INT_ARRAY(stream, count, items, line)                            \
    READ_FIELD(stream, count);                                                \
    if (items)                                                                \
        delete[] items;                                                       \
    if (count > 0 && count < 0xffffffff) {                                    \
        items = new (BEHAVIOR_READ_FILE, line, 2) int[count];                 \
        for (unsigned int i = 0; i < count; ++i) {                            \
            StreamReader::readAs(stream, &items[i]);                          \
            FromLittleEndian(items[i]);                                       \
        }                                                                     \
    }

class BehaviorChild {
public:
    BehaviorChild() : items(0) {}
    virtual ~BehaviorChild()
    {
        if (items)
            delete[] items;
    }

    virtual void finalize()
    {
        if (items) {
            delete[] items;
            items = 0;
            count = 0;
        }
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, unknown04);
        READ_INT_ARRAY(stream, count, items, 23)
        READ_FIELD(stream, unknown10);
        READ_FIELD(stream, unknown14);
    }

private:
    int unknown04;
    unsigned int count; // +0x08
    int* items;         // +0x0c
    int unknown10;
    int unknown14;
};

typedef char BehaviorChildExtent[sizeof(BehaviorChild) == 24 ? 1 : -1];

class Behavior : public IBehavior {
public:
    Behavior() : children(0), buffer20(0), buffer28(0) {}
    virtual ~Behavior()
    {
        if (children)
            delete[] children;
        if (buffer20)
            delete[] buffer20;
        if (buffer28)
            delete[] buffer28;
    }
    virtual void finalize()
    {
        if (children) {
            delete[] children;
            children = 0;
            childCount = 0;
        }
        if (buffer20) {
            delete[] buffer20;
            buffer20 = 0;
            count1c = 0;
        }
        if (buffer28) {
            delete[] buffer28;
            buffer28 = 0;
            count24 = 0;
        }
        IBehavior::finalize();
    }
    virtual void read(IStreamBase* stream)
    {
        IBehavior::read(stream);
        READ_FIELD(stream, childCount);
        if (children)
            delete[] children;
        if (childCount > 0 && childCount < 0xffffffff) {
            children = new (BEHAVIOR_READ_FILE, 75, 2) BehaviorChild[childCount];
            for (unsigned int i = 0; i < childCount; ++i)
                children[i].read(stream);
        }
        READ_FIELD(stream, unknown18);
        READ_INT_ARRAY(stream, count1c, buffer20, 95)
        READ_INT_ARRAY(stream, count24, buffer28, 112)
        READ_FIELD(stream, unknown2c);
        READ_FIELD(stream, unknown30);
        READ_FIELD(stream, unknown34);
    }

    unsigned int childCount;    // +0x10
    BehaviorChild* children;    // +0x14
    int unknown18;
    unsigned int count1c;
    int* buffer20;              // +0x20
    unsigned int count24;
    int* buffer28;              // +0x28
    int unknown2c;
    int unknown30;
    int unknown34;
};

typedef char BehaviorExtent[sizeof(Behavior) == 56 ? 1 : -1];

}

class Behavior {
public:
    Behavior(const Data::Behavior& data);
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual ~Behavior();    // +20 complete, +24 deleting
    void resolveScripts();
    void resolveChildren();

    unsigned char unobserved4[56];
    const char* name;           // +0x3c
};

class BehaviorManager {
public:
    BehaviorManager();
    ~BehaviorManager();

    static BehaviorManager* getInstance();
    static void setup();
    static void tearDown();
    Behavior* getBehavior(int index) const;
    void unload();
    bool load(const char* file);
    Behavior* loadBehavior(IFileStream* stream);
    void resolveScripts();

    static BehaviorManager* s_instance;
    static Behavior* PLAYER;
    static Behavior* CIVILIAN;
    static Behavior* NOPATH;
    static Behavior* DIE;
    static Behavior* SHUTDOWN;

private:
    int count;              // +0x00
    Behavior** behaviors;   // +0x04
};

BehaviorManager* BehaviorManager::s_instance;
Behavior* BehaviorManager::PLAYER;
Behavior* BehaviorManager::CIVILIAN;
Behavior* BehaviorManager::NOPATH;
Behavior* BehaviorManager::DIE;
Behavior* BehaviorManager::SHUTDOWN;

BehaviorManager::BehaviorManager()
{
    count = 0;
    behaviors = 0;
}

BehaviorManager* BehaviorManager::getInstance()
{
    return s_instance;
}

Behavior* BehaviorManager::getBehavior(int index) const
{
    Behavior** list = behaviors;
    Behavior* result = 0;
    if (index >= 0 && list && index < count)
        result = list[index];
    return result;
}

void BehaviorManager::unload()
{
    for (int i = 0; i < count; ++i) {
        if (behaviors[i])
            delete behaviors[i];
    }
    if (behaviors)
        delete[] behaviors;
    behaviors = 0;
}

BehaviorManager::~BehaviorManager()
{
    unload();
}

void BehaviorManager::tearDown()
{
    delete s_instance;
    s_instance = 0;
}

Behavior* BehaviorManager::loadBehavior(IFileStream* stream)
{
    Data::Behavior data;
    data.read(stream);
    return new (CustomAlloc(sizeof(Behavior), BEHAVIOR_MANAGER_FILE, 121, 1)) Behavior(data);
}

// The loops stand outside the test of count. GCC sends the empty case past both, but keeps the weight that it
// estimated for the loops, and that weight decides the register of the GOT base.
bool BehaviorManager::load(const char* file)
{
    FileSystemBase* fileSystem = FileSystemBase::s_fileSystemBase;
    IFileStream* stream = fileSystem->open(file);
    ReadField(stream, count);
    if (count)
        behaviors = static_cast<Behavior**>(CustomAlloc(count * sizeof(Behavior*), BEHAVIOR_MANAGER_FILE, 70, 2));
    for (int i = 0; i < count; ++i) {
        behaviors[i] = loadBehavior(stream);
        if (strcmp(behaviors[i]->name, kPlayerName) == 0)
            PLAYER = behaviors[i];
        else if (strcmp(behaviors[i]->name, "Civilian") == 0)
            CIVILIAN = behaviors[i];
        else if (strcmp(behaviors[i]->name, "Agressive_noPath") == 0)
            NOPATH = behaviors[i];
        else if (strcmp(behaviors[i]->name, "Die") == 0)
            DIE = behaviors[i];
        else if (strcmp(behaviors[i]->name, "Shutdown") == 0)
            SHUTDOWN = behaviors[i];
    }
    for (int i = 0; i < count; ++i)
        behaviors[i]->resolveChildren();
    fileSystem->close(stream);
    return true;
}

void BehaviorManager::setup()
{
    if (s_instance)
        return;
    s_instance = new (CustomAlloc(sizeof(BehaviorManager), BEHAVIOR_MANAGER_FILE, 43, 1)) BehaviorManager();
    s_instance->load("./Behaviors_pyarray.bin");
}

void BehaviorManager::resolveScripts()
{
    for (int i = 0; i < count; ++i)
        behaviors[i]->resolveScripts();
}
