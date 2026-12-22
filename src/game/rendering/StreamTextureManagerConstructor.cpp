// Reconstructed from Miami retail assembly.
// The reserve calls go to GCC IPA clones, reached through asm-label externs.

class CStreamTexture;
class PoolTexture;

struct TextureList {
    CStreamTexture** _M_start;
    CStreamTexture** _M_finish;
    CStreamTexture** _M_end_of_storage;
};

struct PoolTextureList {
    PoolTexture** _M_start;
    PoolTexture** _M_finish;
    PoolTexture** _M_end_of_storage;
};

void reserveStreamTextures(TextureList* list)
    __asm__("_ZNSt6vectorIP14CStreamTexture13GameAllocatorIS1_EE7reserveEj.clone.1");
void reservePoolTextures(PoolTextureList* list)
    __asm__("_ZNSt6vectorIP11PoolTexture13GameAllocatorIS1_EE7reserveEj.clone.2");

class CStreamTextureManager {
public:
    CStreamTextureManager();

private:
    TextureList m_textures;         // +0
    PoolTextureList m_pool;         // +12
    TextureList m_free;             // +24
    int m_count;                    // +36
};

CStreamTextureManager::CStreamTextureManager()
{
    m_textures._M_start = 0;
    m_textures._M_finish = 0;
    m_textures._M_end_of_storage = 0;
    m_pool._M_start = 0;
    m_pool._M_finish = 0;
    m_pool._M_end_of_storage = 0;
    m_free._M_start = 0;
    m_free._M_finish = 0;
    m_free._M_end_of_storage = 0;
    m_count = 0;
    reserveStreamTextures(&m_textures);
    reserveStreamTextures(&m_free);
    reservePoolTextures(&m_pool);
}
