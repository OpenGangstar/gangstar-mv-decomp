// menufx.cpp: one source for the retail translation unit menufx.cpp (STT_FILE #20050),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the bodies of the former
// per-function units (RenderFX*.cpp, MenuFX*.cpp, MenuCallbacks.cpp fs_callback and
// CanHandleMouseEvent.cpp) on one class view. Functions appear in retail address order.
// Functions of the TU that are not matched yet are only declared.
//
// Reconstructed from Miami retail assembly. Where an operation matches, names and
// shapes follow gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984
// (src/game/rendering/menufx.cpp, RenderFX.h and src/game/ui/MenuState.h); the WCH MIT
// notice is retained at src/game/rendering/WCH-LICENSE.txt.
//
// Class view: RenderFX is 256 bytes (character array +4, SearchIndex +0x14,
// DepthSearchData +0x18, player/root smart pointers +0x38/+0x3c, context +0x40, file-name
// tu_string +0x44 (20 bytes; its hash bits are the word at +0x54), four 40-byte controllers
// +0x58, input behavior +0xf8, event listener +0xfc). MenuFX adds the EventListener base at
// +256 and the registered-state and state-stack arrays at +260 and +276. Virtual slots
// follow retail _ZTV8RenderFX and _ZTV6MenuFX. gameswf members that only one function
// reads are reached through file-local layout views; gaps are unobserved padding.
//
// Strings that the retail linker merged into another translation unit's .rodata are
// file-scope named arrays, each placed at its own retail address.

typedef __builtin_va_list va_list;

extern "C" {
unsigned int strlen(const char* text);
void* memcpy(void* destination, const void* source, unsigned int size);
float sqrtf(float value);
int vsprintf(char* buffer, const char* format, va_list args);
int sprintf(char* buffer, const char* format, ...);
int printf(const char* format, ...);
int puts(const char* text);
char* strstr(const char* haystack, const char* needle);
char* strcat(char* text, const char* addition);
void* memset(void* destination, int value, unsigned int size);
char* strchr(const char* text, int character);
char* strrchr(const char* text, int character);
int strncmp(const char* left, const char* right, unsigned int count);
int strcmp(const char* first, const char* second);
struct FILE_ {
    unsigned char storage[84];
};
extern FILE_ __sF[];
int fputs(const char* text, FILE_* stream);
int fflush(FILE_* stream);
}

inline void* operator new(unsigned int, void* where) { return where; }

namespace swf {
enum MemHint { MemHintDefault = 0 };
}

void* operator new(unsigned int size, swf::MemHint hint);

// ---------------------------------------------------------------------------
// glitch

namespace glitch {
namespace video {
class IVideoDriver;
class ITexture;
}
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
// From the particle headers; its dynamic initializer puts it first in the TU's .bss.
// Retail keeps it and s_stringBuffer in the plain .bss section (one anchor, no
// per-object data sections), so both are placed there explicitly.
__attribute__((section(".bss"))) static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// ---------------------------------------------------------------------------
// gameswf

class RenderFX;

namespace gameswf {

class character;
class root;
class player;
class as_value;
struct filter;
class bitmap_info;
class character_def;
struct render_state;

void free_internal(void* pointer, unsigned int size);
void log_msg(const char* format, ...);
template <class T> void destruct(const T* object);
unsigned int decode_next_unicode_character(const char** text);
class tu_string;
void removeHTML(tu_string& text);
bool get_verbose_parse();

class ref_counted {
public:
    virtual void slot0();
    virtual void slot1();
    void add_ref() const;
    void drop_ref();

private:
    mutable int m_ref_count;   // +4
    void* m_weak_proxy;        // +8
};

template <class T>
class smart_ptr {
public:
    smart_ptr() : m_ptr(0) {}
    smart_ptr(T* value) : m_ptr(value)
    {
        if (m_ptr)
            ((const ref_counted*)m_ptr)->add_ref();  // a base conversion where T is complete
    }
    ~smart_ptr()
    {
        if (m_ptr)
            ((ref_counted*)m_ptr)->drop_ref();
    }
    T* get() const { return m_ptr; }
    T* operator->() const { return m_ptr; }
    void set_ref(T* value);

private:
    T* m_ptr;
};

// gameswf container: 16 bytes, a flag byte follows the buffer, size and capacity.
template <class T>
class array {
public:
    array() : m_buffer(0), m_size(0), m_buffer_size(0), m_flag(false) {}
    ~array()
    {
        truncate(0);
        reserve(0);
    }
    int size() const { return m_size; }
    T& operator[](int index) const { return m_buffer[index]; }
    // Size change without the capacity check (shrink to empty and the destructor).
    void truncate(int new_size)
    {
        int old_size = m_size;
        for (int i = new_size; i < old_size; i++)
            (m_buffer + i)->~T();
        for (int i = old_size; i < new_size; i++)
            new (m_buffer + i) T();
        m_size = new_size;
    }
    void resize(int new_size)
    {
        int old_size = m_size;
        for (int i = new_size; i < old_size; i++)
            (m_buffer + i)->~T();
        if (new_size == 0) {
            // Nothing to allocate.
        } else if (new_size > m_buffer_size) {
            reserve(new_size + (new_size >> 1));
        }
        for (int i = old_size; i < new_size; i++)
            new (m_buffer + i) T();
        m_size = new_size;
    }
    void push_back(const T& value)
    {
        int index = m_size;
        resize(m_size + 1);
        m_buffer[index] = value;
    }
    // Append by copy-construction in place (no default construction first).
    template <class S>
    void push_back_construct(const S& value)
    {
        int new_size = m_size + 1;
        if (new_size > m_buffer_size)
            reserve(new_size + (new_size >> 1));
        new (m_buffer + m_size) T(value);
        m_size = new_size;
    }
    void reserve(int capacity);

    T* m_buffer;
    int m_size;
    int m_buffer_size;
    bool m_flag;
};

struct filter {
    int type;                     // +0: 0 = drop shadow, 2 = glow
    unsigned char color[4];       // +4: r, g, b, a
    int unknown8[6];
    float blurX;                  // +32
    float blurY;                  // +36
    int unknown40;
};

// The filter array is never expanded in this file: retail calls resize and reserve.
template <>
class array<filter> {
public:
    array() : m_buffer(0), m_size(0), m_buffer_size(0), m_flag(false) {}
    array(const array<filter>& other) : m_buffer(0), m_size(0), m_buffer_size(0), m_flag(false)
    {
        operator=(other);
    }
    ~array()
    {
        resize(0);
        reserve(0);
    }
    void operator=(const array<filter>& other)
    {
        resize(other.size());
        for (int i = 0; i < m_size; i++)
            *(m_buffer + i) = other[i];
    }
    int size() const { return m_size; }
    filter& operator[](int index) { return m_buffer[index]; }
    const filter& operator[](int index) const { return m_buffer[index]; }
    void resize(int newSize);
    void reserve(int capacity);

private:
    filter* m_buffer;
    int m_size;
    int m_buffer_size;
    bool m_flag;
};

struct effect {
    int blendMode;                // +0
    array<filter> filters;        // +4
};

// Tag-first 20-byte tu_string: byte 0 is the local length tag (-1 selects the heap
// buffer at +12, capacity at +8); the word at +16 holds the 24-bit hash and a flag.
class tu_string {
public:
    tu_string()
    {
        m_local.m_size = 1;
        m_local.m_buffer[0] = 0;
        m_hash = 0xffffff;
        m_flag = 0;
    }
    tu_string(const char* text);
    tu_string(const tu_string& other);
    tu_string(const char* text, int length);
    void operator=(const char* text);
    tu_string& operator=(const tu_string& other);
    ~tu_string()
    {
        if (m_heap.m_all_ones == -1)
            free_internal(m_heap.m_buffer, m_heap.m_capacity);
    }
    // Length without the terminator.
    int size() const { return m_heap.m_all_ones != -1 ? m_local.m_size - 1 : m_heap.m_size - 1; }
    const char* c_str() const
    {
        if (m_heap.m_all_ones != -1)
            return m_local.m_buffer;
        return m_heap.m_buffer;
    }
    void resize(int new_size);
    void invalidate_hash() { m_hash = 0xffffff; }

private:
    struct Local { signed char m_size; char m_buffer[15]; };
    struct Heap { signed char m_all_ones; int m_size; int m_capacity; char* m_buffer; };
    union {
        Local m_local;
        Heap m_heap;
    };
    unsigned int m_hash : 24;
    unsigned int m_flag : 1;
};

class tu_stringi;
template <class T> struct string_hash_functor;
template <class T> struct stringi_hash_functor;
struct face_entity;
struct bitmap_font_entity;

template <class K, class V, class H>
class hash {
public:
    hash() : m_table(0) {}
    ~hash() { clear(); }
    void clear();
    int find_index(const K& key) const;
    bool get(const K& key, V* value) const
    {
        const int index = find_index(key);
        if (index >= 0) {
            if (value)
                *value = (reinterpret_cast<const entry*>(static_cast<const int*>(m_table) + 2) + index)->second;
            return true;
        }
        return false;
    }
    void add(const K& key, const V& value);

private:
    struct entry {
        int next_in_chain;
        unsigned int hash_value;
        K first;
        V second;
    };

    void* m_table;
};

struct weak_proxy {
    int refCount;
    bool alive;

    static void operator delete(void* pointer)
    {
        if (pointer)
            free_internal(pointer, 0);
    }
    void drop_ref()
    {
        if (--refCount == 0)
            delete this;
    }
};

struct smart_ptr_proxy {
    weak_proxy* m_ptr;
    void operator=(weak_proxy* proxy);
    // The same assignment for the callers where retail has it inlined.
    void set_ref(weak_proxy* proxy)
    {
        if (proxy != m_ptr) {
            if (m_ptr)
                m_ptr->drop_ref();
            m_ptr = proxy;
            if (m_ptr)
                ++m_ptr->refCount;
        }
    }
};

template <class T>
struct weak_ptr {
    void operator=(T* object);

    T* get_ptr() const;
    // Expanded queries. One method per release and per group of callers: whether GCC expands a query
    // before or after its branch estimates depends on the number of callers in this file.
    T* get_ptr_reset()
    {
        if (m_ptr && !m_proxy.m_ptr->alive) {
            m_proxy = 0;
            m_ptr = 0;
        }
        return m_ptr;
    }
    T* get_ptr_inline()
    {
        if (m_ptr && !m_proxy.m_ptr->alive) {
            m_proxy.set_ref(0);
            m_ptr = 0;
        }
        return m_ptr;
    }

    T* operator->()
    {
        if (m_ptr && !m_proxy.m_ptr->alive) {
            m_proxy.set_ref(0);
            m_ptr = 0;
        }
        return m_ptr;
    }
    T* get_ptr_kept()
    {
        if (m_ptr && !m_proxy.m_ptr->alive) {
            m_proxy.set_ref(0);
            m_ptr = 0;
        }
        return m_ptr;
    }
    template <class S>
    S* get_ptr_reset_as() { return static_cast<S*>(get_ptr_reset()); }
    template <class S>
    S* get_ptr_inline_as() { return static_cast<S*>(operator->()); }

    smart_ptr_proxy m_proxy;
    T* m_ptr;
};

struct rgba {
    rgba() : m_r(255), m_g(255), m_b(255), m_a(255) {}

    unsigned char m_r;
    unsigned char m_g;
    unsigned char m_b;
    unsigned char m_a;
};

struct rect {
    float m_x_min;
    float m_x_max;
    float m_y_min;
    float m_y_max;
};

// Clamps values that left the finite range to zero.
inline float infinite_to_fzero(float value)
{
    if (value >= -3.40282347e+38f && value <= 3.40282347e+38f)
        return value;
    return 0.0f;
}

struct point {
    point(float x = 0.0f, float y = 0.0f) : x(x), y(y) {}
    float x, y;
};

struct matrix {
    // Inferred: rows as structs. With a plain float[2][3] GCC 4.4 orders the first matrix of
    // RenderFX::UpdateCursor differently from retail. The layout is the same.
    struct row {
        float v[3];
    };

    matrix() { set_identity(); }
    void set_identity()
    {
        __builtin_memset(&m_[0], 0, sizeof(m_));
        m_[0].v[0] = 1.0f;
        m_[1].v[1] = 1.0f;
    }
    void set_inverse(const matrix& other);
    void transform(rect* bound) const;
    void transform(point* result, const point& p) const
    {
        result->x = m_[0].v[0] * p.x + m_[0].v[1] * p.y + m_[0].v[2];
        result->y = m_[1].v[0] * p.x + m_[1].v[1] * p.y + m_[1].v[2];
    }
    void concatenate_translation(float tx, float ty)
    {
        m_[0].v[2] = infinite_to_fzero(m_[0].v[0] * tx + m_[0].v[1] * ty + m_[0].v[2]);
        m_[1].v[2] = infinite_to_fzero(m_[1].v[0] * tx + m_[1].v[1] * ty + m_[1].v[2]);
    }
    float get_determinant() const { return m_[0].v[0] * m_[1].v[1] - m_[1].v[0] * m_[0].v[1]; }
    float get_x_scale() const
    {
        float scale = sqrtf(m_[0].v[0] * m_[0].v[0] + m_[0].v[1] * m_[0].v[1]);
        if (get_determinant() < 0.0f)
            scale = -scale;
        return scale;
    }
    float get_y_scale() const { return sqrtf(m_[1].v[1] * m_[1].v[1] + m_[1].v[0] * m_[1].v[0]); }
    float get_rotation() const;
    void set_scale_rotation(float x_scale, float y_scale, float rotation);
    row m_[2];
};

class cxform {
public:
    static cxform identity;

