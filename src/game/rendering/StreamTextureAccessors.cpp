// Reconstructed from Miami retail assembly.

namespace glitch { namespace video { class ITexture; } }

class CStreamTexture {
public:
    bool isStreaming();
    bool isStreamed();
    bool isFree();
    glitch::video::ITexture* getPoolTexture();
    int getPoolMaterialID();
    void setPoolTexture(glitch::video::ITexture* texture);
    void setPoolMaterialID(int id);
    bool isNightActive();

    char pad0[60];
    int m_state;                        // +60
    bool m_free;                        // +64
    char pad65[3];
    glitch::video::ITexture* m_poolTexture; // +68
    char pad72[16];
    int m_poolMaterialID;               // +88
    char pad92[4];
    bool m_nightActive;                 // +96
};

bool CStreamTexture::isStreaming()
{
    return m_state == 0;
}

bool CStreamTexture::isStreamed()
{
    return m_state == 1;
}

bool CStreamTexture::isFree()
{
    return m_free;
}

glitch::video::ITexture* CStreamTexture::getPoolTexture()
{
    return m_poolTexture;
}

int CStreamTexture::getPoolMaterialID()
{
    return m_poolMaterialID;
}

void CStreamTexture::setPoolTexture(glitch::video::ITexture* texture)
{
    m_poolTexture = texture;
}

void CStreamTexture::setPoolMaterialID(int id)
{
    m_poolMaterialID = id;
}

bool CStreamTexture::isNightActive()
{
    return m_nightActive;
}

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
