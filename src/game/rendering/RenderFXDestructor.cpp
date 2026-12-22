// Adapted from WCH src/game/rendering/menufx.cpp RenderFX::~RenderFX and
// RenderFX.h (member types).
// RenderFX destructor (D1, D2 and D0). The body only calls Unload(). The
// members are then destroyed in reverse order:
// - the four controllers;
// - the file-name tu_string (+0x44, heap buffer freed when its size byte
//   is 0xff);
// - the root and player smart pointers;
// - DepthSearchData (+0x18);
// - the SearchIndex (+0x14: Clear(), then the hash clear());
// - the character array at +4.
// The Miami array destructor is inline (resize(0): destruct loop, then a
// zero-fill loop, then the size store and reserve(0)). Load is
// declared first so that it, not the destructor, is the key function.

namespace gameswf {
class character;
class root;
class player;

void free_internal(void* pointer, unsigned int size);

class ref_counted {
public:
    void drop_ref();
};

template <typename T>
class smart_ptr {
public:
    ~smart_ptr()
    {
        if (value)
            reinterpret_cast<ref_counted*>(value)->drop_ref();
    }
private:
    T* value;
};

template <typename T>
class array {
public:
    ~array() { resize(0); }
    void resize(int new_size)
    {
        int old_size = m_size;
        for (int i = new_size; i < old_size; i++)
            (m_buffer + i)->~T();
        for (int i = old_size; i < new_size; i++)
            m_buffer[i] = T();
        m_size = new_size;
        reserve(new_size);
    }
    void reserve(int capacity);
    T* m_buffer;
    int m_size;
    int m_buffer_size;
};

class tu_string {
public:
    ~tu_string()
    {
        if (m_local.m_size == -1)
            free_internal(m_heap.m_buffer, m_heap.m_capacity);
    }
private:
    union {
        struct {
            signed char m_size;
            char m_buffer[15];
        } m_local;
        struct {
            signed char m_size;
            int m_size_heap;
            unsigned int m_capacity;
            char* m_buffer;
        } m_heap;
    };
};

template <class T> struct string_hash_functor;

template <class Key, class Value, class Hash>
class hash {
public:
    ~hash() { clear(); }
    void clear();
private:
    void* m_table;
};
}

class RenderFX {
public:
    class Controller {
    public:
        ~Controller();
        unsigned char storage[40];
    };

    class SearchIndex {
    public:
        ~SearchIndex() { Clear(); }
        void Clear();
        class Entry;
    private:
        gameswf::hash<gameswf::tu_string, gameswf::array<Entry>*,
                      gameswf::string_hash_functor<gameswf::tu_string> > entries;
    };

    class DepthSearchData {
    public:
        ~DepthSearchData();
        unsigned char storage[32];
    };

    virtual void Load(const char* name, void* context);
    virtual ~RenderFX();
    void Unload();

    gameswf::array<gameswf::character*> characters;   // +0x04
    int unknown10;                                     // +0x10
    SearchIndex searchIndex;                           // +0x14
    DepthSearchData depthSearch;                       // +0x18
    gameswf::smart_ptr<gameswf::player> player;       // +0x38
    gameswf::smart_ptr<gameswf::root> root;           // +0x3c
    int unknown40;                                     // +0x40
    gameswf::tu_string fileName;                       // +0x44
    unsigned int flags;                                // +0x54
    Controller controllers[4];                         // +0x58
};

RenderFX::~RenderFX()
{
    Unload();
}
