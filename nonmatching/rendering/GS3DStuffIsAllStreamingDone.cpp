// Reconstructed from Miami retail assembly.
// GS3DStuff::IsAllStreamingDone: true only when every queued stream texture
// has reached state 1 and, under gMutexCreateCollision, the pending
// collision segment queue (an STLport deque of 4-byte handles, 32 per node)
// is empty.

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};
}

template <typename T>
struct DequeIterator {
    enum { BufferSize = 128 / sizeof(T) };
    int operator-(const DequeIterator& other) const
    {
        return int(BufferSize) * (node - other.node - 1) + (current - first) + (other.last - other.current);
    }
    T* current;
    T* first;
    T* last;
    T** node;
};

template <typename T>
struct Deque {
    unsigned int size() const { return finish - start; }
    DequeIterator<T> start;
    DequeIterator<T> finish;
};

template <typename T>
struct PointerVector {
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) const { return start[index]; }
    T* start;
    T* finish;
    T* endOfStorage;
};

class CStreamTexture {
public:
    unsigned char unknown0[0x3c];
    int state;   // +0x3c
};

class CStreamTextureManager {
public:
    static CStreamTextureManager* Get();
    PointerVector<CStreamTexture*>& getTexturesToStream();
};

extern glf::Mutex gMutexCreateCollision;
extern Deque<int> gCollisionSegmentHandles;

class GS3DStuff {
public:
    static bool IsAllStreamingDone();
};

bool GS3DStuff::IsAllStreamingDone()
{
    PointerVector<CStreamTexture*>& textures = CStreamTextureManager::Get()->getTexturesToStream();
    for (unsigned int i = 0; i < textures.size(); ++i) {
        if (textures[i]->state != 1)
            return false;
    }
    gMutexCreateCollision.Lock();
    if (__builtin_expect(gCollisionSegmentHandles.size() != 0, 1)) {
        gMutexCreateCollision.Unlock();
        return false;
    }
    gMutexCreateCollision.Unlock();
    return true;
}
