// DataReloaderManager.cpp: one source for the retail translation unit
// DataReloaderManager.cpp (STT_FILE #16033, DataReloader), verified in per-TU mode
// (miami_tu_v1). It merges the DataReloaderManager bodies of the former units
// DataReloaderManagerDestructors.cpp and WorldMiscAccessors.cpp, and misc-2's unintegrated
// DataReloaderManagerConstructor.cpp, on one class view. Functions appear in retail
// address order. Not reconstructed here yet: checkFiles.
//
// Reconstructed from Miami retail assembly. The release build compiles _trace and
// monitorFiles to empty bodies. The destructor deletes every monitored entry (two STLport
// strings each), then frees the vector storage. It is the key function, so the two-slot
// vtable is emitted here (an uncredited extra).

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

class IDataReloader;

void CustomFree(void* pointer, int flags);

namespace std {
template <class T> class allocator {};
} // namespace std

namespace stlp_priv {
template <class C, class A> class _String_base {
public:
    ~_String_base() { _M_deallocate_block(); }
    void _M_deallocate_block();

private:
    C* start;
    C* finish;
    C* endOfStorage;
    C buffer[12];
};
} // namespace stlp_priv

typedef stlp_priv::_String_base<char, std::allocator<char> > ReloadString;

struct ReloadEntry {
    void* reloader;
    ReloadString path;    // +4
    ReloadString pattern; // +28
};

template <class T> class ReloadVector {
public:
    ReloadVector() : start(0), finish(0), endOfStorage(0) {}
    ~ReloadVector()
    {
        if (start)
            CustomFree(start, 0);
    }

    T* begin() { return start; }
    T* end() { return finish; }

    T* start;
    T* finish;
    T* endOfStorage;
};

class DataReloaderManager {
public:
    DataReloaderManager();
    virtual ~DataReloaderManager();
    void _trace(const char* text) const;
    void monitorFiles(const char* path, const char* pattern, IDataReloader* reloader);

private:
    ReloadVector<ReloadEntry*> entries; // +4
};

// ---------------------------------------------------------------------------
// Bodies, retail address order.

DataReloaderManager::DataReloaderManager()
{
}

void DataReloaderManager::_trace(const char*) const {}

void DataReloaderManager::monitorFiles(const char*, const char*, IDataReloader*) {}

DataReloaderManager::~DataReloaderManager()
{
    for (ReloadEntry** it = entries.begin(); it != entries.end(); ++it)
        delete *it;
}
