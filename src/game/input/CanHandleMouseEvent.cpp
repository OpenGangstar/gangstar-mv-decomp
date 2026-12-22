// Reconstructed from Miami retail assembly.
// CanHandleMouseEvent decides whether a Flash character takes mouse input:
// characters named "*btn*" accept it unless they are buttons (type 2) whose
// enabled flag (+250) is clear; anything else uses its own mouse flag
// (+172). Only the gameswf members read here are modelled.

extern "C" char* strstr(const char* haystack, const char* needle);

namespace gameswf {

struct NameString {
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

class character {
public:
    virtual void unknownCharacterSlot0();
    virtual void unknownCharacterSlot1();
    virtual bool is(int classId) const;  // slot 2 (+8)

    unsigned char unobserved4[64];
    NameString m_name;            // +68
    unsigned char unobserved84[88];
    bool m_mouseEnabled;          // +172
    unsigned char unobserved173[77];
    bool m_enabled;               // +250
};

}  // namespace gameswf

bool CanHandleMouseEvent(gameswf::character* character)
{
    if (!character)
        return false;
    if (strstr(character->m_name.c_str(), "btn")) {
        if (character->is(2))
            return character->m_enabled;
        return true;
    }
    return character->m_mouseEnabled;
}
