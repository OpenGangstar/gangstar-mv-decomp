// Reconstructed from Miami retail assembly.
// RenderFX::ReplaceTexture finds a named child of the root movie (type 8,
// lookup at vtable +88) and, for a bitmap character (type 33), replaces the
// texture of its bitmap info (vtable +44, then +32). The stack protector is on.

namespace gameswf {
class character;
void free_internal(void* pointer, unsigned int size);

// Tag-first 20-byte tu_string: byte 0 is the local length tag
// (-1 selects the heap buffer at +12, capacity at +8); a word follows at +16.
class tu_string {
public:
    tu_string(const char* text);
    tu_string(const tu_string& other);
    ~tu_string()
    {
        if (m_local.m_size == -1)
            free_internal(m_heap.m_buffer, m_heap.m_capacity);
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
}

namespace glitch {
namespace video { class ITexture; }
}

namespace {

class BitmapInfo {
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

// Partial Miami character vtable view relative to the address point.
struct CharacterMethods {
    void (*firstMethods[2])();
    bool (*is)(const gameswf::character*, int);                                  // +8
    void (*beforeGetBitmapInfo[8])();
    BitmapInfo* (*getBitmapInfo)(gameswf::character*);                           // +44
    void (*beforeFindChild[10])();
    gameswf::character* (*findChild)(gameswf::character*, const gameswf::tu_string&); // +88
};

inline const CharacterMethods& characterMethods(const gameswf::character* character)
{
    return **reinterpret_cast<const CharacterMethods* const*>(character);
}

class Player {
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
    virtual void method152();
    virtual void method156();
    virtual void method160();
    virtual void method164();
    virtual void method168();
    virtual void method172();
    virtual void method176();
    virtual void method180();
    virtual void method184();
    virtual void method188();
    virtual void method192();
    virtual void method196();
    virtual void method200();
    virtual void method204();
    virtual void method208();
    virtual void method212();
    virtual void method216();
    virtual void method220();
    virtual void method224();
    virtual void method228();
    virtual void method232();
    virtual void method236();
    virtual void method240();
    virtual void method244();
    virtual void method248();
    virtual void method252();
    virtual void method256();
    virtual void method260();
    virtual void method264();
    virtual void method268();
    virtual void method272();
    virtual void method276();
    virtual void method280();
    virtual void method284();
    virtual void method288();
    virtual void method292();
    virtual void method296();
    virtual void method300();
    virtual gameswf::character* getRootMovie();                // +304
};

struct Root {
    unsigned char unknown0[16];
    Player* player;                    // +16
};

}

class RenderFX {
public:
    void ReplaceTexture(const char* name, glitch::video::ITexture* texture);

private:
    unsigned char unknown0[60];
    Root* m_root;                      // +60
};

void RenderFX::ReplaceTexture(const char* name, glitch::video::ITexture* texture)
{
    gameswf::character* movie = m_root->player->getRootMovie();
    if (movie && characterMethods(movie).is(movie, 8)) {
        gameswf::tu_string childName(name);
        gameswf::character* child = characterMethods(movie).findChild(movie, childName);
        if (child && characterMethods(child).is(child, 33))
            characterMethods(child).getBitmapInfo(child)->setTexture(texture);
    }
}
