// Reconstructed from Miami retail assembly.
// CStreamTextureManager::GetFreeTexture hands out a pooled 1024x1024
// streaming texture. It returns the first pool entry marked free, after
// clearing the mark. When none is free it creates a new entry. The entry
// gets a "PoolTex" texture: PVRTC (format 25) when gUsePvrtc is set,
// otherwise format 13. The entry is appended to the pool, which is an
// STLport vector of pointers whose allocator calls CustomAlloc and
// CustomFree. Its push_back and overflow path are inlined. The
// texture manager returns an intrusive_ptr temporary; the entry keeps the
// raw pointer and the temporary drops its reference. STextureDesc and
// entry field names are inferred from use.

void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
void CustomFree(void* pointer, int hint);
extern "C" void* memmove(void* destination, const void* source, unsigned int size);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

// The retail allocation records the original source path.
#define STREAM_TEXTURE_MANAGER_SOURCE \
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CStreamTextureManager.cpp"

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};
}

namespace boost {
inline void intrusive_ptr_release(const glitch::IReferenceCounted* object) { object->drop(); }

template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T* get() const { return px; }
private:
    T* px;
};
}

template <class T>
struct GameAllocator {
    static T* allocate(unsigned int count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
    static void deallocate(T* pointer) { CustomFree(pointer, 0); }
};

template <class T>
class PoolVector {
public:
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }

    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            insertOverflow(finish, value);
        }
    }

private:
    static T* copyTrivial(const T* first, const T* last, T* result)
    {
        const unsigned int bytes = (const char*)last - (const char*)first;
        return __builtin_expect(bytes != 0, 1) ? (T*)((char*)memmove(result, first, bytes) + bytes) : result;
    }

    void insertOverflow(T* position, const T& value)
    {
        const unsigned int oldSize = size();
        const unsigned int length = oldSize + (__builtin_expect(oldSize < 1u, 0) ? 1u : oldSize);
        T* newStart = GameAllocator<T>::allocate(length);
        T* newFinish = copyTrivial(start, position, newStart);
        *newFinish++ = value;
        GameAllocator<T>::deallocate(start);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }

    T* start;
    T* finish;
    T* endOfStorage;
};

extern bool gUsePvrtc;

namespace glitch {
namespace video {
class ITexture : public IReferenceCounted {
};

struct STextureDesc {
    int type;          // +0
    int format;        // +4
    int unknown8;      // +8
    int depth;         // +12
    int width;         // +16
    int height;        // +20
    int arraySize;     // +24
    bool compressed;   // +28
    bool flag29;       // +29
    bool flag30;       // +30
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> addTexture(const char* name, const STextureDesc& desc, bool keep);
};

struct SDriverView {
    unsigned char unknown0[0xe0];
    CTextureManager* textureManager;   // +0xe0
};
}
}

struct SDeviceView {
    unsigned char unknown0[0x10];
    glitch::video::SDriverView* driver;   // +0x10
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    SDeviceView* device;   // +0x179bc
};

struct SPoolTexture {
    SPoolTexture() : texture(0), index(0), free(false) {}
    glitch::video::ITexture* texture;   // +0
    unsigned int index;                 // +4
    bool free;                          // +8
};

class CStreamTextureManager {
public:
    SPoolTexture* GetFreeTexture();

    unsigned char unknown0[12];
    PoolVector<SPoolTexture*> pool;   // +12
};

SPoolTexture* CStreamTextureManager::GetFreeTexture()
{
    for (unsigned int i = 0; i < pool.size(); ++i) {
        if (pool[i]->free) {
            pool[i]->free = false;
            return pool[i];
        }
    }

    SPoolTexture* entry = new (STREAM_TEXTURE_MANAGER_SOURCE, 191, 1) SPoolTexture;
    glitch::video::CTextureManager* manager =
        Application::GetInstance()->device->driver->textureManager;
    glitch::video::STextureDesc desc;
    desc.type = 0;
    desc.format = gUsePvrtc ? 25 : 13;
    desc.unknown8 = 0;
    desc.depth = 1;
    desc.width = 1024;
    desc.height = 1024;
    desc.arraySize = 1;
    desc.compressed = gUsePvrtc;
    desc.flag29 = false;
    desc.flag30 = false;
    entry->texture = manager->addTexture("PoolTex", desc, false).get();
    entry->free = false;
    entry->index = pool.size();
    pool.push_back(entry);
    return pool[entry->index];
}
