// Reconstructed from Miami retail assembly.

// The CStreamTexture accessors are in CStreamTexture.cpp.

struct SPoolSlot {
    char pad0[8];
    bool m_free;
};

struct STextureList {
    void* m_begin;
    void* m_end;
    void* m_capacity;
};

class CStreamTextureManager {
public:
    void Init();
    void SetFreeTexture(int index);
    void getPoolableTextures();
    STextureList* getTexturesToStream();

    char pad0[12];
    SPoolSlot** m_pool;                 // +12
    char pad16[8];
    STextureList m_toStream;            // +24
};

void CStreamTextureManager::Init() {}

void CStreamTextureManager::SetFreeTexture(int index)
{
    m_pool[index]->m_free = true;
}

void CStreamTextureManager::getPoolableTextures() {}

STextureList* CStreamTextureManager::getTexturesToStream()
{
    return &m_toStream;
}
