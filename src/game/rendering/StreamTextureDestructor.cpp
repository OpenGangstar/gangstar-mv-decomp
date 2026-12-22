// Reconstructed from Miami retail assembly.
// CStreamTexture destructor (D1 and D2 share one body; no vtable). It frees
// the shared load buffers g_buffer and s_fileBuffer (delete[] and clear).
// Then the members are destroyed: the two material pointers (+0x50, +0x54)
// and the two STLport short strings at +4 (texture names). Member names are
// placeholders.

namespace std { class __node_alloc { public: static void _M_deallocate(void* p, unsigned int n); }; }
void operator delete(void* pointer);

template <typename T>
struct StlAllocator {
    static void deallocate(T* pointer, unsigned int count)
    {
        const unsigned int bytes = count * sizeof(T);
        if (bytes > 128)
            ::operator delete(pointer);
        else
            std::__node_alloc::_M_deallocate(pointer, bytes);
    }
};

struct ShortString {
    ~ShortString()
    {
        if (endOfStorage != staticBuffer + 16 && start)
            StlAllocator<char>::deallocate(start, endOfStorage - start);
    }
    union {
        char* start;
        char staticBuffer[16];
    };
    char* finish;
    char* endOfStorage;
};

namespace glitch { namespace video { class CMaterial; } }

namespace boost {
template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr();
private:
    T* px;
};
}

extern unsigned char* g_buffer;
extern unsigned char* s_fileBuffer;

class CStreamTexture {
public:
    ~CStreamTexture();

    int state0;                                                  // +0
    ShortString names[2];                                        // +4
    unsigned char unknown34[0x50 - 0x34];
    boost::intrusive_ptr<glitch::video::CMaterial> material;     // +0x50
    boost::intrusive_ptr<glitch::video::CMaterial> nightMaterial; // +0x54
};

CStreamTexture::~CStreamTexture()
{
    delete[] g_buffer;
    g_buffer = 0;
    delete[] s_fileBuffer;
    s_fileBuffer = 0;
}
