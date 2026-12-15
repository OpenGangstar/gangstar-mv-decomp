// Reconstructed from Miami retail assembly.
// CStreamTextureManager::isMatInTextureArray: return the first stream
// texture whose pool material is the given material, else null.

namespace glitch { namespace video { class CMaterial; } }

namespace boost {
template <typename T>
class intrusive_ptr {
public:
    ~intrusive_ptr();
    T* get() const { return px; }
private:
    T* px;
};

template <typename T, typename U>
inline bool operator==(const intrusive_ptr<T>& a, const intrusive_ptr<U>& b)
{
    return a.get() == b.get();
}
}

template <typename T>
class GameAllocator {};

namespace std {
template <typename T, typename A>
class vector {
public:
    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int index) { return _M_start[index]; }
    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};
}

class CStreamTexture {
public:
    boost::intrusive_ptr<glitch::video::CMaterial> getPoolMaterial();
};

class CStreamTextureManager {
public:
    static CStreamTexture* isMatInTextureArray(
        std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >& textures,
        boost::intrusive_ptr<glitch::video::CMaterial> material);
};

CStreamTexture* CStreamTextureManager::isMatInTextureArray(
    std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >& textures,
    boost::intrusive_ptr<glitch::video::CMaterial> material)
{
    for (int i = 0; (unsigned int)i < textures.size(); ++i) {
        if (textures[i]->getPoolMaterial() == material)
            return textures[i];
    }
    return 0;
}
