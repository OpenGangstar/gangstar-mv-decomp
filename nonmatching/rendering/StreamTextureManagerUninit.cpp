// Reconstructed from Miami retail assembly.

void operator delete(void*) throw();

template <class T> class GameAllocator {};

namespace std {
template <class T, class Alloc> class vector {
public:
    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int index) { return _M_start[index]; }

    void resize(unsigned int count, const T& value = T())
    {
        if (count < size())
            erase(_M_start + count, _M_finish);
        else
            _M_fill_insert(_M_finish, count - size(), value);
    }

    void erase(T* first, T* last)
    {
        if (first != last)
            _M_finish = first;
    }

    void _M_fill_insert(T* position, unsigned int count, const T& value);

private:
    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};
}

class CStreamTexture {
public:
    ~CStreamTexture();
};

class CStreamTextureManager {
public:
    void Uninit();

private:
    std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> > m_textures; // +0
};

void CStreamTextureManager::Uninit()
{
    for (int i = 0; m_textures.size() > i; ++i) {
        if (m_textures[i])
            delete m_textures[i];
    }
    m_textures.resize(0);
}
