// Reconstructed from Miami retail assembly.
// CStreamTextureManager.cpp translation unit (retail file symbol index
// 5881): the texture streaming manager singleton.
// isActive and isMatIDInTextureArray are from legacy-c's units.
// The manager holds three GameAllocator vectors: the stream textures (+0),
// the texture pool (+12) and the textures to stream (+24), then a count
// (+36). The constructor reserves 70 entries in each vector. Retail calls
// GCC IPA clones of the two vector reserve instantiations for that; they
// are file-local stand-ins here, mapped to the retail clones. Get returns a
// function-local static constructed on first use and destroyed at exit; the
// destructor is the inline (weak) one. The unit also carries glitch::ps::vHalf
// from the particle headers, which leads the unit's .bss block.
// Partial Miami ABI views; field names are placeholders.

extern "C" void* memcpy(void* destination, const void* source, unsigned int size);
void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int hint);
void operator delete(void*) throw();

extern bool gUseTextureStreaming;

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X;
    T Y;
    T Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
namespace video { class CMaterial; }
}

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
    ~vector()
    {
        if (_M_start)
            CustomFree(_M_start, 0);
    }
    unsigned int size() const { return _M_finish - _M_start; }
    unsigned int capacity() const { return _M_end_of_storage - _M_start; }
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

    void _M_set(T* start, T* finish, T* end)
    {
        _M_start = start;
        _M_finish = finish;
        _M_end_of_storage = end;
    }

    template <typename It>
    T* _M_allocate_and_copy(unsigned int& n, It first, It last);

    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};
}

class CStreamTexture {
public:
    ~CStreamTexture();
    int getPoolMaterialID();
    boost::intrusive_ptr<glitch::video::CMaterial> getPoolMaterial();
};

struct PoolTexture {
    char pad0[8];
    bool m_free;   // +8
};

typedef std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> > StreamTextureVector;
typedef std::vector<PoolTexture*, GameAllocator<PoolTexture*> > PoolTextureVector;

// vector::reserve(70), as the retail IPA clones specialise it.
template <typename Vector>
static inline __attribute__((always_inline)) void reserveEntries(Vector* list)
{
    unsigned int n = 70;
    if (list->capacity() < n) {
        unsigned int oldSize = list->size();
        typeof(list->_M_start) storage;
        if (list->_M_start) {
            storage = list->_M_allocate_and_copy(n, list->_M_start, list->_M_finish);
            CustomFree(list->_M_start, 0);
        } else {
            storage = static_cast<typeof(storage)>(CustomAlloc(70 * sizeof(*storage)));
        }
        list->_M_set(storage, storage + oldSize, storage + n);
    }
}

static __attribute__((noinline)) void reserveStreamTextures(StreamTextureVector* list)
{
    reserveEntries(list);
}

static __attribute__((noinline)) void reservePoolTextures(PoolTextureVector* list)
{
    reserveEntries(list);
}

class CStreamTextureManager {
public:
    CStreamTextureManager();

    static CStreamTextureManager* Get();
    bool isActive() const;
    void Init();
    void Uninit();
    void SetFreeTexture(int index);
    void getPoolableTextures();
    StreamTextureVector* getTexturesToStream();
    CStreamTexture* GetFreeTexture();
    void Update(int elapsed);
    static CStreamTexture* isMatIDInTextureArray(StreamTextureVector& textures, int materialID);
    static CStreamTexture* isMatInTextureArray(
        StreamTextureVector& textures, boost::intrusive_ptr<glitch::video::CMaterial> material);

private:
    StreamTextureVector m_textures;   // +0
    PoolTextureVector m_pool;         // +12
    StreamTextureVector m_toStream;   // +24
    int m_count;                      // +36
};

bool CStreamTextureManager::isActive() const
{
    return gUseTextureStreaming;
}

void CStreamTextureManager::Init()
{
}

void CStreamTextureManager::SetFreeTexture(int index)
{
    m_pool[index]->m_free = true;
}

void CStreamTextureManager::getPoolableTextures()
{
}

StreamTextureVector* CStreamTextureManager::getTexturesToStream()
{
    return &m_toStream;
}

CStreamTexture* CStreamTextureManager::isMatIDInTextureArray(StreamTextureVector& textures, int materialID)
{
    for (int i = 0; (unsigned int)i < textures.size(); ++i) {
        if (textures[i]->getPoolMaterialID() == materialID)
            return textures[i];
    }
    return 0;
}

CStreamTexture* CStreamTextureManager::isMatInTextureArray(
    StreamTextureVector& textures, boost::intrusive_ptr<glitch::video::CMaterial> material)
{
    for (int i = 0; (unsigned int)i < textures.size(); ++i) {
        if (textures[i]->getPoolMaterial() == material)
            return textures[i];
    }
    return 0;
}

CStreamTextureManager::CStreamTextureManager()
{
    m_textures._M_start = 0;
    m_textures._M_finish = 0;
    m_textures._M_end_of_storage = 0;
    m_pool._M_start = 0;
    m_pool._M_finish = 0;
    m_pool._M_end_of_storage = 0;
    m_toStream._M_start = 0;
    m_toStream._M_finish = 0;
    m_toStream._M_end_of_storage = 0;
    m_count = 0;
    reserveStreamTextures(&m_textures);
    reserveStreamTextures(&m_toStream);
    reservePoolTextures(&m_pool);
}

CStreamTextureManager* CStreamTextureManager::Get()
{
    static CStreamTextureManager s_Inst;
    return &s_Inst;
}

void CStreamTextureManager::Uninit()
{
    for (int i = 0; m_textures.size() > i; ++i) {
        if (m_textures[i])
            delete m_textures[i];
    }
    m_textures.resize(0);
}
