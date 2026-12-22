// Reconstructed from Miami retail assembly.
// RenderFX::GotoFrame(character*, label, play) jumps a sprite to a frame
// label (vtable +156, temporary tu_string) and, on success, sets the play
// state (vtable +148). The stack protector is on.

namespace gameswf {
class character;
void free_internal(void* pointer, unsigned int size);

// Tag-first 20-byte tu_string: byte 0 is the local length tag
// (-1 selects the heap buffer at +12, capacity at +8); a word follows at +16.
class tu_string {
public:
    tu_string(const char* text);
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

namespace {

// Partial Miami character vtable view relative to the address point.
struct CharacterMethods {
    void (*firstMethods[2])();
    bool (*is)(const gameswf::character*, int);                            // +8
    void (*beforeSetPlayState[34])();
    void (*setPlayState)(gameswf::character*, int);                        // +148
    void (*method152)();
    bool (*gotoLabeledFrame)(gameswf::character*, const gameswf::tu_string&); // +156
};

inline const CharacterMethods& characterMethods(const gameswf::character* character)
{
    return **reinterpret_cast<const CharacterMethods* const*>(character);
}

}

class RenderFX {
public:
    bool GotoFrame(gameswf::character* character, const char* label, bool play);
};

bool RenderFX::GotoFrame(gameswf::character* character, const char* label, bool play)
{
    if (character && __builtin_expect(characterMethods(character).is(character, 2), 1)) {
        if (__builtin_expect(characterMethods(character).gotoLabeledFrame(character, gameswf::tu_string(label)), 1)) {
            characterMethods(character).setPlayState(character, !play);
            return true;
        }
    }
    return false;
}
