// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp.
// See src/game/world/WCH-LICENSE.txt.
//
// Miami RenderFX::Update advances the root movie and, unless input is
// disabled (flags +248 bit 0x40), sends a "clicked" event for every
// controller whose pending press character finished playing. The stack
// protector is on (256-byte event path buffer).

namespace gameswf {

class ref_counted {
public:
    void add_ref() const;
    void drop_ref();
};

class root : public ref_counted {
public:
    void advance(float deltaTime, bool render);
};

class player {
public:
    root* get_root();
};

class character {
public:
    virtual void method0();
    virtual void method4();
    virtual void method8();
    virtual void method12();
    virtual void method16();
    virtual void method20();
    virtual void method24();
    virtual void method28();
    virtual void method32();
    virtual void method36();
    virtual void method40();
    virtual void method44();
    virtual void method48();
    virtual void method52();
    virtual void method56();
    virtual void method60();
    virtual void method64();
    virtual void method68();
    virtual void method72();
    virtual void method76();
    virtual void method80();
    virtual void method84();
    virtual void method88();
    virtual void method92();
    virtual void method96();
    virtual void method100();
    virtual void method104();
    virtual void method108();
    virtual void method112();
    virtual void method116();
    virtual void method120();
    virtual void method124();
    virtual void method128();
    virtual void method132();
    virtual void method136();
    virtual void method140();
    virtual void method144();
    virtual void method148();
    virtual int getPlayState();          // +152
};

class tu_string {
public:
    const char* c_str() const
    {
        if (m_local.m_size != -1)
            return m_local.m_buffer;
        return m_heap.m_buffer;
    }

private:
    struct Local { signed char m_size; char m_buffer[15]; };
    struct Heap { char m_all_ones; int m_size; int m_capacity; char* m_buffer; };
    union {
        Local m_local;
        Heap m_heap;
    };
    unsigned int m_flags;
};

template<class T> class smart_ptr {
public:
    T* get() const { return m_ptr; }
    void set_ref(T* pointer);
private:
    T* m_ptr;
};

}

namespace {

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

struct CharacterNameFields {
    unsigned char unknown0[68];
    gameswf::tu_string name;             // +68
};

}

class RenderFX {
public:
    class Event {
    public:
        gameswf::character* character;
        const char* characterName;
        int type;
        union {
            unsigned char unknown12[24];
            struct {
                float x;
                float y;
                float z;
                int unknown24;
                int unknown28;
                int controller;
            } payload;
        };
        bool consumed;
        char characterPath[256];
    };

    struct Controller {
        unsigned char unknown0[28];
        gameswf::smart_ptr<gameswf::character> pressed;   // +28
        unsigned char unknown32[8];
    };

    void SendEvent(Event& event);
    void Update(int elapsed, bool render);

private:
    unsigned char unknown0[56];
    gameswf::player* player;             // +56
    unsigned char unknown60[28];
    Controller controllers[4];           // +88
    unsigned int inputFlags;             // +248
};

void RenderFX::Update(int elapsed, bool render)
{
    DisplayRoot root(player->get_root());
    root.get()->advance(elapsed / 1000.0f, render);
    if (!(inputFlags & 0x40)) {
        for (int index = 0; index < 4; ++index) {
            gameswf::character* pressed = controllers[index].pressed.get();
            if (pressed && pressed->getPlayState() == 1) {
                Event event;
                event.character = controllers[index].pressed.get();
                event.payload.y = 0.0f;
                event.payload.x = 0.0f;
                event.payload.z = 0.0f;
                event.payload.unknown24 = 0;
                event.type = 2;
                event.characterName = reinterpret_cast<const CharacterNameFields*>(event.character)->name.c_str();
                event.characterPath[0] = 0;
                event.payload.unknown28 = 0;
                event.consumed = false;
                event.payload.controller = index;
                SendEvent(event);
                controllers[index].pressed.set_ref(0);
            }
        }
    }
}