    float channels[4][2];
};

enum orientation_mode { ORIENTATION_DEFAULT };

// The trailing enumerator keeps the enum word-sized under short enums.
enum scale_mode { SCALE_MODE_DEFAULT, SCALE_MODE_FORCE_WORD = 0x7fffffff };

class as_object {
public:
    as_object* find_target(const char* path);
};

class as_environment {
public:
    void set_local(const tu_string& name, const as_value& value);
};

// Partial 12-byte Miami as_value: flags byte, type byte, 4-aligned payload.
#pragma pack(push, 4)
class as_value {
public:
    enum type { UNDEFINED = 0, NUMBER = 2 };

    explicit as_value(const char* value) : m_flags(0), m_type(UNDEFINED) { set_string(value); }
    explicit as_value(int value) : m_flags(0), m_type(NUMBER)
    {
        // The payload is only 4-aligned, so the double is stored as two words.
        double number = value;
        int* output = reinterpret_cast<int*>(&m_number);
        const int* input = reinterpret_cast<const int*>(&number);
        output[0] = input[0];
        output[1] = input[1];
    }
    ~as_value() { drop_refs(); }

    void set_string(const char* value);
    void drop_refs();

private:
    unsigned char m_flags; // +0
    unsigned char m_type;  // +1
    union {
        double m_number;   // +4
        void* m_object;
    };
};
#pragma pack(pop)

class root : public ref_counted {
public:
    as_object* get_root_movie();
    void set_display_viewport(int x, int y, int width, int height);
    void set_display_bounds(int left, int top, int right, int bottom, scale_mode mode);
    void begin_display();
    void display();
    void end_display();
    void advance(float deltaTime, bool render);
    void flush_buffered_text();
    void set_mouse(const point& position) { m_mouse.x = position.x; m_mouse.y = position.y; }
    void screen_to_logical(point& position);
    void notify_mouse_state(int x, int y, int buttons);

    unsigned char unknown12[4];
    character* m_flash_root;       // +0x10
    unsigned char unknown20[52];
    point m_mouse;                 // +0x48
    int m_controller;              // +0x50
};

class player_context;

class player {
public:
    player(player_context* context);
    root* get_root();
    void set_workdir(const char* directory);
    smart_ptr<root> load_file(const char* name);

    unsigned char unknown0[148];
    RenderFX* m_renderFX;  // +0x94
    unsigned char unknown152[20];
    player_context* m_context;  // +0xac
    unsigned char unknown176[48];
};

class character_def {
    unsigned char storage[48];
};

class bitmap_character : public character_def {
public:
    bitmap_character(player* owner, bitmap_info* bitmap, rect* bound);

private:
    bitmap_info* m_bitmap_info;
};

namespace render {
bitmap_info* create_bitmap_info_texture(glitch::video::ITexture* texture);
}

class character : public ref_counted {
public:
    virtual void slot0();  virtual void slot1();
    virtual bool is(int classId);                         // slot 2
    virtual void slot3();  virtual void slot4();  virtual void slot5();  virtual void slot6();
    virtual void slot7();  virtual void slot8();  virtual void slot9();  virtual void slot10();
    virtual void slot11(); virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16(); virtual void slot17(); virtual void slot18();
    virtual void slot19(); virtual void slot20(); virtual void slot21();
    virtual as_environment* get_environment();            // slot 22
    virtual void slot23(); virtual void slot24(); virtual void slot25();
    virtual character* get_topmost_mouse_entity(float x, float y); // slot 26
    virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31(); virtual void slot32(); virtual void slot33(); virtual void slot34();
    virtual void slot35(); virtual void slot36();
    virtual void set_play_state(int state);               // slot 37
    virtual int get_play_state();                         // slot 38
    virtual bool goto_labeled_frame(const tu_string& label); // slot 39
    virtual void slot40(); virtual void slot41(); virtual void slot42();
    virtual void replace_me(character_def* definition);   // slot 43
    virtual void slot44(); virtual void slot45(); virtual void slot46(); virtual void slot47();
    virtual void slot48(); virtual void slot49(); virtual void slot50(); virtual void slot51();
    virtual void slot52(); virtual void slot53(); virtual void slot54(); virtual void slot55();
    virtual void slot56(); virtual void slot57(); virtual void slot58(); virtual void slot59();
    virtual void slot60(); virtual void slot61(); virtual void slot62(); virtual void slot63();
    virtual void slot64(); virtual void slot65(); virtual void slot66(); virtual void slot67();
    virtual void slot68(); virtual void slot69(); virtual void slot70(); virtual void slot71();
    virtual void slot72(); virtual void slot73(); virtual void slot74();
    virtual void get_bound(rect* bound);                  // slot 75
    virtual void slot76(); virtual void slot77(); virtual void slot78(); virtual void slot79();
    virtual void slot80(); virtual void slot81(); virtual void slot82();
    virtual bool goto_frame(int frame);                   // slot 83, returns a value

    void set_cxform(const cxform& color);
    const cxform& get_world_cxform();
    const matrix& get_matrix() const { return *m_matrix; }
    const effect& get_effect() const { return *m_effect; }
    void set_effect(const effect& value);
    const matrix& get_world_matrix();
    void set_matrix(const matrix& value);

    unsigned char unknown12[0x2c - 12];
    weak_ptr<player> m_player;     // +0x2c
    unsigned char unknown34[0x3c - 0x34];
    weak_ptr<character> m_parent;  // +0x3c
    tu_string m_name;              // +0x44
    cxform* m_cxform;              // +0x58
    matrix* m_matrix;              // +0x5c
    effect* m_effect;              // +0x60
    unsigned char unknown64[0xab - 0x64];
    bool m_visible;                // +0xab
    unsigned char unknownAC[0xb8 - 0xac];
    array<character*> m_children;  // +0xb8, sprites only
    unsigned char unknownC8[0xfa - 0xc8];
    bool m_enabled;                // +0xfa
};

tu_string call_method(as_environment* environment, as_object* object, const char* name, const as_value* arguments,
                      int argumentCount);

class sprite_character : public character {
};

class edit_text_character : public character {
public:
    void set_text_value(const tu_string& text, bool html);
};

class bitmap_info {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void layout();   // slot 2
    virtual void unload();   // slot 3
};

class texture_cache {
public:
    void reset();

    unsigned char unknown0[52];
    bitmap_info* m_bitmap;   // +0x34
};

struct glyph_provider {
    glyph_provider(int width, int height, bool option, float scale);

    unsigned char unknown0[16];
    hash<tu_string, smart_ptr<face_entity>, string_hash_functor<tu_string> > faces; // +0x10
    texture_cache* cache;                                                          // +0x14
};

class font_entity;

struct bitmap_glyph_provider {
    bitmap_glyph_provider(int width, int height, bool option);
    virtual ~bitmap_glyph_provider();
    virtual font_entity* get_font_entity_impl(const tu_string& name);

    hash<tu_stringi, smart_ptr<bitmap_font_entity>, stringi_hash_functor<tu_stringi> > fonts; // +0x4
    unsigned char unknown8[4];
    texture_cache* cache;                                                                     // +0xc
};

struct default_bitmap_glyph_provider : bitmap_glyph_provider {
    default_bitmap_glyph_provider(int width, int height, bool option)
        : bitmap_glyph_provider(width, height, option)
    {
    }
    virtual ~default_bitmap_glyph_provider();
    virtual font_entity* get_font_entity_impl(const tu_string& name);
};

struct player_context {
    player_context();

    unsigned char unknown0[12];
    glyph_provider* m_glyph_provider;               // +0xc
    bitmap_glyph_provider* m_bitmap_glyph_provider; // +0x10
    array<player*> m_players;                       // +0x14
    unsigned char unknown24[4];
    glitch::video::IVideoDriver* m_driver;          // +0x28
};

class render_handler {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void set_wire_frame(bool enabled);            // slot 16
    virtual void slot17(); virtual void slot18(); virtual void slot19(); virtual void slot20();
    virtual void slot21(); virtual void slot22(); virtual void slot23(); virtual void slot24();
    virtual void slot25(); virtual void slot26(); virtual void slot27(); virtual void slot28();
    virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void draw_bitmap(const matrix& m, bitmap_info* bitmap, const rect& coords,
                             const rect& uv_coords, rgba color);  // slot 32
    virtual void set_antialiased(bool enable);            // slot 33
    virtual void slot34(); virtual void slot35(); virtual void slot36(); virtual void slot37();
    virtual void slot38(); virtual void slot39();
    virtual void open();                                  // slot 40
    virtual void reset();                                 // slot 41
    virtual void set_orientation(orientation_mode mode);  // slot 42
};

extern render_handler* s_render_handler;

class filter_engine {
public:
    void run(root* target);
    static filter_engine* s_instance;
};

class tu_file {
public:
    tu_file(const char* name, const char* mode);

private:
    unsigned char storage[40];
};

void register_file_opener_callback(tu_file* (*callback)(const char* url));
void register_fscommand_callback(void (*callback)(character* movie, const char* command, const char* arguments));
void register_log_callback(void (*callback)(bool error, const char* message));
void register_texture_loader_callback(glitch::video::ITexture* (*callback)(const char* name, int width, int height));
render_handler* create_render_handler_irrlicht(void* driver);
void standard_method_map_init();
void clears_tag_loaders();
void clear_shared_libs();
void clear_standard_fnames();
void clear_standard_method_map();
void clear_standard_property_map();
void clear_disasm();

}  // namespace gameswf

// ---------------------------------------------------------------------------
// RenderFX and MenuFX

class RenderFX {
public:
    struct Cursor {
        Cursor() { y = 0; x = 0; rotation = 0; buttons = 0; }
        float x, y;
        float rotation;
        int buttons;
    };

    class Event {
    public:
        gameswf::character* character;   // +0
        const char* characterName;       // +4
        unsigned int type;               // +8
        struct {
            float x;
            float y;
            float z;
            int unknown24;
            int unknown28;
            int controller;
        } payload;
        bool consumed;                   // +36
        char characterPath[256];
    };

    class EventListener {
    public:
        virtual void OnEvent(Event& event) = 0;
        virtual void OnFSCommand(const char* command, const char* args) = 0;
        virtual bool CanHandleEvent(Event&) { return true; }
    };

    struct InitializationParameters {
        InitializationParameters()
            : driver(0), textureLoader(0), unknown08(0), outlineWidth(0),
              outlineHeight(0), bitmapWidth(0), bitmapHeight(0), glyphOption(true), scale(1.0f)
        {
        }
        glitch::video::IVideoDriver* driver;                                             // +0
        glitch::video::ITexture* (*textureLoader)(const char* name, int width, int height); // +4
        int unknown08;
        int outlineWidth;
        int outlineHeight;
        int bitmapWidth;
        int bitmapHeight;
        bool glyphOption;
        float scale;
    };

    // 40-byte controller record. Retail keeps out-of-line weak copies of the inline
    // Reset and destructor (as of DepthSearchData's Init and destructor below).
    class Controller {
    public:
        Controller() : enabled(true) { Reset(); }
        __attribute__((noinline)) ~Controller() {}
        __attribute__((noinline)) void Reset()
        {
            first.set_ref(0);
            second.set_ref(0);
            third.set_ref(0);
            fourth.set_ref(0);
            fifth.set_ref(0);
        }

        Cursor last;                                    // +0
        gameswf::smart_ptr<gameswf::character> first;   // +0x10
        gameswf::smart_ptr<gameswf::character> second;  // +0x14
        gameswf::smart_ptr<gameswf::character> third;   // +0x18 cursor
        gameswf::smart_ptr<gameswf::character> fourth;  // +0x1c pending press
        gameswf::smart_ptr<gameswf::character> fifth;   // +0x20 focus
        bool enabled;                                   // +0x24
    };

    class SearchIndex {
    public:
        class Entry;
        ~SearchIndex() { Clear(); }
        void Clear();
        void Init(RenderFX& owner);
        gameswf::character* Find(const char* name);

    private:
        gameswf::hash<gameswf::tu_string, gameswf::array<Entry>*,
                      gameswf::string_hash_functor<gameswf::tu_string> > entries;
    };

    struct DepthSearchEntry {
        DepthSearchEntry() : character(0), path(0) {}
        DepthSearchEntry(gameswf::character* c, const char* p) : character(c), path(p) {}
        gameswf::character* character;
        const char* path;
    };

    // Breadth-first search queue and its per-depth start table.
    struct DepthSearchData {
        __attribute__((noinline)) ~DepthSearchData() {}
        __attribute__((noinline)) void Init(gameswf::character* character, const char* path)
        {
            entries.resize(0);
            depthStarts.resize(0);
            depthStarts.push_back_construct(entries.size());
            entries.push_back_construct(DepthSearchEntry(character, path));
        }

        gameswf::array<int> depthStarts;           // +0
        gameswf::array<DepthSearchEntry> entries;  // +16
    };

    RenderFX();
    virtual ~RenderFX();
    virtual void Load(const char* file, gameswf::player_context* context);
    virtual void Unload();
    virtual void Update(int elapsed, bool render);
    virtual void UpdateCursor(Cursor& cursor, int elapsed);

