// Adapted from WCH src/game/rendering/menufx.cpp,
// RenderFX::PreloadGlyphs(unsigned short*, ...), to the Miami retail shape:
// - the font comes from swf::operator new and is held by a smart_ptr;
// - the name is assigned from a temporary tu_string, which frees its heap
//   buffer inline;
// - the glyph cache context is at player +172, the outline and bitmap
//   caches at context +12 and +16;
// - each glyph is built and destroyed inline (its resource pointer is
//   dropped by the destructor);
// - the filter is const, with blur values at +32 and +36.
// Built with -fstack-protector. Names past the WCH ones are placeholders.

namespace swf {
enum MemHint { DefaultMemHint = 0 };
}

void* operator new(unsigned int size, swf::MemHint hint);

namespace gameswf {
void free_internal(void* pointer, unsigned int size);

class ref_counted {
public:
    void add_ref() const;
    void drop_ref();
};

template <typename T>
class smart_ptr {
public:
    smart_ptr(T* pointer) : m_ptr(pointer)
    {
        if (m_ptr)
            m_ptr->add_ref();
    }
    ~smart_ptr()
    {
        if (m_ptr)
            m_ptr->drop_ref();
    }
    T* operator->() const { return m_ptr; }
    T* get() const { return m_ptr; }
private:
    T* m_ptr;
};

class tu_string {
public:
    tu_string(const char* text);
    ~tu_string()
    {
        if (m_local.m_size == -1)
            free_internal(m_heap.m_buffer, m_heap.m_capacity);
    }
    tu_string& operator=(const tu_string& other);
private:
    union {
        struct {
            signed char m_size;
            char m_buffer[15];
        } m_local;
        struct {
            signed char m_flag;
            char m_pad[3];
            int m_size;
            unsigned int m_capacity;
            char* m_buffer;
        } m_heap;
    };
    unsigned int m_unknown16;   // placeholder: the frame needs a 20-byte string
};

struct rect {
    float m_x_min;
    float m_x_max;
    float m_y_min;
    float m_y_max;
};

class player;

struct glyph {
    glyph() : m_advance(512.0f), m_resource(0), m_data(0), m_scale(-1), m_flag(false) {}
    ~glyph()
    {
        if (m_resource)
            m_resource->drop_ref();
    }
    float m_advance;            // +0
    ref_counted* m_resource;    // +4
    rect m_bounds;              // +8
    void* m_data;               // +24
    unsigned short m_size;      // +28
    short m_scale;              // +30
    unsigned short m_code;      // +32
    bool m_flag;                // +34
};

class font : public ref_counted {
public:
    font(player* owner);
    bool get_glyph(glyph* result, unsigned short code, int size) const;
    void set_bold(bool value) { m_bold = value; }
    void set_italic(bool value) { m_italic = value; }
    void set_name(const tu_string& name) { m_name = name; }
private:
    unsigned char m_unknown0[48 - sizeof(ref_counted)];
    tu_string m_name;            // +48
    unsigned char m_unknown68[8];
    bool m_italic;               // +76
    bool m_bold;                 // +77
    unsigned char m_unknown78[58];   // to 136 bytes
};

struct filter {
    int type;                    // +0
    unsigned char unknown4[28];
    float blurX;                 // +32
    float blurY;                 // +36
};

class glyph_texture_cache {
public:
    struct filter_info {
        unsigned char blur;
        unsigned char blurX;
        unsigned char blurY;
    };
    bool get_glyph_region(unsigned short code, void* data, int size, filter_info& info,
                          rect& bounds);
    unsigned char unknown0[52];
    ref_counted* entity;         // +52
};

class bitmap_glyph_texture_cache {
public:
    bool get_glyph_region(unsigned short code, void* data, int size, rect& bounds);
};

struct glyph_provider {
    unsigned char unknown0[12];
    bitmap_glyph_texture_cache* cache;   // +12
    unsigned char unknown16[4];
    glyph_texture_cache* outlineCache;   // +20
};

struct player_context {
    unsigned char unknown0[12];
    glyph_provider* outlineGlyphs;   // +12
    glyph_provider* bitmapGlyphs;    // +16
};

class player : public ref_counted {
public:
    unsigned char unknown0[172 - sizeof(ref_counted)];
    player_context* context;         // +172
};
}

class RenderFX {
public:
    int PreloadGlyphs(unsigned short* glyphs, int count, const char* fontName, int size,
                      bool bold, bool italic, const gameswf::filter* filter);
private:
    unsigned char unknown0[56];
    gameswf::player* player;         // +56
};

int RenderFX::PreloadGlyphs(unsigned short* glyphs, int count, const char* fontName, int size,
                            bool bold, bool italic, const gameswf::filter* filter)
{
    gameswf::player* owner = player;
    gameswf::smart_ptr<gameswf::font> font(new (swf::DefaultMemHint) gameswf::font(owner));
    font->set_bold(bold);
    font->set_italic(italic);
    font->set_name(gameswf::tu_string(fontName));
    gameswf::player_context* context = player->context;
    int index = 0;
    for (; index < count; ++index) {
        gameswf::glyph glyph;
        glyph.m_size = size;
        glyph.m_code = glyphs[index];
        if (!font->get_glyph(&glyph, glyph.m_code, size)
            || (!context->outlineGlyphs->outlineCache && !context->bitmapGlyphs->cache))
            continue;
        gameswf::rect bounds;
        if (glyph.m_resource == context->outlineGlyphs->outlineCache->entity) {
            gameswf::glyph_texture_cache::filter_info info = {0, 0, 0};
            if (filter) {
                if (filter->type == 2) {
                    float blurX = filter->blurX;
                    float blurY = filter->blurY;
                    info.blur = static_cast<unsigned int>(!(blurX > blurY) ? blurY : blurX);
                } else if (static_cast<unsigned int>(filter->type) <= 1) {
                    info.blurX = static_cast<unsigned int>(filter->blurX);
                    info.blurY = static_cast<unsigned int>(filter->blurY);
                }
            }
            context->outlineGlyphs->outlineCache->get_glyph_region(glyph.m_code, glyph.m_data,
                                                                    glyph.m_size, info, bounds);
        } else {
            context->bitmapGlyphs->cache->get_glyph_region(glyph.m_code, glyph.m_data,
                                                            glyph.m_size, bounds);
        }
    }
    return index;
}
