// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp.
// See src/game/world/WCH-LICENSE.txt.
//
// Miami RenderFX::SetLocalVariable resolves the character by name (falling
// back to the root movie's find_target) and sets a local in its
// environment (character vtable +88). The stack protector is on.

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

class as_environment {
public:
    void set_local(const tu_string& name, const as_value& value);
};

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
    void (*firstMethods[2])();
    bool (*is)(const gameswf::character*, int);                  // +8
    void (*beforeEnvironment[19])();
    gameswf::as_environment* (*getEnvironment)(gameswf::character*); // +88
};

inline const CharacterMethods& characterMethods(const gameswf::character* character)
{
    return **reinterpret_cast<const CharacterMethods* const*>(character);
}

}

class RenderFX {
public:
    gameswf::character* Find(const char* name);
    void SetLocalVariable(const char* characterName, const char* variable, gameswf::as_value& value);

private:
    unsigned char unknown0[60];
    gameswf::root* m_root;             // +60
};

void RenderFX::SetLocalVariable(const char* characterName, const char* variable, gameswf::as_value& value)
{
    gameswf::tu_string variableName(variable);
    gameswf::character* character = Find(characterName);
    if (!character)
        character = reinterpret_cast<gameswf::character*>(
            m_root->get_root_movie()->find_target(characterName));
    if (character && characterMethods(character).is(character, 2))
        characterMethods(character).getEnvironment(character)->set_local(variableName, value);
}