    static void SetWireFrame(bool enabled);
    void SetEventListener(EventListener* listener);
    Controller* GetController(int index);
    void SetControllerEnabled(int index, bool enabled);
    void SetInputBehavior(int behavior);
    gameswf::root* GetFlashRoot() const;
    gameswf::root* GetRoot() const;
    void SetTextBufferingEnabled(bool enabled);
    void SetRenderCachingEnabled(bool enabled);
    float GetAlpha(gameswf::character* character) const;
    const char* GetText(gameswf::character* character);
    const char* GetText(const char* characterName);
    void GotoFrame(gameswf::character* character, int frame, bool play);
    void GotoFrame(const char* characterName, int frame, bool play);
    bool GotoFrame(gameswf::character* character, const char* label, bool play);
    bool GotoFrame(const char* characterName, const char* label, bool play);
    int GetFrameCount(gameswf::character* character);
    int GetFrameCount(const char* characterName);
    bool IsAnimOver(gameswf::character* character);
    bool IsAnimOver(const char* characterName);
    void FSCommand(const char* command, const char* args);
    bool RegisterDisplayCallback(gameswf::character* character,
                                 void (*callback)(gameswf::render_state&, void*), void* context);
    bool RegisterDisplayCallback(const char* characterName,
                                 void (*callback)(gameswf::render_state&, void*), void* context);
    void SetOrientation(gameswf::orientation_mode mode);
    void SetContext(gameswf::character* character);
    gameswf::player_context* GetContext();
    static void DestroyContext(gameswf::player_context* context);
    static gameswf::player_context* CreateContext(InitializationParameters& parameters);
    gameswf::character* DepthSearch(int depth);
    gameswf::character* Find(const char* name);
    gameswf::character* Find(const char* name, gameswf::character* parent);
    const gameswf::array<gameswf::character*>& FindCharacters(
        gameswf::character* parent, const char* name, int flags);
    static void UnloadTextures(gameswf::player_context* context);
    static void ForceTexturesToVRAM(bool draw, gameswf::player_context* context);
    static void InitializeGlyphTextureCache(int width, int height);
    void TraceHierarchy(gameswf::character* character, int flags, int depth);
    void DBG_TraceContextInformation(gameswf::character* character);
    void SetVisible(const char* characterName, bool visible);
    void SetCursor(const char* characterName, int index);
    void SetText(gameswf::character* character, const char* text, bool html);
    void SetText(const char* characterName, const char* text, bool html);
    void FormatHTML(const char* name, const char* format, ...);
    void FormatText(const char* name, const char* format, ...);
    void FormatHTML(gameswf::character* character, const char* format, ...);
    void FormatText(gameswf::character* character, const char* format, ...);
    static void ClearGlyphTextureCaches(gameswf::player_context* context);
    static void Finalize();
    static void Initialize(InitializationParameters& parameters);
    static void Initialize(glitch::video::IVideoDriver* driver);
    void Render();
    void EndDisplay();
    void BeginDisplay();
    void SetBounds(int left, int top, int right, int bottom, gameswf::scale_mode mode);
    void SetViewport(int x, int y, int width, int height);
    void PreRender();
    void SetColorFilter(gameswf::character* character, int filter, unsigned int color);
    void SetColorFilter(const char* characterName, int filter, unsigned int color);
    void SetColorTransform(gameswf::character* character, unsigned int multiply, unsigned int add);
    void SetColorTransform(const char* characterName, unsigned int multiply, unsigned int add);
    void SetAlpha(const char* characterName, float alpha);
    void SetPosition(gameswf::character* character, int x, int y);
    void SetPosition(const char* characterName, int x, int y);
    static void ClearFonts(gameswf::player_context* context);
    int PreloadGlyphs(unsigned short* glyphs, int count, const char* fontName, int size,
                      bool bold, bool italic, const gameswf::filter* filter);
    int PreloadGlyphs(const char* text, const char* fontName, int size, bool bold, bool italic,
                      const gameswf::filter* filter);
    int PreloadGlyphs(gameswf::character* character);
    void SetLocalVariable(const char* characterName, const char* variable, gameswf::as_value& value);
    void SetMember(const char* characterName, const char* member, gameswf::as_value& value);
    void SetMember(const char* characterName, const char* member, int value);
    void SetMember(const char* characterName, const char* member, const char* value);
    void ReplaceTexture(const char* name, glitch::video::ITexture* texture);
    bool PlayAnim(gameswf::character* character, const char* label, int flags);
    bool PlayAnim(const char* characterName, const char* label, int flags);
    void SetEnabled(gameswf::character* character, bool enabled);
    void SetEnabled(const char* characterName, bool enabled);
    bool InvokeASCallback(gameswf::character* character, const char* name,
                          const gameswf::as_value* arguments = 0, int argumentCount = 0);
    void InvokeASCallback(const char* name, const char* function,
                          const gameswf::as_value* arguments, int count);
    void SendEvent(Event& event);
    bool isInputEnabled() const { return !(inputBehavior & 0x40); }
    void UpdateInput(int buttons, int index);
    void SetFocus(gameswf::character* character, int index);
    void SetFocus(const char* characterName, int index);
    void ResetFocus(int index);
    // Not the same as a plain bit test for the branch estimates: the comparison with a constant counts too.
    bool hasInputBehavior(int flag) const { return (inputBehavior & flag) == flag; }
    SearchIndex* GetSearchIndex();
    void SetTexture(const char* name, glitch::video::ITexture* texture, bool useBounds);

    static gameswf::player_context* s_default_context;

private:
    void CollectCharacters(gameswf::character* parent, const char* name, int flags);

public:
    gameswf::array<gameswf::character*> characters;    // +0x04
    SearchIndex searchIndex;                           // +0x14
    DepthSearchData depthSearch;                       // +0x18
    gameswf::smart_ptr<gameswf::player> player;        // +0x38
    gameswf::smart_ptr<gameswf::root> root;            // +0x3c
    gameswf::character* context;                       // +0x40
    gameswf::tu_string fileName;                       // +0x44
    Controller controllers[4];                         // +0x58
    int inputBehavior;                                 // +0xf8
    EventListener* listener;                           // +0xfc
};

class MenuFX : public RenderFX, public RenderFX::EventListener {
public:
    class State;

    MenuFX();
    virtual void Unload();
    virtual ~MenuFX();
    virtual void Update(int elapsed, bool render);
    virtual void OnEvent(Event& event);
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(Event& event);
    virtual void SetFocusDefault();
    virtual void PushMenu(const char* name);
    virtual void SwitchMenu(const char* name);
    virtual void PopMenu();

    State* topState() const { return stateStack[stateStack.size() - 1]; }
    State* GetCurrentState();
    bool IsStateInStack(State* state);
    State* GetState(const char* name);
    State* GetStateHandler(gameswf::character* character);
    void PopAll();
    void RegisterState(State* state, const char* characterName);
    void RegisterStates(State** states, int count);
    void SetMenu(const char* name, bool push);

    gameswf::array<State*> registeredStates;  // +260
    gameswf::array<State*> stateStack;        // +276
};

class MenuFX::State {
public:
    virtual ~State() {}
    virtual void Create();                         // +8
    virtual void Show();
    virtual void Hide();                           // +16
    virtual void GotFocus();
    virtual void LostFocus();
    virtual void Update();
    virtual void Update(int elapsed);              // +32
    virtual void UpdateBackground();
    virtual void UpdateBackground(int elapsed);
    virtual void OnEvent(Event& event);            // +44
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(Event& event);     // +52

    MenuFX* menu;                                           // +4
    char name[64];                                          // +8
    gameswf::weak_ptr<gameswf::character> firstCharacter;   // +72
    gameswf::weak_ptr<gameswf::character> secondCharacter;  // +80
    int status;                                             // +88
};

// ---------------------------------------------------------------------------
// File-local layout views.

namespace {

// Partial Miami character vtable view relative to the address point.
struct CharacterMethods {
    void (*firstMethods[2])();
    bool (*is)(const void*, int);                                              // +8
    void (*beforeGetBitmapInfo[8])();
    void* (*getBitmapInfo)(gameswf::character*);                               // +44
    void (*beforeSlot22[10])();
    gameswf::character* (*findChild)(gameswf::character*, const gameswf::tu_string&); // +88
};

// Same slot (+88) on a sprite: its ActionScript environment.
struct CharacterEnvironmentMethods {
    void (*firstMethods[22])();
    gameswf::as_environment* (*getEnvironment)(gameswf::character*);         // +88
};

inline const CharacterMethods& characterMethods(const void* object)
{
    return **reinterpret_cast<const CharacterMethods* const*>(object);
}

// Character vtable view for the member set (+28), which takes the name by value.
struct CharacterMemberMethods {
    void (*firstMethods[7])();
    bool (*setMember)(gameswf::character*, gameswf::tu_string, const gameswf::as_value&); // +28
};

// Character vtable view for the frame queries.
struct CharacterAnimationMethods {
    void (*firstMethods[2])();
    bool (*is)(const gameswf::character*, int);
    void (*beforeFrameQueries[75])();
    int (*getCurrentFrame)(const gameswf::character*);
    int (*getFrameCount)(const gameswf::character*);
};

inline const CharacterAnimationMethods& animationMethods(const gameswf::character* character)
{
    return **reinterpret_cast<const CharacterAnimationMethods* const*>(character);
}

// Character vtable view: display callback registration (+340).
struct CharacterDisplayMethods {
    void (*firstMethods[85])();
    void (*registerDisplayCallback)(gameswf::character*,
                                    void (*)(gameswf::render_state&, void*), void*); // +340
};

// Root display-object view: flash root character at +16, text buffering flag at +133.
struct FlashCharacterRoot {
    unsigned char prefix[16];
    gameswf::character* flashRoot;     // +16
    unsigned char unknown20[113];
    bool textBufferingEnabled;         // +133
};

// Views used by the hierarchy trace.
struct TraceCharacterMethods {
    void (*firstMethods[2])();
    bool (*is)(const gameswf::character*, int);                 // +8
    void (*beforePlayState[35])();
    int (*getPlayState)(gameswf::character*);                   // +152
    void (*beforeCurrentFrame[39])();
    int (*getCurrentFrame)(gameswf::character*);                // +312
};

inline const TraceCharacterMethods& traceMethods(const gameswf::character* character)
{
    return **reinterpret_cast<const TraceCharacterMethods* const*>(character);
}

struct TraceCharacterFields {
    unsigned char unknown0[68];
    gameswf::tu_string name;                                    // +68
    unsigned char unknown88[83];
    unsigned char visible;                                      // +171
    unsigned char unknown172;
    unsigned char traceable;                                    // +173
    unsigned char unknown174[10];
    gameswf::array<gameswf::character*> children;               // +184 (sprites)
};

struct TraceRenderFX {
    unsigned char unknown0[60];
    FlashCharacterRoot* root;                                   // +60
};

struct PlayerCacheState {
    char pad0[152];
    bool renderCaching;                // +152
};

struct EditTextStorage {
    unsigned char prefix[328];
    gameswf::tu_string text;           // +328
};

// Fields read when an edit text's glyphs are preloaded. A filter record is 44 bytes.
struct FilterRecord {
    unsigned char bytes[44];
};

struct TextEffectsView {
    unsigned char unknown0[4];
    gameswf::array<FilterRecord> filters;   // +4
};

struct TextFontView {
    unsigned char unknown0[48];
    gameswf::tu_string name;                // +48
    unsigned char unknown68[8];
    bool italic;                            // +76
    bool bold;                              // +77
};

struct TextGlyphView {
    unsigned char unknown0[96];
    TextEffectsView* effects;               // +96
    unsigned char unknown100[228];
    gameswf::tu_string text;                // +328
    unsigned char unknown348[40];
    float textHeight;                       // +388
    TextFontView* font;                     // +392
};

class DisplayRoot {
public:
    explicit DisplayRoot(gameswf::root* root) : m_root(root)
    {
        if (m_root)
            m_root->add_ref();
    }
    ~DisplayRoot()
    {
        if (m_root)
            m_root->drop_ref();
    }
    gameswf::root* get() const { return m_root; }

private:
    gameswf::root* m_root;
};

inline float finiteColor(float value)
{
    return value >= -__FLT_MAX__ && value <= __FLT_MAX__ ? value : 0.0f;
}

// Movie definition view: bitmap list at +0x9c; the root keeps its definition at +0xc.
struct MovieDefinitionView {
    unsigned char unknown0[0x9c];
    gameswf::array<gameswf::bitmap_info*> bitmaps;   // +0x9c
};

struct RootDefinitionView {
    unsigned char unknown0[0xc];
    MovieDefinitionView* definition;         // +0xc
};

// Player view: owning RenderFX at +0x94.
struct PlayerOwnerView {
    unsigned char unknown0[148];
    RenderFX* renderFX;                      // +0x94
};

class BitmapInfoView {
public:
    virtual void method0();
    virtual void method4();
    virtual void method8();
    virtual void method12();
    virtual void method16();
    virtual void method20();
    virtual void method24();
    virtual void method28();
    virtual void setTexture(glitch::video::ITexture* texture); // +32
};

// Root view for ReplaceTexture: its player (+16) has the root movie at vtable +304.
struct RootMovieMethods {
    void (*beforeGetRootMovie[76])();
    gameswf::character* (*getRootMovie)(void*);   // +304
};

struct ReplaceRootView {
    unsigned char unknown0[16];
    void* player;                                 // +16
};

// Mouse-event view of a character: name at +68, mouse flag at +172, enabled at +250.
struct MouseNameString {
    const char* c_str() const
    {
        return m_local.size == -1 ? m_heap.buffer : m_local.buffer;
    }

    union {
        struct {
            signed char size;
            char buffer[15];
        } m_local;
        struct {
            unsigned char unobserved0[12];
            char* buffer;
        } m_heap;
    };
};

class MouseCharacterView {
public:
    virtual void unknownCharacterSlot0();
    virtual void unknownCharacterSlot1();
    virtual bool is(int classId) const;  // slot 2 (+8)

