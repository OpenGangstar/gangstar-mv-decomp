// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp.
// See src/game/world/WCH-LICENSE.txt.
//
// Miami RenderFX::SetMember(name, member, as_value&) resolves the character
// (root-movie find_target fallback) and calls its set_member (vtable +28),
// which takes the member name tu_string by value. The stack protector is on.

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

namespace gameswf {
class as_value;

class as_object {
public:
    as_object* find_target(const char* path);
};

class root {
public:
    as_object* get_root_movie();
};
}

namespace {

// Partial Miami character vtable view relative to the address point.
struct CharacterMethods {
    void (*firstMethods[7])();
    bool (*setMember)(gameswf::character*, gameswf::tu_string, const gameswf::as_value&); // +28
};

inline const CharacterMethods& characterMethods(const gameswf::character* character)
{
    return **reinterpret_cast<const CharacterMethods* const*>(character);
}

}

class RenderFX {
public:
    gameswf::character* Find(const char* name);
    void SetMember(const char* characterName, const char* member, gameswf::as_value& value);

private:
    unsigned char unknown0[60];
    gameswf::root* m_root;             // +60
};

void RenderFX::SetMember(const char* characterName, const char* member, gameswf::as_value& value)
{
    gameswf::tu_string memberName(member);
    gameswf::character* character = Find(characterName);
    if (!character)
        character = reinterpret_cast<gameswf::character*>(
            m_root->get_root_movie()->find_target(characterName));
    if (character)
        characterMethods(character).setMember(character, memberName, value);
}
