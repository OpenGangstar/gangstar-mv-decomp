// Reconstructed from Miami retail assembly.
// BehaviorManager.cpp translation unit (retail file symbol index 4575).
// getInstance and tearDown are adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ai/BehaviorManager.cpp
// (legacy-a's unit); setup and loadBehavior are from misc-2's unit.
// setup() creates the manager once and loads ./Behaviors_pyarray.bin.
// loadBehavior() reads one 56-byte Data::Behavior record from the stream
// into a stack copy and builds the runtime Behavior from it. Behaviors are
// deleted through their virtual deleting destructor (slot 6).
// The two strings are not adjacent in retail, so each is a named array
// (one section each). The Data records are header-inline (WEAK in retail).
// Data::BehaviorChild::read, Data::Behavior::finalize and Data::Behavior::read
// are not matched yet: declared out of line, they are key functions that keep
// those two vtables out of this unit, so their other inline members are kept
// with `used` (kept_weak). Data::IBehavior is complete.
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

static const char kSourceFile[] = "..\\..\\..\\project_vs2008/..\\sources\\Game\\AI\\BehaviorManager.cpp";
static const char kBehaviorsFile[] = "./Behaviors_pyarray.bin";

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
    virtual ~IBehavior() { delete[] name; }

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

class BehaviorChild {
public:
    __attribute__((used)) virtual ~BehaviorChild() { delete[] items; }

    __attribute__((used)) virtual void finalize()
    {
        if (items) {
            delete[] items;
            items = 0;
            count = 0;
        }
    }

    virtual void read(IStreamBase* stream);

private:
    int unknown04;
    int count;      // +0x08
    int* items;     // +0x0c
    int unknown10[2];
};

typedef char BehaviorChildExtent[sizeof(BehaviorChild) == 24 ? 1 : -1];

class Behavior : public IBehavior {
public:
    Behavior() : children(0), buffer20(0), buffer28(0) {}
    __attribute__((used)) virtual ~Behavior()
    {
        delete[] children;
        delete[] buffer20;
        delete[] buffer28;
    }
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown10;
    BehaviorChild* children;    // +0x14
    int unknown18[2];
    int* buffer20;              // +0x20
    int unknown24;
    int* buffer28;              // +0x28
    int unknown2c[3];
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

    unsigned char unobserved4[60];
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
    void load(const char* file);
    Behavior* loadBehavior(IFileStream* stream);
    void resolveScripts();

    static BehaviorManager* s_instance;

private:
    int count;              // +0x00
    Behavior** behaviors;   // +0x04
};

BehaviorManager* BehaviorManager::s_instance;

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
    return new (CustomAlloc(sizeof(Behavior), kSourceFile, 121, 1)) Behavior(data);
}

void BehaviorManager::setup()
{
    if (s_instance)
        return;
    s_instance = new (CustomAlloc(sizeof(BehaviorManager), kSourceFile, 43, 1)) BehaviorManager();
    s_instance->load(kBehaviorsFile);
}

void BehaviorManager::resolveScripts()
{
    for (int i = 0; i < count; ++i)
        behaviors[i]->resolveScripts();
}
