// Reconstructed from Miami retail assembly.

void CustomFree(void* pointer, int hint);

template <class T> struct GameBuffer {
    ~GameBuffer()
    {
        if (m_begin)
            CustomFree(m_begin, 0);
    }

    T* m_begin;
    T* m_end;
    T* m_capacity;
};

class CStreamTexture;

class CStreamTextureManager {
public:
    ~CStreamTextureManager();

private:
    GameBuffer<CStreamTexture*> m_textures;  // +0
    GameBuffer<void*> m_pool;                // +12
    GameBuffer<CStreamTexture*> m_toStream;  // +24
};

CStreamTextureManager::~CStreamTextureManager()
{
}
