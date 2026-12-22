// Adapted from WCH src/game/rendering/menufx.cpp (69988911),
// RenderFX::CollectCharacters, to the Miami layout: visible flag at +0xab,
// sprite enabled flag at +0xfa, name tu_string at +0x44, sprite children
// array at +0xb8, collected matches array at RenderFX+4. The type test is
// character vtable slot 2 (is(2) = sprite). Matches are appended with the
// inline gameswf push_back.

extern "C" char* strstr(const char* haystack, const char* needle);

inline void* operator new(unsigned int, void* place) { return place; }

namespace gameswf {
template <class T>
class array {
public:
    int size() const { return m_size; }
    T& operator[](int index) { return m_buffer[index]; }
    const T& operator[](int index) const { return m_buffer[index]; }
    template <class S>
    void push_back(const S& value)
    {
        int newSize = m_size + 1;
        if (newSize > m_buffer_size)
            reserve(newSize + (newSize >> 1));
        new (m_buffer + m_size) T(value);
        m_size = newSize;
    }
    void reserve(int capacity);

private:
    T* m_buffer;
    int m_size;
    int m_buffer_size;
};

class tu_string {
public:
    int size() const
    {
        if (m_local.m_size == -1)
            return m_heap.m_size - 1;
        return m_local.m_size - 1;
    }
    const char* c_str() const
    {
        if (m_local.m_size == -1)
            return m_heap.m_buffer;
        return m_local.m_buffer;
    }

private:
    struct Local { signed char m_size; char m_buffer[15]; };
    struct Heap { signed char m_all_ones; int m_size; int m_capacity; char* m_buffer; };
    union {
        Local m_local;
        Heap m_heap;
    };
};

class character {
public:
    virtual void slot0();
    virtual void slot1();
    virtual bool is(int type);   // slot 2; 2 = sprite_instance

    const tu_string& get_name() const { return m_name; }

    unsigned char unknown4[0x44 - 4];
    tu_string m_name;                         // +0x44
    unsigned char unknown54[0xab - 0x54];
    bool m_visible;                           // +0xab
    unsigned char unknownAc[0xb8 - 0xac];
    array<character*> m_children;             // +0xb8 (sprites)
    unsigned char unknownC4[0xfa - 0xc4];
    bool m_enabled;                           // +0xfa (sprites)
};
}

class RenderFX {
public:
    void CollectCharacters(gameswf::character* character, const char* name, int flags);

    unsigned int unknown0;
    gameswf::array<gameswf::character*> m_collected;   // +4
};

void RenderFX::CollectCharacters(gameswf::character* character, const char* name, int flags)
{
    bool visible = !(flags & 1) || character->m_visible;
    if (character->is(2) && (flags & 2) && !character->m_enabled)
        visible = false;
    if (!visible)
        return;

    if ((!name || strstr(character->get_name().c_str(), name)) &&
        (!(flags & 4) || character->get_name().size() != 0))
        m_collected.push_back(character);

    if (character->is(2)) {
        for (int i = 0; i < character->m_children.size(); ++i)
            CollectCharacters(character->m_children[i], name, flags);
    }
}