    unsigned char unobserved4[64];
    MouseNameString m_name;       // +68
    unsigned char unobserved84[88];
    bool m_mouseEnabled;          // +172
    unsigned char unobserved173[77];
    bool m_enabled;               // +250
};

// Display list of a sprite (character class 2).
struct SpriteListView {
    unsigned char unknown0[0xb8];
    gameswf::array<gameswf::character*> children;  // +0xb8
};

}  // namespace

// ---------------------------------------------------------------------------
// Strings. The foreign ones were merged by the retail linker into another TU's .rodata.

static const char widgetButtonPrefix[] = "btn";
static const char fileOpenMode[] = "rb";
static const char foundChildFormat[] = "Found child named %s\n";
static const char childSpriteMessage[] = "child is a sprite ...";
static const char deprecatedGlyphCache[] =
    "RenderFX::InitializeGlyphTextureCache(int width, int height) deprecated. "
    "Use RenderFX::Initialize(InitializationParameters& parameters) instead.\n";
static const char deprecatedInitialize[] =
    "RenderFX::Initialize(gameswf::video_driver* videoDriver) deprecated. "
    "Use RenderFX::Initialize(InitializationParameters& parameters) instead.\n";
static const char emptyText[] = "";
static const char disabledAnimation[] = "disabled";
static const char activateAnimation[] = "activated";
static const char focusOutAnimation[] = "focus_out";
static const char hideAnimation[] = "hide";
static const char showAnimation[] = "show";
static const char pressedAnimation[] = "pressed";
static const char releasedAnimation[] = "released";
static const char clickedAnimation[] = "clicked";
static const char focusInAnimation[] = "focus_in";
static const char sendEventFocusIn[] = "on_focus_in";
static const char sendEventFocusOut[] = "on_focus_out";
static const char sendEventClicked[] = "on_clicked";
static const char sendEventPress[] = "onPress";
static const char sendEventRelease[] = "onRelease";
static const char sendEventReleaseOutside[] = "onReleaseOutside";
static const char sendEventRollOver[] = "onRollOver";
static const char sendEventRollOut[] = "onRollOut";
static const char sendEventDragOver[] = "onDragOver";
static const char sendEventDragOut[] = "onDragOut";
static const char missingMenuFormat[] = "menu %s not found";

static char s_stringBuffer[8192] __attribute__((section(".bss")));

static gameswf::tu_file* file_opener(const char* url);
static void fscommand_callback_handler(gameswf::character* movie, const char* command, const char* arguments);
bool CanHandleMouseEvent(gameswf::character* character);

// ---------------------------------------------------------------------------
// Functions, in retail address order.

static void fs_callback(gameswf::character*, const char*, const char*)
{
}

void RenderFX::SetWireFrame(bool enabled)
{
    gameswf::s_render_handler->set_wire_frame(enabled);
}

void RenderFX::SetEventListener(EventListener* listener)
{
    this->listener = listener;
}

RenderFX::Controller* RenderFX::GetController(int index)
{
    return &controllers[index];
}

void RenderFX::SetControllerEnabled(int index, bool enabled)
{
    controllers[index].enabled = enabled;
}

void RenderFX::SetInputBehavior(int behavior)
{
    inputBehavior = behavior;
}

gameswf::root* RenderFX::GetFlashRoot() const
{
    return reinterpret_cast<gameswf::root*>(
        reinterpret_cast<const FlashCharacterRoot*>(root.get())->flashRoot);
}

gameswf::root* RenderFX::GetRoot() const
{
    return root.get();
}

void RenderFX::SetTextBufferingEnabled(bool enabled)
{
    reinterpret_cast<FlashCharacterRoot*>(root.get())->textBufferingEnabled = enabled;
}

void RenderFX::SetRenderCachingEnabled(bool enabled)
{
    reinterpret_cast<PlayerCacheState*>(player.get())->renderCaching = enabled;
}

float RenderFX::GetAlpha(gameswf::character* character) const
{
    return character ? character->m_cxform->channels[3][0] : 0.0f;
}

const char* RenderFX::GetText(gameswf::character* character)
{
    if (character && characterMethods(character).is(character, 32))
        return reinterpret_cast<const EditTextStorage*>(character)->text.c_str();
    return 0;
}

int RenderFX::GetFrameCount(gameswf::character* character)
{
    if (character && animationMethods(character).is(character, 2))
        return animationMethods(character).getFrameCount(character);
    return 0;
}

bool RenderFX::IsAnimOver(gameswf::character* character)
{
    if (!character || !animationMethods(character).is(character, 2))
        return false;

    // Both games make the first pair of calls even though their results are discarded.
    animationMethods(character).getCurrentFrame(character);
    animationMethods(character).getFrameCount(character);
    const int current = animationMethods(character).getCurrentFrame(character);
    return current >= animationMethods(character).getFrameCount(character) - 1;
}

void RenderFX::FSCommand(const char* command, const char* args)
{
    EventListener* listener = this->listener;
    if (listener)
        listener->OnFSCommand(command, args);
}

bool RenderFX::RegisterDisplayCallback(gameswf::character* character,
                                       void (*callback)(gameswf::render_state&, void*), void* context)
{
    if (!character)
        return false;
    reinterpret_cast<const CharacterDisplayMethods*>(*reinterpret_cast<void* const*>(character))
        ->registerDisplayCallback(character, callback, context);
    return true;
}

void RenderFX::SetOrientation(gameswf::orientation_mode mode)
{
    gameswf::s_render_handler->set_orientation(mode);
}

void RenderFX::SetContext(gameswf::character* character)
{
    context = character;
}

gameswf::player_context* RenderFX::GetContext()
{
    return reinterpret_cast<gameswf::player_context*>(context);
}

void MenuFX::OnFSCommand(const char* command, const char* args)
{
    int count = stateStack.m_size;
    if (count > 0) {
        --count;
        stateStack.m_buffer[count]->OnFSCommand(command, args);
    }
}

MenuFX::State* MenuFX::GetCurrentState()
{
    int count = stateStack.m_size;
    if (count <= 0)
        return 0;
    --count;
    return stateStack.m_buffer[count];
}

bool MenuFX::IsStateInStack(State* state)
{
    for (int index = 0; index < stateStack.m_size; ++index) {
        if (stateStack[index] == state)
            return true;
    }
    return false;
}

gameswf::player_context* RenderFX::CreateContext(InitializationParameters& parameters)
{
    gameswf::player_context* context = new (swf::MemHintDefault) gameswf::player_context;
    context->m_glyph_provider = new (swf::MemHintDefault) gameswf::glyph_provider(
        parameters.outlineWidth, parameters.outlineHeight, parameters.glyphOption, parameters.scale);
    context->m_bitmap_glyph_provider = new (swf::MemHintDefault) gameswf::default_bitmap_glyph_provider(
        parameters.bitmapWidth, parameters.bitmapHeight, parameters.glyphOption);
    context->m_driver = parameters.driver;
    return context;
}

void RenderFX::DestroyContext(gameswf::player_context* context)
{
    if (context)
        gameswf::destruct(context);
}

MenuFX::State* MenuFX::GetState(const char* name)
{
    for (int index = 0; index < registeredStates.m_size; ++index) {
        State* state = registeredStates[index];
        if (strcmp(state->name, name) == 0)
            return state;
    }
    return 0;
}

static __attribute__((noinline)) void message_log(const char* text)
{
    if (gameswf::get_verbose_parse()) {
        FILE_* output = &__sF[1];
        fputs(text, output);
        fflush(output);
    }
}

static void log_callback(bool error, const char* message)
{
    if (error) {
        message_log(message);
        fputs(message, &__sF[2]);
        fflush(&__sF[2]);
    } else {
        message_log(message);
    }
}

RenderFX::RenderFX() : context(0), inputBehavior(0), listener(0)
{
}

MenuFX::MenuFX()
{
    SetEventListener(this);
}

// Searches one level of the queue. An entry whose name is the first part of its path either ends the
// search or passes the rest of the path to its children; other entries pass on the whole path.
gameswf::character* RenderFX::DepthSearch(int depth)
{
    int begin = depthSearch.depthStarts[depth];
    int end = depth + 1 < depthSearch.depthStarts.size() ? depthSearch.depthStarts[depth + 1]
                                                         : depthSearch.entries.size();
    depthSearch.depthStarts.push_back_construct(depthSearch.entries.size());

    // Children of one sprite share their path, so its first separator is kept.
    const char* lastPath = 0;
    const char* lastSeparator = 0;
    for (int i = begin; i < end; ++i) {
        DepthSearchEntry& entry = depthSearch.entries[i];
        const char* path = entry.path;
        if (!path)
            return 0;
        const char* separator = lastSeparator;
        if (path != lastPath) {
            lastSeparator = separator = strchr(path, '.');
            if (!separator)
                lastSeparator = separator = path + strlen(path);
        }
        lastPath = path;

        gameswf::character* character = entry.character;
        int length = separator - path;
        const char* childPath = path;
        if (length == character->m_name.size()
            && strncmp(character->m_name.c_str(), path, length) == 0) {
            if (*separator == 0)
                return character;
            childPath = separator + 1;
        }

        if (character->is(2)) {
            const gameswf::array<gameswf::character*>& children =
                reinterpret_cast<SpriteListView*>(character)->children;
            for (int j = 0; j < children.size(); ++j)
                depthSearch.entries.push_back_construct(DepthSearchEntry(children[j], childPath));
        }
    }

    if (depthSearch.depthStarts[depthSearch.depthStarts.size() - 1] == depthSearch.entries.size())
        return 0;
    return DepthSearch(depth + 1);
}

gameswf::character* RenderFX::Find(const char* name, gameswf::character* parent)
{
    if (!parent || !name)
        return 0;
    depthSearch.Init(parent, name);
    return DepthSearch(0);
}

// Collects a character and its descendants. Search flags: 1 skips hidden characters, 2 skips disabled
// sprites, 4 skips characters without a name.
void RenderFX::CollectCharacters(gameswf::character* character, const char* name, int flags)
{
    bool visible = !(flags & 1) || character->m_visible;
    if (character->is(2) && (flags & 2) && !character->m_enabled)
        visible = false;
    if (!visible)
        return;

    if (!name || strstr(character->m_name.c_str(), name)) {
        if (!(flags & 4) || character->m_name.size() != 0)
            characters.push_back_construct(character);
    }

    if (character->is(2)) {
        for (int i = 0; i < character->m_children.size(); ++i)
            CollectCharacters(character->m_children[i], name, flags);
    }
}

const gameswf::array<gameswf::character*>& RenderFX::FindCharacters(
    gameswf::character* parent, const char* name, int flags)
{
    characters.truncate(0);
    CollectCharacters(parent, name, flags);
    return characters;
}

bool CanHandleMouseEvent(gameswf::character* character)
{
    MouseCharacterView* view = reinterpret_cast<MouseCharacterView*>(character);
    if (!view)
        return false;
    if (strstr(view->m_name.c_str(), widgetButtonPrefix)) {
        if (view->is(2))
            return view->m_enabled;
        return true;
    }
    return view->m_mouseEnabled;
}

bool sprite_can_handle_mouse_event_callback(gameswf::character* character)
{
    return CanHandleMouseEvent(character);
}

void RenderFX::UnloadTextures(gameswf::player_context* context)
{
    if (!context)
        context = s_default_context;
    for (int i = 0; i < context->m_players.size(); ++i) {
        MovieDefinitionView* definition =
            reinterpret_cast<RootDefinitionView*>(context->m_players[i]->get_root())->definition;
        for (int j = 0; j < definition->bitmaps.size(); ++j)
            definition->bitmaps[j]->unload();
    }
}

void RenderFX::InitializeGlyphTextureCache(int, int)
{
    gameswf::log_msg(deprecatedGlyphCache);
}

// Logs a character tree. Flag 1 skips invisible or fully transparent characters and flag 8
// skips characters whose +173 byte is clear. Adapted from WCH menufx.cpp.
void RenderFX::TraceHierarchy(gameswf::character* character, int flags, int depth)
{
    if (!character)
        character = reinterpret_cast<const TraceRenderFX*>(this)->root->flashRoot;
    if (depth == 0)
        gameswf::log_msg("Hierarchy:\n");
    const TraceCharacterFields& fields = *reinterpret_cast<const TraceCharacterFields*>(character);
    if ((flags & 1) && (!fields.visible || character->get_world_cxform().channels[3][0] == 0.0f))
        return;
    if ((flags & 8) && !fields.traceable)
        return;

    char indent[256] = {};
    for (int i = 0; i < depth; ++i)
        memcpy(indent + strlen(indent), "   ", 4);

    if (traceMethods(character).is(character, 32)) {
        const char* name = fields.name.c_str();
        const char* text = reinterpret_cast<const EditTextStorage*>(character)->text.c_str();
        gameswf::log_msg("%s edit: '%s' text='%s' @ 0x%x\n", indent, name, text, character);
    } else if (traceMethods(character).is(character, 2)) {
        const char* name = fields.name.c_str();
        int frame = traceMethods(character).getCurrentFrame(character);
        int state = traceMethods(character).getPlayState(character);
        gameswf::log_msg("%s sprite: '%s' f=%d %s @ 0x%x\n", indent, name, frame,
                         state == 0 ? "PLAY" : "STOP", character);
        for (int i = 0; i < fields.children.size(); ++i)
            TraceHierarchy(fields.children.m_buffer[i], flags, depth + 1);
    } else {
        gameswf::log_msg("%s ch: '%s' @ 0x%x\n", indent, fields.name.c_str(), character);
    }
}

void RenderFX::DBG_TraceContextInformation(gameswf::character* character)
{
    const gameswf::array<gameswf::character*>& children = FindCharacters(character, 0, 0);
    for (int i = 0; i < children.size(); ++i) {
        printf(foundChildFormat, children.m_buffer[i]->m_name.c_str());
        gameswf::character* current = children.m_buffer[i];
        if (characterMethods(current).is(current, 2))
            puts(childSpriteMessage);
    }
}

void RenderFX::Unload()
{
    gameswf::render_handler* handler = gameswf::s_render_handler;
    if (handler)
        handler->reset();
    for (int index = 0; index < 4; ++index)
        controllers[index].Reset();
    root.set_ref(0);
    player.set_ref(0);
    fileName.resize(0);
    fileName.invalidate_hash();
    SetContext(0);
}

gameswf::character* RenderFX::Find(const char* name)
{
    gameswf::character* result = Find(name, context);
    if (result)
        return result;

    result = Find(name, reinterpret_cast<FlashCharacterRoot*>(root.get())->flashRoot);
    if (result)
        return result;

    gameswf::as_object* target = root->get_root_movie()->find_target(name);
    if (target && characterMethods(target).is(target, 1))
        result = reinterpret_cast<gameswf::character*>(target);
    return result;
}

bool RenderFX::RegisterDisplayCallback(const char* characterName,
                                       void (*callback)(gameswf::render_state&, void*), void* context)
{
    return RegisterDisplayCallback(Find(characterName), callback, context);
}

bool RenderFX::IsAnimOver(const char* characterName)
{
    gameswf::character* character = Find(characterName);
    return character ? IsAnimOver(character) : 0;
}

int RenderFX::GetFrameCount(const char* characterName)
{
    gameswf::character* character = Find(characterName);
    return character ? GetFrameCount(character) : 0;
}

void RenderFX::GotoFrame(gameswf::character* character, int frame, bool play)
{
    if (character && character->is(2)) {
        character->goto_frame(frame);
        character->set_play_state(!play);
    }
}

void RenderFX::GotoFrame(const char* characterName, int frame, bool play)
{
    gameswf::character* character = Find(characterName);
    if (character)
        GotoFrame(character, frame, play);
}

const char* RenderFX::GetText(const char* characterName)
{
    return GetText(Find(characterName));
}

void RenderFX::SetVisible(const char* characterName, bool visible)
{
    gameswf::character* character = Find(characterName);
    if (character)
        character->m_visible = visible;
}

void RenderFX::SetCursor(const char* characterName, int index)
{
    gameswf::character* character = Find(characterName);
    controllers[index].third.set_ref(character);
}

void RenderFX::SetText(gameswf::character* character, const char* text, bool html)
{
    if (character && characterMethods(character).is(character, 32)) {
        gameswf::tu_string value(text);
        static_cast<gameswf::edit_text_character*>(character)->set_text_value(value, html);
    }
}

void RenderFX::SetText(const char* characterName, const char* text, bool option)
{
    SetText(Find(characterName), text, option);
}

void RenderFX::FormatHTML(const char* name, const char* format, ...)
{
    va_list args;
    __builtin_va_start(args, format);
    vsprintf(s_stringBuffer, format, args);
    SetText(name, s_stringBuffer, true);
}

void RenderFX::FormatText(const char* name, const char* format, ...)
{
    va_list args;
    __builtin_va_start(args, format);
    vsprintf(s_stringBuffer, format, args);
    SetText(name, s_stringBuffer, false);
}

void RenderFX::FormatHTML(gameswf::character* character, const char* format, ...)
{
    va_list args;
    __builtin_va_start(args, format);
    vsprintf(s_stringBuffer, format, args);
    SetText(character, s_stringBuffer, true);
}

void RenderFX::FormatText(gameswf::character* character, const char* format, ...)
{
    va_list args;
    __builtin_va_start(args, format);
    vsprintf(s_stringBuffer, format, args);
    SetText(character, s_stringBuffer, false);
}

void RenderFX::ClearGlyphTextureCaches(gameswf::player_context* context)
{
    if (!context)
        context = s_default_context;
    if (context->m_glyph_provider && context->m_glyph_provider->cache)
        context->m_glyph_provider->cache->reset();
    if (context->m_bitmap_glyph_provider && context->m_bitmap_glyph_provider->cache)
        context->m_bitmap_glyph_provider->cache->reset();
}

void RenderFX::Finalize()
{
    DestroyContext(s_default_context);
    s_default_context = 0;
    if (gameswf::s_render_handler) {
        gameswf::destruct(gameswf::s_render_handler);
        gameswf::s_render_handler = 0;
    }
    gameswf::clears_tag_loaders();
    gameswf::clear_shared_libs();
    gameswf::clear_standard_fnames();
    gameswf::clear_standard_method_map();
    gameswf::clear_standard_property_map();
    gameswf::clear_disasm();
}

void RenderFX::Initialize(InitializationParameters& parameters)
{
    if (s_default_context != 0)
        return;

    gameswf::register_file_opener_callback(file_opener);
    gameswf::register_fscommand_callback(fs_callback);
    if (gameswf::get_verbose_parse())
        gameswf::register_log_callback(log_callback);
    gameswf::register_fscommand_callback(fscommand_callback_handler);

    gameswf::render_handler* handler = gameswf::create_render_handler_irrlicht(parameters.driver);
    gameswf::s_render_handler = handler;
    handler->open();
    handler->set_antialiased(true);

    if (parameters.textureLoader != 0)
        gameswf::register_texture_loader_callback(parameters.textureLoader);
    gameswf::standard_method_map_init();
    s_default_context = CreateContext(parameters);
}

// Deprecated: logs a warning and forwards default InitializationParameters.
void RenderFX::Initialize(glitch::video::IVideoDriver* driver)
{
    gameswf::log_msg(deprecatedInitialize);
    InitializationParameters parameters;
    parameters.driver = driver;
    Initialize(parameters);
}

static gameswf::tu_file* file_opener(const char* url)
{
    return new (swf::MemHintDefault) gameswf::tu_file(url, fileOpenMode);
}

void RenderFX::Render()
{
    DisplayRoot root(player->get_root());
    root.get()->display();
}

void RenderFX::EndDisplay()
{
    DisplayRoot root(player->get_root());
    root.get()->end_display();
}

void RenderFX::BeginDisplay()
{
    DisplayRoot root(player->get_root());
    root.get()->begin_display();
}

void RenderFX::SetBounds(int left, int top, int right, int bottom, gameswf::scale_mode mode)
{
    DisplayRoot root(player->get_root());
    root.get()->set_display_bounds(left, top, right, bottom, mode);
}

void RenderFX::SetViewport(int x, int y, int width, int height)
{
    DisplayRoot root(player->get_root());
    root.get()->set_display_viewport(x, y, width, height);
}

void RenderFX::PreRender()
{
    gameswf::smart_ptr<gameswf::root> root(player->get_root());
    if (!gameswf::filter_engine::s_instance)
        return;
    gameswf::filter_engine::s_instance->run(root.get());
}

// Turns a stage position in pixels into the character's own coordinates (twips).
gameswf::point GetLocalPosition(gameswf::character* character, float x, float y)
{
    gameswf::point input(x * 20.0f, y * 20.0f);
    gameswf::point result;
    gameswf::matrix world = character->get_world_matrix();
    unsigned int storage[6];
    gameswf::matrix& inverse = *new (storage) gameswf::matrix;
    inverse.set_inverse(world);
    inverse.transform(&result, input);
    return result;
}

static inline bool hasFilter(gameswf::character* character, int filter)
{
    if (!character || filter < 0)
        return false;
    return filter < character->get_effect().filters.size();
}

void RenderFX::SetColorFilter(gameswf::character* character, int filter, unsigned int color)
{
    if (!hasFilter(character, filter))
        return;

    gameswf::effect value = character->get_effect();
    gameswf::filter& entry = value.filters[filter];
    switch (entry.type) {
    case 0:
        entry.color[0] = color;
        entry.color[1] = color >> 8;
        entry.color[2] = color >> 16;
        entry.color[3] = color >> 24;
        break;
    case 2:
        entry.color[0] = color;
        entry.color[1] = color >> 8;
        entry.color[2] = color >> 16;
        entry.color[3] = color >> 24;
        break;
    }
    character->set_effect(value);
}

void RenderFX::SetColorFilter(const char* characterName, int filter, unsigned int color)
{
    SetColorFilter(Find(characterName), filter, color);
}

void RenderFX::SetColorTransform(gameswf::character* character, unsigned int multiply, unsigned int add)
{
    if (!character)
        return;

    gameswf::cxform color;
    color.channels[0][0] = finiteColor(static_cast<float>((multiply >> 16) & 255u) / 255.0f);
    color.channels[1][0] = finiteColor(static_cast<float>((multiply >> 8) & 255u) / 255.0f);
    color.channels[2][0] = finiteColor(static_cast<float>(multiply & 255u) / 255.0f);
    color.channels[3][0] = finiteColor(static_cast<float>(multiply >> 24) / 255.0f);
    color.channels[0][1] = finiteColor(static_cast<float>((add >> 16) & 255u));
    color.channels[1][1] = finiteColor(static_cast<float>((add >> 8) & 255u));
    color.channels[2][1] = finiteColor(static_cast<float>(add & 255u));
    color.channels[3][1] = finiteColor(static_cast<float>(add >> 24));
    character->set_cxform(color);
}

void RenderFX::SetColorTransform(const char* characterName, unsigned int multiply, unsigned int add)
{
    SetColorTransform(Find(characterName), multiply, add);
}

void RenderFX::SetAlpha(const char* characterName, float alpha)
{
    gameswf::character* character = Find(characterName);
    if (character) {
        gameswf::cxform color = gameswf::cxform::identity;
        color.channels[3][0] = finiteColor(alpha);
        character->set_cxform(color);
    }
}

// Lays out the glyph caches and every movie's bitmaps, and draws each bitmap once with an
// empty rectangle so that the driver uploads it.
void RenderFX::ForceTexturesToVRAM(bool draw, gameswf::player_context* context)
{
    gameswf::rect bounds;
    bounds.m_x_min = 0.0f;
    bounds.m_y_min = 0.0f;
    bounds.m_x_max = 0.0f;
    bounds.m_y_max = 0.0f;
    gameswf::rect uv;
    uv.m_x_min = 0.0f;
    uv.m_y_min = 0.0f;
    uv.m_x_max = 1.0f;
    uv.m_y_max = 1.0f;
    gameswf::rgba color;
    // Built in place, as in GetLocalPosition: the order of the stores above depends on it.
    unsigned int matrixStorage[6];
    gameswf::matrix& matrix = *new (matrixStorage) gameswf::matrix;

    if (!context)
        context = s_default_context;
    if (gameswf::texture_cache* cache = context->m_glyph_provider->cache)
        cache->m_bitmap->layout();
    if (gameswf::texture_cache* cache = context->m_bitmap_glyph_provider->cache)
        cache->m_bitmap->layout();
    for (int i = 0; i < context->m_players.size(); ++i) {
        gameswf::player* player = context->m_players[i];
        if (draw)
            player->get_root()->begin_display();
        MovieDefinitionView* definition =
            reinterpret_cast<RootDefinitionView*>(player->get_root())->definition;
        for (int j = 0; j < definition->bitmaps.size(); ++j) {
            definition->bitmaps[j]->layout();
            if (draw)
                gameswf::s_render_handler->draw_bitmap(matrix, definition->bitmaps[j], bounds, uv, color);
        }
        if (draw)
            player->get_root()->end_display();
    }
}

// The character's placement matrix is replaced by a pure translation (in twips) that
// takes over the scale and rotation of the old one.
void RenderFX::SetPosition(gameswf::character* character, int x, int y)
{
    if (!character)
        return;

    const gameswf::matrix* original = &character->get_matrix();
    gameswf::matrix placement;
    placement.concatenate_translation(20.0f * x, 20.0f * y);
    placement.set_scale_rotation(original->get_x_scale(), original->get_y_scale(),
                                 original->get_rotation());
    character->set_matrix(placement);
}

void RenderFX::SetPosition(const char* characterName, int x, int y)
{
    SetPosition(Find(characterName), x, y);
}

namespace {
// View of the SearchIndex table: an entry count and an index mask, then the entries.
struct SearchHashEntry {
    int nextInChain;
    unsigned int hashValue;
    unsigned char key[20];
    gameswf::array<RenderFX::SearchIndex::Entry>* second; // +28

