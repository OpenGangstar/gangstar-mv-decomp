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
// (one section each). The Data behavior destructors are declared out of
// line here so their weak vtables stay outside this unit's output.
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

// readAs<int> and readAs<unsigned int> are retail-weak instantiations with no
// matched caller yet (Data::IBehavior::read and Data::Behavior::read are not
// reconstructed); kept_weak in config.
class StreamReader {
public:
    template <typename T>
    static void readAs(IStreamBase* stream, T* value)
    {
        stream->read(reinterpret_cast<unsigned char*>(value), sizeof(T));
    }
};

template void StreamReader::readAs<int>(IStreamBase*, int*);
template void StreamReader::readAs<unsigned int>(IStreamBase*, unsigned int*);

void* CustomAlloc(unsigned int size, const char* file, int line, int tag);
inline void* operator new(unsigned int, void* place) { return place; }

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
    virtual ~IBehavior();

    // Retail-weak, no matched caller yet (kept_weak); `used` keeps the
    // otherwise unreferenced inline body. Folded in from data-behavior-finalize.
    __attribute__((used)) void finalize()
    {
        if (name) {
            delete[] name;
            name = 0;
            unknown08 = 0;
        }
    }

    int unknown04;
    int unknown08;
    char* name;                 // +0x0c
};

class BehaviorChild {
public:
    // Retail-weak, no matched caller yet (kept_weak), as IBehavior::finalize.
    __attribute__((used)) void finalize()
    {
        if (items) {
            delete[] items;
            items = 0;
            count = 0;
        }
    }

private:
    unsigned char unknown00[0x08];
    int count;      // +0x08
    int* items;     // +0x0c
};

class Behavior : public IBehavior {
public:
    Behavior() : children(0), buffer20(0), buffer28(0) {}
    virtual ~Behavior();
    void read(IStreamBase* stream);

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
