// DataReloaderManager.cpp: one source for the retail translation unit
// DataReloaderManager.cpp (STT_FILE #16033, DataReloader), verified in per-TU mode
// (miami_tu_v1). It merges the DataReloaderManager bodies of the former units
// DataReloaderManagerDestructors.cpp and WorldMiscAccessors.cpp, and misc-2's unintegrated
// DataReloaderManagerConstructor.cpp, on one class view.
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

class IStreamBase;

void ExecCommand(const char* command);

class Logs {
public:
    static void error(const char* text);
};

class FileSystemBase {
public:
    virtual ~FileSystemBase();
    virtual const char* getRootPath() const = 0;
    virtual const char* getResourcesPath() const = 0;
    virtual const char* getSaveFilesPath() const = 0;
    virtual void closeFile(IStreamBase*& stream) = 0;
    virtual IStreamBase* openFile(const char* name) = 0;
    virtual IStreamBase* openResource(const char* name) = 0;
    virtual IStreamBase* openSavefile(const char* name) = 0;
    virtual bool isFileNewerThan(const char* file, const char* reference) const = 0;

    static FileSystemBase* s_fileSystemBase;
};

class IDataReloader {
public:
    virtual ~IDataReloader();
    virtual void reload(IStreamBase* stream, const char* path) = 0; // +8
};

void CustomFree(void* pointer, int flags);

namespace std {
template <class T> class allocator {};
} // namespace std

namespace stlp_priv {
template <class C, class A> class _String_base {
public:
    ~_String_base() { _M_deallocate_block(); }
    void _M_deallocate_block();

    bool _M_using_static_buf() const
    {
        return _M_end_of_storage == _M_buffers._M_static_buf + _DEFAULT_SIZE;
    }
    const C* _M_Start() const
    {
        return _M_using_static_buf() ? _M_buffers._M_static_buf : _M_buffers._M_dynamic_buf;
    }
    const C* c_str() const { return _M_Start(); }

private:
    enum { _DEFAULT_SIZE = 16 };
    union {
        C* _M_dynamic_buf;
        C _M_static_buf[_DEFAULT_SIZE];
    } _M_buffers;
    C* _M_finish;
    C* _M_end_of_storage;
};
} // namespace stlp_priv

typedef stlp_priv::_String_base<char, std::allocator<char> > ReloadString;

struct ReloadEntry {
    IDataReloader* reloader;
    ReloadString path;    // +4
    ReloadString pattern; // +28
    bool changed;         // +52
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
    const T* begin() const { return start; }
    const T* end() const { return finish; }

    T* start;
    T* finish;
    T* endOfStorage;
};

class DataReloaderManager {
public:
    DataReloaderManager();
    virtual ~DataReloaderManager();
    void _trace(const char* text) const;
    void checkFiles() const;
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

// The destructor stands before checkFiles, as in West Coast Hustle's source. GCC compiles
// checkFiles first in this order, as retail does, and its register numbers depend on that.
DataReloaderManager::~DataReloaderManager()
{
    for (ReloadEntry** it = entries.begin(); it != entries.end(); ++it)
        delete *it;
}

// Marks every entry whose file changed. If any did, rebuilds the data and hands each
// changed file to its reloader.
void DataReloaderManager::checkFiles() const
{
    bool anyChanged = false;
    for (ReloadEntry* const* it = entries.begin(); it != entries.end(); ++it) {
        ReloadEntry* entry = *it;
        if (FileSystemBase::s_fileSystemBase->isFileNewerThan(entry->path.c_str(), entry->pattern.c_str())) {
            entry->changed = true;
            anyChanged = true;
        }
    }
    if (!anyChanged)
        return;
    ExecCommand("cmd.exe /C \"%CD%/../../../make/sconsmakedata\" platform=PC pvrtc=False lite=False");
    for (ReloadEntry* const* it = entries.begin(); it != entries.end(); ++it) {
        ReloadEntry* entry = *it;
        if (!entry->changed)
            continue;
        IStreamBase* stream = FileSystemBase::s_fileSystemBase->openResource(entry->pattern.c_str());
        if (stream) {
            entry->reloader->reload(stream, entry->pattern.c_str());
            FileSystemBase::s_fileSystemBase->closeFile(stream);
            entry->changed = false;
            _trace("File reloaded:");
            _trace(entry->pattern.c_str());
        } else {
            Logs::error("Can't open file for reloading the data:");
            Logs::error(entry->pattern.c_str());
        }
    }
}
