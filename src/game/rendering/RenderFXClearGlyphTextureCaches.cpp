// Reconstructed from Miami retail assembly.

namespace gameswf {
class texture_cache {
public:
    void reset();
};

struct glyph_provider {
    unsigned char unknown0[20];
    texture_cache* m_texture_cache;     // +20
};

struct bitmap_glyph_provider {
    unsigned char unknown0[12];
    texture_cache* m_texture_cache;     // +12
};

struct player_context {
    unsigned char unknown0[12];
    glyph_provider* m_glyph_provider;           // +12
    bitmap_glyph_provider* m_bitmap_glyph_provider; // +16
};
}

class RenderFX {
public:
    static void ClearGlyphTextureCaches(gameswf::player_context* context);
    static gameswf::player_context* s_default_context;
};

void RenderFX::ClearGlyphTextureCaches(gameswf::player_context* context)
{
    if (!context)
        context = s_default_context;
    if (context->m_glyph_provider && context->m_glyph_provider->m_texture_cache)
        context->m_glyph_provider->m_texture_cache->reset();
    if (context->m_bitmap_glyph_provider && context->m_bitmap_glyph_provider->m_texture_cache)
        context->m_bitmap_glyph_provider->m_texture_cache->reset();
}
