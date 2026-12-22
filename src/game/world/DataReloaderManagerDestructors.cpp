// Reconstructed from Miami retail assembly.
// Deletes every monitored entry (two STLport strings each), then frees the
// vector storage. The destructor is the key function, so the two-slot vtable
// is emitted here.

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
    virtual ~DataReloaderManager();

private:
    ReloadVector<ReloadEntry*> entries; // +4
};

DataReloaderManager::~DataReloaderManager()
{
    for (ReloadEntry** it = entries.begin(); it != entries.end(); ++it)
        delete *it;
}