    bool isEmpty() const { return nextInChain == -2 || hashValue == 0xffffffffu; }
};

struct SearchHashTable {
    int entryCount;
    int sizeMask;
};

struct SearchHash {
    SearchHashEntry& entry(int index) { return *(reinterpret_cast<SearchHashEntry*>(table + 1) + index); }

    SearchHashTable* table;
};

// After gameswf's hash iterator; first() is its begin().
struct SearchHashIterator {
    SearchHashIterator() {}
    SearchHashIterator(SearchHash* hash, int index) : hash(hash), index(index) {}

    void first(SearchHash* source)
    {
        if (source->table == 0) {
            hash = 0;
            index = 0;
            return;
        }
        hash = source;
        index = 0;
        while (index <= source->table->sizeMask && source->entry(index).isEmpty())
            index++;
    }
    SearchHashEntry* operator->() const { return &hash->entry(index); }
    void operator++()
    {
        if (hash->table->sizeMask >= index) {
            index++;
            while (index <= hash->table->sizeMask && hash->entry(index).isEmpty())
                index++;
        }
    }
    bool isEnd() const { return hash == 0 || hash->table == 0 || index > hash->table->sizeMask; }
    bool operator==(const SearchHashIterator& other) const
    {
        if (isEnd() && other.isEnd())
            return true;
        return hash == other.hash && index == other.index;
    }
    bool operator!=(const SearchHashIterator& other) const { return !(*this == other); }

