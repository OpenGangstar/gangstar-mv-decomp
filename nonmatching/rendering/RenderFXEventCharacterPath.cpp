// Reconstructed from Miami retail assembly (WCH has the same symbol only as
// an external declaration in src/game/ui/MenuState.cpp).
// RenderFX::Event::GetCharacterPath: build and cache the dotted path of the
// event's character by walking named ancestors through each character's
// parent weak pointer, outermost name first.
// -fsigned-char: retail tests the cached path byte and each name's first
// byte with ldrsb.

extern "C" char* strcat(char* destination, const char* source);
extern "C" unsigned int strlen(const char* string) __attribute__((pure));

namespace gameswf {
void free_internal(void* pointer, unsigned int size);

struct weak_proxy {
    int m_ref_count;
    bool m_alive;

    void drop_ref()
    {
        m_ref_count--;
        if (m_ref_count == 0)
            free_internal(this, 0);
    }
};

template <class T>
class weak_ptr {
public:
    T* get_ptr()
    {
        if (m_ptr) {
            if (!m_proxy->m_alive) {
                m_proxy->drop_ref();
                m_proxy = 0;
                m_ptr = 0;
            }
        }
        return m_ptr;
    }

private:
    weak_proxy* m_proxy;
    T* m_ptr;
};

class tu_string {
public:
    const char* get_buffer() const
    {
        if (static_cast<unsigned char>(m_local.m_size) == 0xFF)
            return m_heap.m_buffer;
        return m_local.m_buffer;
    }
    const char* c_str() const
    {
        if (m_local.m_size == -1)
            return m_heap.m_buffer;
        return m_local.m_buffer;
    }

private:
    struct Local { char m_size; char m_buffer[15]; };
    struct Heap { char m_all_ones; int m_size; int m_capacity; char* m_buffer; };
    union {
        Local m_local;
        Heap m_heap;
    };
};

class character {
public:
    unsigned char unknown0[0x3c];
    weak_ptr<character> m_parent;     // +0x3c (proxy), +0x40 (pointer)
    tu_string m_name;                 // +0x44
};
}

class RenderFX {
public:
    struct Event {
        const char* GetCharacterPath();

        gameswf::character* character;    // +0
        unsigned char unknown4[0x25 - 4];
        char path[1];                     // +0x25, caller-sized buffer
    };
};

const char* RenderFX::Event::GetCharacterPath()
{
    if (path[0] != 0)
        return path;

    const char* names[32];
    int count = 0;
    for (gameswf::character* node = character; node != 0; node = node->m_parent.get_ptr()) {
        if (node->m_name.get_buffer()[0] != 0)
            names[count++] = node->m_name.c_str();
    }

    path[0] = 0;
    while (count != 0) {
        --count;
        strcat(path, names[count]);
        if (count != 0)
            strcat(path, ".");
    }
    return path;
}
