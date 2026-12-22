// Reconstructed from Miami retail assembly; WCH menufx.cpp
// RenderFX::SetTexture is the two-argument ancestor.
// RenderFX::SetTexture: find the named character, wrap the texture in a
// gameswf bitmap_info, and replace the character with a new
// bitmap_character owned by the character's player. Miami adds a flag:
// when set, the replacement is given the character's bound (vtable slot 75)
// transformed by the inverse of the character's matrix (pointer at +0x5c).
//
// Retail resolves the player weak pointer (proxy +0x2c, pointer +0x30)
// twice. In the bounded path it resets the dead proxy through the
// out-of-line smart_ptr_proxy::operator=(weak_proxy*). In the plain path
// that reset is inlined as a reference drop, and the dead-proxy branch is
// placed out of line. The source models the two forms separately and uses
// __builtin_expect to reproduce that block placement. The identity matrix
// follows gameswf set_identity (memset, then the diagonal).

namespace glitch { namespace video { class ITexture; } }

namespace swf {
enum MemHint { DefaultMemHint = 0 };
}

void* operator new(unsigned int size, swf::MemHint hint);

namespace gameswf {
void free_internal(void* pointer, unsigned int size);

struct weak_proxy {
    int refCount;
    bool alive;

    static void operator delete(void* pointer) { free_internal(pointer, 0); }
    void drop_ref()
    {
        if (--refCount == 0)
            delete this;
    }
};

struct smart_ptr_proxy {
    weak_proxy* m_ptr;
    void operator=(weak_proxy* proxy);
    void drop_inline()
    {
        m_ptr->drop_ref();
        m_ptr = 0;
    }
};

class player;

struct player_weak_ptr {
    smart_ptr_proxy m_proxy;
    player* m_ptr;

    player* get_ptr()
    {
        if (m_ptr && !m_proxy.m_ptr->alive) {
            m_proxy = 0;
            m_ptr = 0;
        }
        return m_ptr;
    }
    player* get_ptr_inline()
    {
        player* result = m_ptr;
        if (result && __builtin_expect(!m_proxy.m_ptr->alive, 0)) {
            m_proxy.drop_inline();
            m_ptr = 0;
            result = 0;
        }
        return result;
    }
};

struct rect {
    float m_x_min;
    float m_x_max;
    float m_y_min;
    float m_y_max;
};

struct matrix {
    matrix() { set_identity(); }
    void set_identity()
    {
        __builtin_memset(&m_[0], 0, sizeof(m_));
        m_[0][0] = 1.0f;
        m_[1][1] = 1.0f;
    }
    void set_inverse(const matrix& other);
    void transform(rect* bound) const;
    float m_[2][3];
};

class bitmap_info;

namespace render {
bitmap_info* create_bitmap_info_texture(glitch::video::ITexture* texture);
}

class character_def {
    unsigned char storage[48];
};

class bitmap_character : public character_def {
public:
    bitmap_character(player* owner, bitmap_info* bitmap, rect* bound);

private:
    bitmap_info* m_bitmap_info;
};

class character {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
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

    const matrix& get_matrix() const { return *m_matrix; }

    unsigned char unknown4[0x2c - 4];
    player_weak_ptr m_player;      // +0x2c
    unsigned char unknown34[0x5c - 0x34];
    matrix* m_matrix;              // +0x5c
};
}

class RenderFX {
public:
    gameswf::character* Find(const char* name);
    void SetTexture(const char* name, glitch::video::ITexture* texture, bool useBounds);
};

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
        gameswf::player* owner = character->m_player.get_ptr();
        replacement = new (swf::DefaultMemHint) gameswf::bitmap_character(owner, bitmap, &bound);
    } else {
        gameswf::player* owner = character->m_player.get_ptr_inline();
        replacement = new (swf::DefaultMemHint) gameswf::bitmap_character(owner, bitmap, 0);
    }
    character->replace_me(replacement);
}
