// Reconstructed from Miami retail assembly.
// RenderFX::UnloadTextures(gameswf::player_context*): with a null context it
// falls back to RenderFX::s_default_context. For every player in the
// context it takes the root's movie definition and calls the unload method
// (vtable slot 3) of each bitmap in the definition's bitmap list (+0x9c).
// The names of the bitmap method and the definition fields are inferred.

namespace gameswf {
template <typename T>
struct array {
    T& operator[](int index) { return m_buffer[index]; }
    int size() const { return m_size; }
    T* m_buffer;
    int m_size;
    int m_buffer_size;
};

class bitmap_info {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void unload();   // slot 3
};

struct movie_definition_sub {
    unsigned char unknown0[0x9c];
    array<bitmap_info*> m_bitmap_list;   // +0x9c
};

struct root {
    unsigned char unknown0[0xc];
    movie_definition_sub* m_def;   // +0xc
};

class player {
public:
    root* get_root();
};

struct player_context {
    unsigned char unknown0[0x14];
    array<player*> m_players;   // +0x14
};
}

class RenderFX {
public:
    static void UnloadTextures(gameswf::player_context* context);
    static gameswf::player_context* s_default_context;
};

void RenderFX::UnloadTextures(gameswf::player_context* context)
{
    if (!context)
        context = s_default_context;
    for (int i = 0; i < context->m_players.size(); ++i) {
        gameswf::movie_definition_sub* definition = context->m_players[i]->get_root()->m_def;
        for (int j = 0; j < definition->m_bitmap_list.size(); ++j)
            definition->m_bitmap_list[j]->unload();
    }
}
