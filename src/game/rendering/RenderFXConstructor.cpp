// Adapted from WCH src/game/rendering/menufx.cpp RenderFX::RenderFX and
// RenderFX.h (Controller layout).
// RenderFX constructors (C1, C2). Miami initializes every member inline:
// - the character array, the SearchIndex hash table and both
//   DepthSearchData parts (array plus flag);
// - the player/root smart pointers;
// - the empty file-name tu_string (local size byte 1);
// - the 24-bit colour field at +0x54 (set to 0xffffff), and the flag bit
//   above it (cleared);
// - four controllers, whose constructor zeroes them, enables them and
//   calls Reset();
// - finally the context and listener pointers (+0xf8, +0xfc).
// The controller position is a three-float struct whose constructor
// assigns Y, X, then Z; only that order reproduces the retail store order.
// DepthSearchData and Vec3 names are placeholders.

namespace gameswf {
class character;
class root;
class player;

template <typename T>
class smart_ptr {
public:
    smart_ptr() : value(0) {}
private:
    T* value;
};

template <typename T>
class array {
public:
    array() : m_buffer(0), m_size(0), m_buffer_size(0) {}
    T* m_buffer;
    int m_size;
    int m_buffer_size;
};

class tu_string {
public:
    tu_string()
    {
        m_local.m_size = 1;
        m_local.m_buffer[0] = 0;
    }
private:
    struct {
        signed char m_size;
        char m_buffer[15];
    } m_local;
};

template <class T> struct string_hash_functor;

template <class Key, class Value, class Hash>
class hash {
public:
    hash() : m_table(0) {}
private:
    void* m_table;
};
}

class RenderFX {
public:
    struct Vec3 { Vec3() { Y = 0; X = 0; Z = 0; } float X, Y, Z; };
    class Controller {
    public:
        Controller() : unknown12(0), enabled(true) { Reset(); }
        void Reset();

        Vec3 position;
        int unknown12;
        gameswf::smart_ptr<gameswf::character> first;
        gameswf::smart_ptr<gameswf::character> second;
        gameswf::smart_ptr<gameswf::character> third;
        gameswf::smart_ptr<gameswf::character> fourth;
        gameswf::smart_ptr<gameswf::character> fifth;
        bool enabled;
    };

    class SearchIndex {
    public:
        class Entry;
    private:
        gameswf::hash<gameswf::tu_string, gameswf::array<Entry>*,
                      gameswf::string_hash_functor<gameswf::tu_string> > entries;
    };

    struct DepthSearchPart {
        DepthSearchPart() : done(false) {}
        gameswf::array<gameswf::character*> characters;
        bool done;
    };

    struct DepthSearchData {
        DepthSearchPart first;
        DepthSearchPart second;
    };

    RenderFX();
    virtual void Load(const char* name, void* context);
    virtual ~RenderFX();

    gameswf::array<gameswf::character*> characters;   // +0x04
    bool unknown16;                                    // +0x10
    SearchIndex searchIndex;                           // +0x14
    DepthSearchData depthSearch;                       // +0x18
    gameswf::smart_ptr<gameswf::player> player;       // +0x38
    gameswf::smart_ptr<gameswf::root> root;           // +0x3c
    int unknown40;                                     // +0x40
    gameswf::tu_string fileName;                       // +0x44
    unsigned int color : 24;                           // +0x54
    unsigned int colorDisabled : 1;
    Controller controllers[4];                         // +0x58
    void* context;                                     // +0xf8
    void* listener;                                    // +0xfc
};

RenderFX::RenderFX() : unknown16(false), unknown40(0), color(0xffffff), colorDisabled(0), context(0), listener(0)
{
}
