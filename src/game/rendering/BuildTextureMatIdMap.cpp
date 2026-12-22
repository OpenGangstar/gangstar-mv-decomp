// Reconstructed from Miami retail assembly.
// Weak instantiation of a header template for a 256-entry map.

template <class T> class GameAllocator {};

namespace std {
template <class T, class Alloc> class vector {
public:
    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int index) { return _M_start[index]; }

private:
    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};
}

class CStreamTexture {
public:
    int getPoolMaterialID();
};

template <unsigned int N>
void buildTextureMatIdMap(std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >& textures,
                          CStreamTexture* (&map)[N])
{
    for (int i = 0; i < textures.size(); ++i)
        map[textures[i]->getPoolMaterialID()] = textures[i];
}

template void buildTextureMatIdMap<256u>(std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >& textures,
                                         CStreamTexture* (&map)[256]);