    SearchHash* hash;
    int index;
};

inline SearchHashIterator searchEnd() { return SearchHashIterator(0, 0); }
}

// Destroys the entry list of every name, then empties the table.
// Header-inline in retail (WEAK). Both ~RenderFX variants call it out of line there; GCC would
// inline it into them and emit no copy, so noinline keeps the calls and the COMDAT.
inline __attribute__((noinline)) void RenderFX::SearchIndex::Clear()
{
    SearchHash* hash = reinterpret_cast<SearchHash*>(&entries);
    SearchHashIterator it;
    for (it.first(hash); it != searchEnd(); ++it)
        gameswf::destruct(it->second);
    entries.clear();
}

void RenderFX::ClearFonts(gameswf::player_context* context)
{
    if (!context)
        context = s_default_context;
    if (gameswf::glyph_provider* glyphs = context->m_glyph_provider) {
        glyphs->faces.clear();
        if (glyphs->cache)
            glyphs->cache->reset();
    }
    if (gameswf::bitmap_glyph_provider* glyphs = context->m_bitmap_glyph_provider) {
        glyphs->fonts.clear();
        if (glyphs->cache)
            glyphs->cache->reset();
    }
    for (int i = 0; i < context->m_players.size(); ++i) {
        RenderFX* movie = reinterpret_cast<PlayerOwnerView*>(context->m_players[i])->renderFX;
        const gameswf::array<gameswf::character*>& characters = movie->FindCharacters(
            reinterpret_cast<FlashCharacterRoot*>(movie->root.get())->flashRoot, 0, 0);
        for (int j = 0; j < characters.size(); ++j) {
            if (characters[j]->is(32)) {
                gameswf::character* character = characters[j];
                gameswf::tu_string empty(emptyText);
                static_cast<gameswf::edit_text_character*>(character)->set_text_value(empty, false);
            }
        }
    }
}

// The body only calls Unload(); the members are then destroyed in reverse order.
RenderFX::~RenderFX()
{
    Unload();
}

namespace gameswf {
// One rasterised character. Its texture reference is dropped inline.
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

class font {
public:
    font(player* owner);
    bool get_glyph(glyph* result, unsigned short code, int size) const;
    void set_bold(bool value) { m_bold = value; }
    void set_italic(bool value) { m_italic = value; }
    void set_name(const tu_string& name) { m_name = name; }

private:
    unsigned char m_unknown0[48];
    tu_string m_name;            // +48
    unsigned char m_unknown68[8];
    bool m_italic;               // +76
    bool m_bold;                 // +77
    unsigned char m_unknown78[58];
};

class glyph_texture_cache {
public:
    struct filter_info {
        unsigned char blur;
        unsigned char blurX;
        unsigned char blurY;
    };
    bool get_glyph_region(unsigned short code, void* data, int size, filter_info& info, rect& bounds);

