// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/menufx.cpp. WCH MIT notice retained in
// src/game/rendering/WCH-LICENSE.txt.
// Miami also records the file name in a tu_string member and allocates the
// 224-byte gameswf::player through swf::MemHint.

extern "C" unsigned int strlen(const char* text);

namespace swf {
enum MemHint { DefaultMemHint = 0 };
}
void* operator new(unsigned int size, swf::MemHint hint);

namespace gameswf {
void free_internal(void* pointer, unsigned int size);

class tu_string {
public:
    tu_string()
    {
        m_local.m_size = 1;
        m_local.m_buffer[0] = 0;
    }
    tu_string(const char* text, int length);
    ~tu_string()
    {
        if (m_heap.m_all_ones == -1)
            free_internal(m_heap.m_buffer, m_heap.m_capacity);
    }
    void operator=(const char* text);
    const char* c_str() const
    {
        return m_heap.m_all_ones == -1 ? m_heap.m_buffer : m_local.m_buffer;
    }

private:
    struct Local {
        signed char m_size;
        char m_buffer[19];
    };
    struct Heap {
        signed char m_all_ones;
        int m_size;
        int m_capacity;
        char* m_buffer;
        unsigned int m_flags;
    };
    union {
        Local m_local;
        Heap m_heap;
    };
};

class ref_counted {
public:
    void drop_ref();
};

class character;
class player_context;

class root : public ref_counted {
public:
    unsigned char unknown0[16];
    character* movie; // +0x10
};

template <class T> class smart_ptr {
public:
    smart_ptr() : m_ptr(0) {}
    ~smart_ptr()
    {
        if (m_ptr)
            m_ptr->drop_ref();
    }
    void set_ref(T* pointer);
    T* get() const { return m_ptr; }
    T* operator->() const { return m_ptr; }

private:
    T* m_ptr;
};

class player : public ref_counted {
public:
    player(player_context* context);
    void set_workdir(const char* directory);
    smart_ptr<root> load_file(const char* name);

    unsigned char unknown0[148];
    void* renderFX; // +0x94
    unsigned char unknown152[72];
};
}

class RenderFX {
public:
    static gameswf::player_context* s_default_context;

    void Load(const char* name, gameswf::player_context* context);
    void SetContext(gameswf::character* context);

private:
    unsigned char unknown0[56];
    gameswf::smart_ptr<gameswf::player> player; // +0x38
    gameswf::smart_ptr<gameswf::root> root;     // +0x3c
    unsigned char unknown64[4];
    gameswf::tu_string fileName;                // +0x44
};

void RenderFX::Load(const char* name, gameswf::player_context* context)
{
    if (!context)
        context = s_default_context;

    fileName = name;
    player.set_ref(new (swf::DefaultMemHint) gameswf::player(context));
    player->renderFX = this;

    {
        gameswf::tu_string workdir;
        const char* end = name + strlen(name);
        while (end >= name && *reinterpret_cast<const signed char*>(end) != '/'
               && *reinterpret_cast<const signed char*>(end) != '\\')
            --end;
        int length = end - name + 1;
        if (length > 0) {
            gameswf::tu_string directory(name, length);
            player->set_workdir(directory.c_str());
        }
    }

    root.set_ref(player->load_file(name).get());
    SetContext(root->movie);
}
