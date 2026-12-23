// Reconstructed from Miami retail assembly.
//
// The destructor is header-inline: retail keeps D1 and D0 as weak COMDAT
// copies and has no D2. `used` makes this translation unit emit them; the D2
// body is discarded. createAndOpenFile() is declared without a body so the vtable stays
// external, as in retail.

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

void operator delete(void*) throw();

namespace glitch {
namespace memory { enum E_MEMORY_HINT { EMH_DEFAULT = 0 }; }
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {};
}
}

// STLport short-string layout: a 16-byte local buffer in a union with the heap pointer. The
// storage limit points at the end of the local buffer while that one is in use.
namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator>
class basic_string {
public:
    basic_string(const T* source, const Allocator& allocator = Allocator());
    ~basic_string();

    const T* c_str() const
    {
        return storageLimit == storage.local + 16 ? storage.local : storage.heap;
    }

private:
    union {
        T local[16];
        T* heap;
    } storage;
    T* finish;
    T* storageLimit;
};
}

typedef std::basic_string<char, std::char_traits<char>,
    glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > FilePath;

namespace glitch {
namespace io {
class CGlfFileSystem {
public:
    virtual ~CGlfFileSystem();
};
}
}

class CCustomFileSystem : public glitch::io::CGlfFileSystem {
public:
    virtual __attribute__((used)) ~CCustomFileSystem() {}
    virtual void* createAndOpenFile(const char* name);
    virtual FilePath getAbsolutePath(const FilePath& filename) const;
};

FilePath CCustomFileSystem::getAbsolutePath(const FilePath& filename) const
{
    return FilePath(filename.c_str());
}