    unsigned char unknown0[52];
    ref_counted* entity;         // +52
};

class bitmap_glyph_texture_cache {
public:
    bool get_glyph_region(unsigned short code, void* data, int size, rect& bounds);
};
}

// Rasterises every code into the glyph caches. Outline glyphs keep the filter's blur with the texture region.
int RenderFX::PreloadGlyphs(unsigned short* glyphs, int count, const char* fontName, int size,
                            bool bold, bool italic, const gameswf::filter* filter)
{
    gameswf::player* owner = player.get();
    gameswf::smart_ptr<gameswf::font> font(new (swf::MemHintDefault) gameswf::font(owner));
    font->set_bold(bold);
    font->set_italic(italic);
    font->set_name(gameswf::tu_string(fontName));
    gameswf::player_context* context = player->m_context;
    int index = 0;
    for (; index < count; ++index) {
        gameswf::glyph glyph;
        glyph.m_size = size;
        glyph.m_code = glyphs[index];
        if (font->get_glyph(&glyph, glyph.m_code, size)) {
            const bool missing = !context->m_glyph_provider->cache && !context->m_bitmap_glyph_provider->cache;
            if (missing)
                continue;
            gameswf::rect bounds;
            gameswf::glyph_texture_cache* outlines =
                reinterpret_cast<gameswf::glyph_texture_cache*>(context->m_glyph_provider->cache);
            if (glyph.m_resource == outlines->entity) {
                gameswf::glyph_texture_cache::filter_info info;
                info.blur = 0;
                info.blurX = 0;
                info.blurY = 0;
                if (filter) {
                    if (filter->type == 2) {
                        info.blur = filter->blurX > filter->blurY
                            ? static_cast<unsigned char>(static_cast<unsigned int>(filter->blurX))
                            : static_cast<unsigned char>(static_cast<unsigned int>(filter->blurY));
                    } else if (static_cast<unsigned int>(filter->type) <= 1) {
                        info.blurX = static_cast<unsigned int>(filter->blurX);
                        info.blurY = static_cast<unsigned int>(filter->blurY);
                    }
                }
                reinterpret_cast<gameswf::glyph_texture_cache*>(context->m_glyph_provider->cache)
                    ->get_glyph_region(glyph.m_code, glyph.m_data, glyph.m_size, info, bounds);
            } else {
                reinterpret_cast<gameswf::bitmap_glyph_texture_cache*>(context->m_bitmap_glyph_provider->cache)
                    ->get_glyph_region(glyph.m_code, glyph.m_data, glyph.m_size, bounds);
            }
        }
    }
    return index;
}

int RenderFX::PreloadGlyphs(const char* text, const char* fontName, int size, bool bold,
                            bool italic, const gameswf::filter* filter)
{
    gameswf::array<unsigned short> glyphs;
    while (unsigned int codePoint = gameswf::decode_next_unicode_character(&text))
        glyphs.push_back_construct(codePoint);
    int result = 0;
    if (glyphs.size() > 0)
        result = PreloadGlyphs(&glyphs[0], glyphs.size(), fontName, size, bold, italic, filter);
    return result;
}

int RenderFX::PreloadGlyphs(gameswf::character* character)
{
    if (!character)
        character = reinterpret_cast<FlashCharacterRoot*>(root.get())->flashRoot;
    const gameswf::array<gameswf::character*>& found = FindCharacters(character, 0, 0);
    for (int i = 0; i < found.size(); ++i) {
        if (characterMethods(found[i]).is(found[i], 32)) {
            TextGlyphView* text = reinterpret_cast<TextGlyphView*>(found[i]);
            for (int j = 0; j < text->effects->filters.size(); ++j) {
                const gameswf::filter* filter =
                    reinterpret_cast<const gameswf::filter*>(&text->effects->filters[j]);
                gameswf::tu_string plain(text->text);
                gameswf::removeHTML(plain);
                PreloadGlyphs(plain.c_str(), text->font->name.c_str(), static_cast<int>(text->textHeight / 20.0f),
                              text->font->bold, text->font->italic, filter);
            }
            gameswf::tu_string plain(text->text);
            gameswf::removeHTML(plain);
            PreloadGlyphs(plain.c_str(), text->font->name.c_str(), static_cast<int>(text->textHeight / 20.0f),
                          text->font->bold, text->font->italic, 0);
        }
    }
    return 1;
}

// One indexed character with its dotted path from the root.
class RenderFX::SearchIndex::Entry {
public:
    gameswf::character* character;
    char path[256];
};

gameswf::character* RenderFX::SearchIndex::Find(const char* name)
{
    char component[128];
    const int nameLength = strlen(name);
    const char* const nameEnd = name + nameLength;
    const char* suffix = strrchr(name, '.');
    suffix = suffix ? suffix + 1 : name;
    gameswf::tu_string key(suffix, nameEnd - suffix);
    gameswf::array<Entry>* candidates;
    if (!entries.get(key, &candidates))
        return 0;
    for (int i = 0; i < candidates->size(); ++i) {
        Entry& entry = (*candidates)[i];
        const char* remainingPath = entry.path;
        const char* part = name;
        for (;;) {
            const char* end = strchr(part, '.');
            if (!end)
                end = nameEnd;
            const int length = end - part;
            memcpy(component, part, length);
            component[length] = 0;
            const char* match = strstr(remainingPath, component);
            if (!match)
                break;
            remainingPath = match + length;
            part += length + 1;
            if (*remainingPath == 0)
                return entry.character;
        }
    }
    return 0;
}

void RenderFX::SetLocalVariable(const char* characterName, const char* variable, gameswf::as_value& value)
{
    gameswf::tu_string variableName(variable);
    gameswf::character* character = Find(characterName);
    if (!character)
        character = reinterpret_cast<gameswf::character*>(
            root->get_root_movie()->find_target(characterName));
    if (character && characterMethods(character).is(character, 2))
        (*reinterpret_cast<const CharacterEnvironmentMethods* const*>(character))
            ->getEnvironment(character)->set_local(variableName, value);
}

void RenderFX::SetMember(const char* characterName, const char* member, gameswf::as_value& value)
{
    gameswf::tu_string memberName(member);
    gameswf::character* character = Find(characterName);
    if (!character)
        character = reinterpret_cast<gameswf::character*>(
            root->get_root_movie()->find_target(characterName));
    if (character)
        (*reinterpret_cast<const CharacterMemberMethods* const*>(character))
            ->setMember(character, memberName, value);
}

void RenderFX::SetMember(const char* characterName, const char* member, int value)
{
    gameswf::as_value memberValue(value);
    SetMember(characterName, member, memberValue);
}

void RenderFX::SetMember(const char* characterName, const char* member, const char* value)
{
    gameswf::as_value memberValue(value);
    SetMember(characterName, member, memberValue);
}

void RenderFX::ReplaceTexture(const char* name, glitch::video::ITexture* texture)
{
    void* rootPlayer = reinterpret_cast<ReplaceRootView*>(root.get())->player;
    gameswf::character* movie =
        (*reinterpret_cast<const RootMovieMethods* const*>(rootPlayer))->getRootMovie(rootPlayer);
    if (movie && characterMethods(movie).is(movie, 8)) {
        gameswf::tu_string childName(name);
        gameswf::character* child = characterMethods(movie).findChild(movie, childName);
        if (child && characterMethods(child).is(child, 33))
            static_cast<BitmapInfoView*>(characterMethods(child).getBitmapInfo(child))->setTexture(texture);
    }
}

// Creates the player, points it at the file's directory and loads the movie.
void RenderFX::Load(const char* name, gameswf::player_context* context)
{
    if (!context)
        context = s_default_context;

    fileName = name;
    player.set_ref(new (swf::MemHintDefault) gameswf::player(context));
    player->m_renderFX = this;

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
    SetContext(reinterpret_cast<FlashCharacterRoot*>(root.get())->flashRoot);
}

// Jumps a sprite to a frame label and, if the label exists, plays or stops it there.
bool RenderFX::GotoFrame(gameswf::character* character, const char* label, bool play)
{
    if (!character)
        return false;
    gameswf::character* sprite = character->is(2) ? character : 0;
    if (sprite && sprite->goto_labeled_frame(label)) {
        sprite->set_play_state(!play);
        return true;
    }
    return false;
}

bool RenderFX::PlayAnim(gameswf::character* character, const char* label, int)
{
    return GotoFrame(character, label, true);
}

// Skips the state animations while bit 6 of the input behavior word is set.
void RenderFX::SetEnabled(gameswf::character* character, bool enabled)
{
    if (!character || !animationMethods(character).is(character, 2))
        return;

    if (character->m_enabled != enabled && !(inputBehavior & 0x40)) {
        if (enabled) {
            if (!PlayAnim(character, activateAnimation, 0))
                PlayAnim(character, focusOutAnimation, 0);
        } else {
            PlayAnim(character, disabledAnimation, 0);
        }
    }
    character->m_enabled = enabled;
}

void RenderFX::SetEnabled(const char* characterName, bool enabled)
{
    SetEnabled(Find(characterName), enabled);
}

bool RenderFX::GotoFrame(const char* characterName, const char* label, bool play)
{
    return GotoFrame(Find(characterName), label, play);
}

bool RenderFX::PlayAnim(const char* characterName, const char* label, int)
{
    return GotoFrame(characterName, label, true);
}

void MenuFX::PopAll()
{
    if (stateStack.m_size > 0) {
        do {
            int index = stateStack.m_size;
            --index;
            stateStack.m_buffer[index]->Hide();
            index = stateStack.m_size;
            --index;
            stateStack.m_buffer[index]->status = 2;
            stateStack.resize(stateStack.m_size - 1);
        } while (stateStack.m_size > 0);
    }

    SetContext(reinterpret_cast<FlashCharacterRoot*>(root.get())->flashRoot);
}

void MenuFX::Unload()
{
    RenderFX::Unload();
    controllers[0].Reset();
    controllers[1].Reset();
    controllers[2].Reset();
    controllers[3].Reset();
    registeredStates.resize(0);
    stateStack.resize(0);
}

MenuFX::~MenuFX()
{
}

// Calls an ActionScript method in the environment of a sprite. For other characters the parent has to be a sprite.
bool RenderFX::InvokeASCallback(gameswf::character* character, const char* name,
                                const gameswf::as_value* arguments, int argumentCount)
{
    if (!character)
        return false;
    gameswf::character* sprite = character;
    if (!character->is(2)) {
        bool valid = character->m_parent.get_ptr() != 0;
        if (valid)
            valid = character->m_parent.get_ptr()->is(2);
        sprite = valid ? character->m_parent.get_ptr() : 0;
    }
    if (!sprite)
        return false;
    reinterpret_cast<gameswf::ref_counted*>(character)->add_ref();
    gameswf::call_method(sprite->get_environment(), reinterpret_cast<gameswf::as_object*>(character), name, arguments,
                         argumentCount);
    reinterpret_cast<gameswf::ref_counted*>(character)->drop_ref();
    return true;
}

// Whether there is a character and it is a sprite.
static inline bool isSprite(gameswf::character* character)
{
    return character && character->is(2);
}

// Moves a controller's focus. The old sprite hears "focus out" and the new one "focus in" unless input
// is disabled (bit 0x40). A character that cannot handle the event does not keep the focus.
void RenderFX::SetFocus(gameswf::character* character, int index)
{
    Event event;
    gameswf::character* previous = controllers[index].first.get();
    if (previous == character)
        return;
    if (isInputEnabled() && isSprite(previous) && previous->m_enabled) {
        PlayAnim(previous, focusOutAnimation, 0);
        event.payload.y = 0.0f;
        event.payload.x = 0.0f;
        event.payload.z = 0.0f;
        event.payload.unknown24 = 0;
        event.type = 1;
        event.character = previous;
        event.characterName = previous->m_name.c_str();
        event.characterPath[0] = 0;
        event.payload.unknown28 = 0;
        event.consumed = false;
        event.payload.controller = index;
        SendEvent(event);
    }
    controllers[index].first.set_ref(character);
    if (!isInputEnabled())
        return;
    if (!character)
        return;
    event.payload.y = 0.0f;
    event.payload.x = 0.0f;
    event.payload.z = 0.0f;
    event.payload.unknown24 = 0;
    event.type = 0;
    event.character = character;
    event.characterName = character->m_name.c_str();
    event.characterPath[0] = 0;
    event.payload.unknown28 = 0;
    event.consumed = false;
    event.payload.controller = index;
    if (listener->CanHandleEvent(event)) {
        PlayAnim(character, focusInAnimation, 0);
        SendEvent(event);
    } else {
        controllers[index].first.set_ref(0);
    }
}

// Notifies the listener and, unless the event was consumed, forwards it to ActionScript.
void RenderFX::SendEvent(Event& event)
{
    listener->OnEvent(event);
    if (event.consumed)
        return;
    switch (event.type) {
    case 0:
        InvokeASCallback(event.character, sendEventFocusIn);
        break;
    case 1:
        InvokeASCallback(event.character, sendEventFocusOut);
        break;
    case 2:
        InvokeASCallback(event.character, sendEventClicked);
        break;
    case 4:
        InvokeASCallback(event.character, sendEventPress);
        break;
    case 6:
        InvokeASCallback(event.character, sendEventRelease);
        break;
    case 7:
        InvokeASCallback(event.character, sendEventReleaseOutside);
        break;
    case 8:
        InvokeASCallback(event.character, sendEventRollOver);
        break;
    case 9:
        InvokeASCallback(event.character, sendEventRollOut);
        break;
    case 10:
        InvokeASCallback(event.character, sendEventDragOver);
        break;
    case 11:
        InvokeASCallback(event.character, sendEventDragOut);
        break;
    }
}

void RenderFX::ResetFocus(int index)
{
    SetFocus(static_cast<gameswf::character*>(0), index);
    controllers[index].fifth.set_ref(0);
}

void MenuFX::SetFocusDefault()
{
    const gameswf::array<gameswf::character*>& buttons =
        FindCharacters(context, widgetButtonPrefix, 3);
    if (buttons.m_size > 0)
        SetFocus(buttons.m_buffer[0], 0);
    else
        ResetFocus(0);
}

void RenderFX::SetFocus(const char* characterName, int index)
{
    SetFocus(Find(characterName), index);
}

// The nearest button found so far in one direction.
struct NearestCharacter {
    float distance;
    gameswf::character* character;
};

// Reports the pressed buttons to the listener, moves the focus to the nearest button in the
// pressed direction (the other axis weighs ten times more), and starts the click animation.
void RenderFX::UpdateInput(int buttons, int index)
{
    gameswf::character* focused = controllers[index].first.get();
    if (!focused)
        return;
    gameswf::smart_ptr<gameswf::character> current(focused);
    if (!buttons)
        return;
    gameswf::character* clicked = controllers[index].fourth.get();
    if (clicked)
        return;

    Event event;
    event.payload.y = 0.0f;
    event.payload.x = 0.0f;
    event.payload.z = 0.0f;
    event.payload.unknown24 = 0;
    event.character = current.get();
    event.type = 3;
    event.characterName = current->m_name.c_str();
    event.characterPath[0] = 0;
    event.consumed = false;
    event.payload.unknown28 = buttons;
    event.payload.controller = index;
    SendEvent(event);
    if (event.consumed)
        return;

    float weightX, weightY;
    float originX, originY;
    // Built in place, as in GetLocalPosition: the order of the loads below depends on it.
    unsigned int storage[6];
    const gameswf::matrix& world = *new (storage) gameswf::matrix(current->get_world_matrix());
    originX = world.m_[0].v[2];
    originY = world.m_[1].v[2];
    const bool horizontal = (buttons & 12) != 0;
    weightX = horizontal ? 1.0f : 10.0f;
    weightY = ((buttons & 1) || (buttons & 2)) ? 1.0f : 10.0f;
    const gameswf::array<gameswf::character*>& candidates = FindCharacters(context, widgetButtonPrefix, 3);
    // The order of these four decides their stack slots.
    NearestCharacter up = {2147483648.0f, 0};
    NearestCharacter down = {2147483648.0f, 0};
    NearestCharacter right = {2147483648.0f, 0};
    NearestCharacter left = {2147483648.0f, 0};
    for (int i = 0; i < candidates.size(); ++i) {
        gameswf::character* candidate = candidates.m_buffer[i];
        gameswf::matrix matrix = candidate->get_world_matrix();
        const float dx = (matrix.m_[0].v[2] - originX) * weightX;
        const float dy = (matrix.m_[1].v[2] - originY) * weightY;
        const float distance = dx * dx + dy * dy;
        if (dy < 0.0f && __builtin_fabsf(dy) > 0.0f && distance < up.distance) {
            up.distance = distance;
            up.character = candidate;
        }
        if (dy > 0.0f && __builtin_fabsf(dy) > 0.0f && distance < down.distance) {
            down.distance = distance;
            down.character = candidate;
        }
        if (dx < 0.0f && __builtin_fabsf(dx) > 0.0f && distance < left.distance) {
            left.distance = distance;
            left.character = candidate;
        }
        if (dx > 0.0f && __builtin_fabsf(dx) > 0.0f && distance < right.distance) {
            right.distance = distance;
            right.character = candidate;
        }
    }

    // Inferred: the pressed directions are kept in named bools. They leave no code, but the SSA names
    // they release order the variables of the loop above.
    bool pressedUp = (buttons & 1) != 0;
    if (pressedUp) {
        if (up.character) {
            SetFocus(up.character, index);
            return;
        }
    }
    bool pressedDown = (buttons & 2) != 0;
    if (pressedDown) {
        if (down.character) {
            SetFocus(down.character, index);
            return;
        }
    }
    bool pressedLeft = (buttons & 4) != 0;
    if (pressedLeft) {
        if (left.character) {
            SetFocus(left.character, index);
            return;
        }
    }
    bool pressedRight = (buttons & 8) != 0;
    if (pressedRight) {
        if (right.character) {
            SetFocus(right.character, index);
            return;
        }
    }
    bool pressedAction = (buttons & 16) != 0;
    if (pressedAction && listener && !(inputBehavior & 0x40)) {
        PlayAnim(current.get(), clickedAnimation, 0);
        controllers[index].fourth.set_ref(current.get());
    }
}

// Inferred: the references of UpdateCursor have a type of their own. With smart_ptr<character> GCC counts their
// destructor calls together with those of UpdateInput, and no longer inlines the destructor there in the early pass.
template <class T>
class CursorReference {
public:
    CursorReference(T* value) : m_ptr(value)
    {
        if (m_ptr)
            ((const gameswf::ref_counted*)m_ptr)->add_ref();
    }
    ~CursorReference()
    {
        if (m_ptr)
            ((gameswf::ref_counted*)m_ptr)->drop_ref();
    }
    T* get() const { return m_ptr; }
    T* operator->() const { return m_ptr; }

private:
    T* m_ptr;
};

// Starts a cursor event for a character with an empty payload.
static inline void beginEvent(RenderFX::Event& event, gameswf::character* character, unsigned int type)
{
    event.payload.y = 0.0f;
    event.payload.x = 0.0f;
    event.payload.z = 0.0f;
    event.payload.unknown24 = 0;
    event.type = type;
    event.character = character;
    event.characterName = character->m_name.c_str();
    event.characterPath[0] = 0;
    event.payload.unknown28 = 0;
    event.consumed = false;
}

// Inferred: trace, CursorTrace and testCursor. They follow only from the branch estimates that retail's block order needs; retail holds no
// trace of these names. GCC inlines the empty function after it has estimated the branches,
// so a call leaves no code but makes its branch less likely.
static inline void trace(void (*event)())
{
    event();
}

template <typename T>
struct CursorTrace {
    static void event() {}
    // A controller takes cursor input unless it is disabled, has no context, or waits for an animation.
    static bool isActive(const RenderFX* movie, int index)
    {
        if (movie->controllers[index].enabled) {
            trace(CursorTrace::event);
            if (!movie->context)
                return false;
            return !((movie->inputBehavior & 0x20) && movie->controllers[index].fourth.get());
        }
        return false;
    }
};
extern template struct CursorTrace<int>;

static inline bool testCursor(bool (*test)(const RenderFX*, int), const RenderFX* movie, int index)
{
    return test(movie, index);
}

// Inferred: with plain operands GCC joins the three button flags of UpdateCursor without branches.
static inline bool isDown(int buttons)
{
    return buttons != 0;
}

// Applies a cursor state to one controller: moves the cursor clip, finds the character under the
// cursor, and turns the changes of button and hit into focus, roll, drag, press and release events.
void RenderFX::UpdateCursor(Cursor& cursor, int index)
{
    if (static_cast<unsigned int>(index) >= 4)
        return;

    const float lastY = controllers[index].last.y;
    const float lastX = controllers[index].last.x;
    const int lastButtons = controllers[index].last.buttons;
    controllers[index].last = cursor;

    const float cursorY = cursor.y;
    const float cursorX = cursor.x;
    gameswf::point position(cursorX, cursorY);
    root->set_mouse(position);
    root->m_controller = index;
    root->screen_to_logical(position);
    const float x = position.x;
    const float y = position.y;

    if (controllers[index].third.get()) {
        gameswf::matrix matrix;
        matrix.concatenate_translation(x * 20.0f, y * 20.0f);
        // Inferred: both scales are the 1.0 of the identity matrix, and GCC folds them to that constant.
        // With literals the calls are the same, but the event 10 test below compares its operands the
        // other way round, because GCC 4.4 orders them by the numbers of its temporaries. This form was
        // chosen for that effect only and is no evidence of the original source.
        matrix.set_scale_rotation(matrix.m_[0].v[0], matrix.m_[1].v[1], cursor.rotation);
        controllers[index].third->set_matrix(matrix);
    }

    if (testCursor(CursorTrace<int>::isActive, this, index)) {
        root->notify_mouse_state(static_cast<int>(x), static_cast<int>(y), 0);

        const bool pressed = isDown(cursor.buttons) && !isDown(lastButtons);
        const bool released = !isDown(cursor.buttons) && isDown(lastButtons);
        const bool moved = isDown(cursor.buttons) && (cursor.x != lastX || cursor.y != lastY);

        CursorReference<gameswf::character> target((inputBehavior & 4)
            ? CursorReference<gameswf::character>(root->m_flash_root)
            : CursorReference<gameswf::character>(context));
        CursorReference<gameswf::character> hit(target->get_topmost_mouse_entity(x * 20.0f, y * 20.0f));
        CursorReference<gameswf::character> previous(controllers[index].first.get());

        if (!controllers[index].fifth.get()) {
            const int behavior = inputBehavior;
            const bool ignoresHover = (behavior & 0x10) != 0;
            // The | is inferred from retail's branches.
            if ((pressed | !ignoresHover) || (ignoresHover && (behavior & 0x80) && hit.get()))
                SetFocus(hit.get(), index);
        } else {
            if ((inputBehavior & 0x80) && hit.get())
                SetFocus(hit.get(), index);
        }
        if (pressed || released) {
            if (controllers[index].first.get() != controllers[index].fourth.get())
                controllers[index].fourth.set_ref(0);
        }
        if (controllers[index].fifth.get() && !CanHandleMouseEvent(controllers[index].fifth.get()))
            controllers[index].fifth.set_ref(0);

        if (previous.get() != controllers[index].first.get()) {
            if (controllers[index].second.get() && CanHandleMouseEvent(controllers[index].second.get())) {
                const gameswf::point point = GetLocalPosition(controllers[index].second.get(), x, y);
                Event event;
                beginEvent(event, controllers[index].second.get(), 9);
                event.payload.controller = index;
                event.payload.unknown24 = cursor.buttons;
                event.payload.x = point.x;
                event.payload.y = point.y;
                if (listener->CanHandleEvent(event))
                    SendEvent(event);
            }
            if (hit.get() && CanHandleMouseEvent(hit.get())) {
                const gameswf::point point = GetLocalPosition(hit.get(), x, y);
                Event event;
                beginEvent(event, hit.get(), 8);
                event.payload.controller = index;
                event.payload.unknown24 = cursor.buttons;
                event.payload.x = point.x;
                event.payload.y = point.y;
                if (listener->CanHandleEvent(event))
                    SendEvent(event);
            }
        }

        if (moved && controllers[index].first.get()) {
            if (controllers[index].first.get() == controllers[index].second.get()
                && hit.get() != controllers[index].first.get()
                && CanHandleMouseEvent(controllers[index].first.get())) {
                Event event;
                beginEvent(event, controllers[index].first.get(), 11);
                event.payload.controller = index;
                const gameswf::point point = GetLocalPosition(controllers[index].first.get(), x, y);
                event.payload.unknown24 = cursor.buttons;
                event.payload.x = point.x;
                event.payload.y = point.y;
                if (listener->CanHandleEvent(event))
                    SendEvent(event);
            }
            if (controllers[index].second.get() != controllers[index].first.get()
                && hit.get() == controllers[index].first.get()
                && CanHandleMouseEvent(controllers[index].first.get())) {
                Event event;
                beginEvent(event, controllers[index].first.get(), 10);
                event.payload.controller = index;
                const gameswf::point point = GetLocalPosition(controllers[index].first.get(), x, y);
                event.payload.unknown24 = cursor.buttons;
                event.payload.x = point.x;
                event.payload.y = point.y;
                if (listener->CanHandleEvent(event))
                    SendEvent(event);
            }
        }
        controllers[index].second.set_ref(hit.get());

        CursorReference<gameswf::character> focus(controllers[index].first.get());
        if (focus.get() && CanHandleMouseEvent(focus.get())) {
            const gameswf::point input(x * 20.0f, y * 20.0f);
            gameswf::point point;
            const gameswf::matrix world = focus->get_world_matrix();
            gameswf::matrix inverse;
            inverse.set_inverse(world);
            inverse.transform(&point, input);
            if (pressed) {
                if (!(inputBehavior & 1) && !hit.get()) {
                    ResetFocus(index);
                } else {
                    if (!(inputBehavior & 0x40))
                        PlayAnim(focus.get(), pressedAnimation, 0);
                    Event event;
                    beginEvent(event, focus.get(), 4);
                    event.payload.controller = index;
                    event.payload.unknown24 = cursor.buttons;
                    event.payload.x = point.x;
                    event.payload.y = point.y;
                    SendEvent(event);
                    controllers[index].fifth.set_ref(focus.get());
                }
            } else if (released) {
                if (!(inputBehavior & 1) && hit.get() != focus.get()) {
                    Event event;
                    beginEvent(event, focus.get(), 7);
                    event.payload.controller = index;
                    event.payload.unknown24 = cursor.buttons;
                    event.payload.x = point.x;
                    event.payload.y = point.y;
                    SendEvent(event);
                    ResetFocus(index);
                } else {
                    Event event;
                    beginEvent(event, focus.get(), 6);
                    event.payload.controller = index;
                    event.payload.unknown24 = cursor.buttons;
                    event.payload.x = point.x;
                    event.payload.y = point.y;
                    if (listener->CanHandleEvent(event)) {
                        bool animated = false;
                        if (!(inputBehavior & 0x40)) {
                            animated = PlayAnim(focus.get(), releasedAnimation, 0);
                            if (!animated)
                                animated = PlayAnim(focus.get(), clickedAnimation, 0);
                        }
                        SendEvent(event);
                        if (animated) {
                            controllers[index].fourth.set_ref(focus.get());
                        } else {
                            Event click;
                            beginEvent(click, focus.get(), 2);
                            click.payload.controller = index;
                            click.payload.x = point.x;
                            click.payload.y = point.y;
                            SendEvent(click);
                        }
                    }
                }
                controllers[index].fifth.set_ref(0);
            } else if (moved) {
                if (!(inputBehavior & 0x40)) {
                    Event event;
                    beginEvent(event, focus.get(), 5);
                    event.payload.controller = index;
                    event.payload.unknown24 = cursor.buttons;
                    event.payload.x = point.x;
                    event.payload.y = point.y;
                    SendEvent(event);
                }
                controllers[index].fifth.set_ref(focus.get());
            } else if (!(inputBehavior & 1) && !hit.get() && !controllers[index].fifth.get()) {
                ResetFocus(index);
            }
        }
    }
}

// Advances the root movie and, unless input is disabled (bit 0x40), sends a "clicked"
// event for every controller whose pending press character finished playing.
void RenderFX::Update(int elapsed, bool render)
{
    DisplayRoot root(player->get_root());
    root.get()->advance(elapsed / 1000.0f, render);
    if (!(inputBehavior & 0x40)) {
        for (int index = 0; index < 4; ++index) {
            gameswf::character* pressed = controllers[index].fourth.get();
            if (pressed && pressed->get_play_state() == 1) {
                Event event;
                event.character = controllers[index].fourth.get();
                event.payload.y = 0.0f;
                event.payload.x = 0.0f;
                event.payload.z = 0.0f;
                event.payload.unknown24 = 0;
                event.type = 2;
                event.characterName = event.character->m_name.c_str();
                event.characterPath[0] = 0;
                event.payload.unknown28 = 0;
                event.consumed = false;
                event.payload.controller = index;
                SendEvent(event);
                controllers[index].fourth.set_ref(0);
            }
        }
    }
}

void RenderFX::InvokeASCallback(const char* name, const char* function, const gameswf::as_value* arguments, int count)
{
    InvokeASCallback(Find(name), function, arguments, count);
}

// Updates the menu on top of the stack and the background of the others. A closed menu whose animation has
// ended is hidden, unless a controller still holds a pressed character.
void MenuFX::Update(int elapsed, bool render)
{
    RenderFX::Update(elapsed, render);
    if (stateStack.size() > 0)
        stateStack[stateStack.size() - 1]->Update(elapsed);
    for (int index = stateStack.size() - 2; index >= 0; --index) {
        if (stateStack[index]->firstCharacter->m_visible)
            stateStack[index]->UpdateBackground(elapsed);
    }
    for (int index = 0; index < registeredStates.size(); ++index) {
        State* state = registeredStates[index];
        if (state->status != 2 || state->firstCharacter.get_ptr_kept()->get_play_state() != 1 ||
            !registeredStates[index]->firstCharacter.get_ptr_reset()->m_visible)
            continue;
        bool pressed = false;
        for (int controller = 0; controller < 4; ++controller) {
            if (controllers[controller].fourth.get()) {
                pressed = true;
                break;
            }
        }
        if (!pressed)
            registeredStates[index]->firstCharacter.get_ptr_kept()->m_visible = false;
    }
}

static void fscommand_callback_handler(gameswf::character* movie, const char* command, const char* arguments)
{
    movie->m_player.get_ptr_inline()->m_renderFX->FSCommand(command, arguments);
}

// Topmost state on the stack whose character is the given one or one of its parents.
MenuFX::State* MenuFX::GetStateHandler(gameswf::character* character)
{
    for (int index = stateStack.size() - 1; index >= 0; --index) {
        gameswf::character* current = character;
        while (current) {
            if (stateStack[index]->firstCharacter.get_ptr_inline() == current)
                return stateStack[index];
            current = current->m_parent.get_ptr_inline();
        }
    }
    return GetCurrentState();
}

bool MenuFX::CanHandleEvent(Event& event)
{
    if (stateStack.m_size > 0)
        return GetStateHandler(event.character)->CanHandleEvent(event);
    return true;
}

void MenuFX::OnEvent(Event& event)
{
    if (stateStack.m_size > 0)
        GetStateHandler(event.character)->OnEvent(event);
}

// Files every named character under its name, with the dotted path from the root.
void RenderFX::SearchIndex::Init(RenderFX& owner)
{
    Clear();
    const gameswf::array<gameswf::character*>& characters = owner.FindCharacters(owner.context, 0, 4);
    for (int i = 0; i < characters.size(); ++i) {
        gameswf::character* character = characters[i];
        if (character->m_name.size() > 0) {
            gameswf::array<Entry>* list = 0;
            const int index = entries.find_index(character->m_name);
            if (index >= 0) {
                list = reinterpret_cast<SearchHash&>(entries).entry(index).second;
            } else {
                list = new (swf::MemHintDefault) gameswf::array<Entry>();
                entries.add(character->m_name, list);
            }
            Entry entry;
            memset(&entry, 0, sizeof(entry));
            entry.character = character;
            const char* parts[32];
            int count = 0;
            while (character) {
                if (*character->m_name.c_str())
                    parts[count++] = character->m_name.c_str();
                character = character->m_parent.get_ptr_inline();
            }
            entry.path[0] = 0;
            while (count > 0) {
                --count;
                strcat(entry.path, parts[count]);
                if (count > 0)
                    strcat(entry.path, ".");
            }
            list->push_back_construct(entry);
        }
    }
}

RenderFX::SearchIndex* RenderFX::GetSearchIndex()
{
    searchIndex.Init(*this);
    return &searchIndex;
}

void MenuFX::RegisterState(State* state, const char* characterName)
{
    state->menu = this;
    registeredStates.push_back(state);
    if (!characterName)
        characterName = state->name;
    gameswf::character* character = Find(characterName);
    state->firstCharacter = character;
    character->m_visible = false;
    state->Create();
}

void MenuFX::RegisterStates(State** states, int count)
{
    for (int index = 0; index < count; ++index) {
        states[index]->menu = this;
        registeredStates.push_back(states[index]);
    }
    for (int index = 0; index < count; ++index) {
        const char* name = states[index]->name;
        gameswf::character* character = Find(name);
        if (character) {
            states[index]->firstCharacter = character;
            character->m_visible = false;
            states[index]->Create();
        } else {
            char message[128];
            sprintf(message, missingMenuFormat, name);
            message_log(message);
        }
    }

    const gameswf::array<gameswf::character*>& buttons = FindCharacters(context, widgetButtonPrefix, 0);
    for (int index = 0; index < buttons.size(); ++index) {
        if (buttons.m_buffer[index]->is(2))
            buttons.m_buffer[index]->m_enabled = true;
    }
}

// Bit 8 of the input behavior word follows the menu change with the sprites' enabled flags,
// bit 0x40 skips the menu animations. Retail tests the next menu's sprite before it disables
// the current one.
void MenuFX::SetMenu(const char* name, bool push)
{
    State* next = GetState(name);
    if (!next)
        return;

    if (stateStack.size() > 0) {
        State* current = topState();
        current->LostFocus();
        if (!push)
            current->Hide();
        if (!(inputBehavior & 0x40)) {
            if (push && PlayAnim(current->firstCharacter.get_ptr(), focusOutAnimation, 0))
                current->status = 4;
            else if (PlayAnim(current->firstCharacter.get_ptr(), hideAnimation, 0))
                current->status = 2;
        }
        current->secondCharacter = controllers[0].first.get();
        if ((inputBehavior & 8) && next->firstCharacter->is(2))
            current->firstCharacter.get_ptr_reset_as<gameswf::sprite_character>()->m_enabled = false;
    }

    if (!push)
        stateStack.resize(stateStack.size() - 1);
    stateStack.push_back(next);
    next->firstCharacter->m_visible = true;
    if ((inputBehavior & 8) && next->firstCharacter.get_ptr_reset()->is(2))
        next->firstCharacter.get_ptr_reset_as<gameswf::sprite_character>()->m_enabled = true;
    SetContext(next->firstCharacter.operator->());
    if (!(inputBehavior & 0x40))
        PlayAnim(next->firstCharacter.get_ptr_reset(), showAnimation, 0);
    if (hasInputBehavior(1))
        SetFocusDefault();
    next->Show();
    next->GotFocus();
    next->status = 1;
}

void MenuFX::SwitchMenu(const char* name) { SetMenu(name, false); }

void MenuFX::PushMenu(const char* name) { SetMenu(name, true); }

// Wraps the texture in a bitmap_info and replaces the named character with a new
// bitmap_character owned by its player. With useBounds the replacement gets the
// character's bound transformed by the inverse of its matrix. Retail resolves the player
// weak pointer through the out-of-line proxy reset in the bounded path and through an
// inlined reference drop in the plain path.
void RenderFX::SetTexture(const char* name, glitch::video::ITexture* texture, bool useBounds)
{
    gameswf::character* character = Find(name);
    if (!character)
        return;

    gameswf::bitmap_info* bitmap = gameswf::render::create_bitmap_info_texture(texture);
    gameswf::bitmap_character* replacement;
    if (useBounds) {
        gameswf::rect bound;
        character->get_bound(&bound);
        gameswf::matrix inverse;
        inverse.set_inverse(character->get_matrix());
        inverse.transform(&bound);
        gameswf::player* owner = character->m_player.get_ptr_reset();
        replacement = new (swf::MemHintDefault) gameswf::bitmap_character(owner, bitmap, &bound);
    } else {
        gameswf::player* owner = character->m_player.get_ptr_inline();
        replacement = new (swf::MemHintDefault) gameswf::bitmap_character(owner, bitmap, 0);
    }
    character->replace_me(replacement);
}

// Closes the menu on top of the stack and returns to the one below it. Bits of the input behavior word:
// 8 follows the change with the sprites' enabled flags, 0x40 skips the menu animations, 1 sets the focus.
void MenuFX::PopMenu()
{
    topState()->LostFocus();
    topState()->Hide();
    if (!(inputBehavior & 0x40))
        PlayAnim(topState()->firstCharacter.operator->(), hideAnimation, 0);
    topState()->status = 2;
    if ((inputBehavior & 8) && topState()->firstCharacter->is(2))
        topState()->firstCharacter.get_ptr_inline_as<gameswf::sprite_character>()->m_enabled = false;

    SetContext(reinterpret_cast<FlashCharacterRoot*>(root.get())->flashRoot);
    stateStack.resize(stateStack.size() - 1);
    if (stateStack.size() > 0) {
        topState()->firstCharacter->m_visible = true;
        if ((inputBehavior & 8) && topState()->firstCharacter.get_ptr_reset()->is(2))
            topState()->firstCharacter.get_ptr_reset_as<gameswf::sprite_character>()->m_enabled = true;
        SetContext(topState()->firstCharacter.operator->());
        if (!(inputBehavior & 0x40)) {
            if (!PlayAnim(topState()->firstCharacter.get_ptr_reset(), focusInAnimation, 0))
                PlayAnim(topState()->firstCharacter.get_ptr(), showAnimation, 0);
        }
        if ((inputBehavior & 1) && topState()->secondCharacter.get_ptr_reset()) {
            ResetFocus(0);
            SetFocus(topState()->secondCharacter.get_ptr_reset(), 0);
        }
        topState()->GotFocus();
        topState()->status = 3;
    }
}
