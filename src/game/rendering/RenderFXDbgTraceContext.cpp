// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp.
// See src/game/world/WCH-LICENSE.txt.
//
// Miami RenderFX::DBG_TraceContextInformation prints each child found under a
// character (name tu_string at character+68) and flags sprites.

extern "C" int printf(const char* format, ...);
extern "C" int puts(const char* text);

namespace gameswf {
class character;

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

template<class T> struct array {
    int size() const { return m_size; }
    T* elements;
    int m_size;
};
}

namespace {

struct CharacterMethods {
    void (*firstMethods[2])();
    bool (*is)(const gameswf::character*, int);
};

inline const CharacterMethods& characterMethods(const gameswf::character* character)
{
    return **reinterpret_cast<const CharacterMethods* const*>(character);
}

struct CharacterNameFields {
    unsigned char unknown0[68];
    gameswf::tu_string name;           // +68
};

}

static const char foundChildFormat[] = "Found child named %s\n";
static const char childSpriteMessage[] = "child is a sprite ...";

class RenderFX {
public:
    const gameswf::array<gameswf::character*>& FindCharacters(gameswf::character* character,
                                                               const char* name, int depth);
    void DBG_TraceContextInformation(gameswf::character* character);
};

void RenderFX::DBG_TraceContextInformation(gameswf::character* character)
{
    const gameswf::array<gameswf::character*>& children = FindCharacters(character, 0, 0);
    for (int i = 0; i < children.size(); ++i) {
        const CharacterNameFields* child = reinterpret_cast<const CharacterNameFields*>(children.elements[i]);
        printf(foundChildFormat, child->name.c_str());
        gameswf::character* current = children.elements[i];
        if (characterMethods(current).is(current, 2))
            puts(childSpriteMessage);
    }
}
