// Nonmatching candidate: CStreamTextureManager::Update (0x2e1970), inside a copy of
// src/game/rendering/CStreamTextureManager.cpp.
//
// Reconstructed from Miami retail assembly.
// CStreamTextureManager.cpp translation unit (retail file symbol index
// 5881): the texture streaming manager singleton.
// isActive and isMatIDInTextureArray are from legacy-c's units.
// The manager holds three GameAllocator vectors: the stream textures (+0),
// the texture pool (+12) and the textures to stream (+24), then the
// texture being streamed (+36). The constructor reserves 70 entries in each vector. Retail calls
// GCC IPA clones of the two vector reserve instantiations for that; they
// are file-local stand-ins here, mapped to the retail clones. Get returns a
// function-local static constructed on first use and destroyed at exit; the
// destructor is the inline (weak) one. The unit also carries glitch::ps::vHalf
// from the particle headers, which leads the unit's .bss block.
// Partial Miami ABI views; field names are placeholders.

inline void* operator new(unsigned int, void* position) { return position; }

extern "C" void* memcpy(void* destination, const void* source, unsigned int size);
extern "C" void* memmove(void* destination, const void* source, unsigned int size);
void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int hint);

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
struct __true_type {};
struct __false_type {};
struct random_access_iterator_tag {};
}

namespace stlp_priv {
inline void* __copy_trivial(const void* first, const void* last, void* result)
{
    const unsigned int bytes = static_cast<const char*>(last) - static_cast<const char*>(first);
    return bytes ? static_cast<char*>(memmove(result, first, bytes)) + bytes : result;
}

template <typename It, typename Out>
inline Out __copy_ptrs(It first, It last, Out result, const std::__true_type&)
{
    return static_cast<Out>(__copy_trivial(first, last, result));
}

template <typename T>
inline void _Destroy(T*) {}

template <typename T, typename V>
inline void _Copy_Construct(T* position, const V& value)
{
    new (position) T(value);
}

template <typename It, typename T>
It __find(It first, It last, const T& value, const std::random_access_iterator_tag&);
}

namespace std {
template <typename It, typename T>
inline It find(It first, It last, const T& value)
{
    return stlp_priv::__find(first, last, value, random_access_iterator_tag());
}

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
    T& operator[](unsigned int index) { return *(begin() + index); }

    void _M_set(T* start, T* finish, T* end)
    {
        _M_start = start;
        _M_finish = finish;
        _M_end_of_storage = end;
    }

    template <typename It>
    T* _M_allocate_and_copy(unsigned int& n, It first, It last);

    T* begin() { return _M_start; }
    T* end() { return _M_finish; }
    void _M_insert_overflow(T* position, const T& value, const __true_type&, unsigned int n, bool atEnd);

    void push_back(const T& value)
    {
        if (_M_finish != _M_end_of_storage) {
            stlp_priv::_Copy_Construct(_M_finish, value);
            ++_M_finish;
        } else {
            _M_insert_overflow(_M_finish, value, __true_type(), 1, true);
        }
    }

    T* _M_erase(T* position, const __false_type&)
    {
        if (position + 1 != end())
            stlp_priv::__copy_ptrs(position + 1, _M_finish, position, __true_type());
        --_M_finish;
        stlp_priv::_Destroy(_M_finish);
        return position;
    }
    T* erase(T* position) { return _M_erase(position, __false_type()); }

    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};
}

class CStreamTexture {
public:
    int getPoolMaterialID();
    boost::intrusive_ptr<glitch::video::CMaterial> getPoolMaterial();
    bool isStreamed();
    bool Start();
    bool stream(int& budget);
    void setNightActive(bool active);

    char pad00[0x3c];
    int m_dayNightMode;   // +0x3c, 1 when the texture has a night version
    char pad40[0x20];
    bool m_nightActive;   // +0x60
};

class DayTime {
public:
    static DayTime s_dayTime;

    int unknown0;
    int m_period;         // +4, 3 at night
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
    CStreamTexture* m_current;        // +36, being streamed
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

// Streams the current texture until the time budget is used up. Without a current
// texture it starts the next queued one, or queues the textures whose day or night
// version is out of date.
void CStreamTextureManager::Update(int elapsed)
{
    int i;
    while (elapsed > 0) {
        if (!m_current) {
            if (m_toStream.size() != 0) {
                for (i = 0; (unsigned int)i < m_toStream.size(); ++i) {
                    CStreamTexture* texture = m_toStream[i];
                    if (!texture->isStreamed()) {
                        m_current = texture;
                        if (m_current->Start())
                            break;
                        CStreamTexture** it = std::find(m_toStream.begin(), m_toStream.end(), m_current);
                        if (it != m_toStream.end())
                            m_toStream.erase(it);
                        m_current = 0;
                    } else {
                        CStreamTexture** it = std::find(m_toStream.begin(), m_toStream.end(), texture);
                        --i;
                        if (it != m_toStream.end()) {
                            m_toStream.erase(it);
                            --i;
                        }
                    }
                }
                if (!m_current)
                    elapsed = 0;
            } else {
                m_current = 0;
                elapsed = 0;
                const bool night = DayTime::s_dayTime.m_period == 3;
                for (i = 0; m_textures.size() > (unsigned int)i; ++i) {
                    CStreamTexture* texture = m_textures[i];
                    if (texture->m_dayNightMode == 1 && texture->m_nightActive != night) {
                        m_toStream.push_back(texture);
                        m_textures[i]->setNightActive(night);
                    }
                }
            }
        }
        if (m_current && !m_current->isStreamed()) {
            if (m_current->stream(elapsed)) {
                CStreamTexture** it = std::find(m_toStream.begin(), m_toStream.end(), m_current);
                if (it != m_toStream.end())
                    m_toStream.erase(it);
                m_current = 0;
            }
        }
    }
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
    m_current = 0;
    reserveStreamTextures(&m_textures);
    reserveStreamTextures(&m_toStream);
    reservePoolTextures(&m_pool);
}

CStreamTextureManager* CStreamTextureManager::Get()
{
    static CStreamTextureManager s_Inst;
    return &s_Inst;
}
