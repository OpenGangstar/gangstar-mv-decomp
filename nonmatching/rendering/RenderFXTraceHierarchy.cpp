// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp.
// See src/game/world/WCH-LICENSE.txt.
//
// Miami RenderFX::TraceHierarchy logs a character tree. Flag 1 skips
// invisible or fully transparent characters and flag 8 skips characters
// whose +173 byte is clear. Edit texts are type 32 in Miami. The stack
// protector is on (256-byte indent buffer).

extern "C" {
unsigned int strlen(const char* text);
void* memcpy(void* destination, const void* source, unsigned int size);
void* memset(void* destination, int value, unsigned int size);
}

namespace gameswf {

class character;
class root;
void log_msg(const char* format, ...);

struct cxform {
    float m_[4][2];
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

template<class T> struct array {
    int size() const { return m_size; }
    T* m_buffer;
    int m_size;
};

}

extern "C" const gameswf::cxform& _ZN7gameswf9character16get_world_cxformEv(gameswf::character* character);

namespace {

// Partial Miami character vtable view relative to the address point.
struct CharacterMethods {
    void (*firstMethods[2])();
    bool (*is)(const gameswf::character*, int);                 // +8
    void (*beforePlayState[35])();
    int (*getPlayState)(gameswf::character*);                   // +152
    void (*beforeCurrentFrame[39])();
    int (*getCurrentFrame)(gameswf::character*);                // +312
};

inline const CharacterMethods& characterMethods(const gameswf::character* character)
{
    return **reinterpret_cast<const CharacterMethods* const*>(character);
}

struct CharacterFields {
    unsigned char unknown0[68];
    gameswf::tu_string name;                                    // +68
    unsigned char unknown88[83];
    unsigned char visible;                                      // +171
    unsigned char unknown172;
    unsigned char traceable;                                    // +173
    unsigned char unknown174[10];
    gameswf::array<gameswf::character*> children;               // +184 (sprites)
};

struct EditTextFields {
    unsigned char unknown0[328];
    gameswf::tu_string text;                                    // +328
};

struct RootFields {
    unsigned char unknown0[16];
    gameswf::character* movie;                                  // +16
};

}

static const char hierarchyStart[] = "Hierarchy:\n";
static const char hierarchyIndent[] = "   ";
static const char hierarchyEdit[] = "%s edit: '%s' text='%s' @ 0x%x\n";
static const char hierarchyPlay[] = "PLAY";
static const char hierarchyStop[] = "STOP";
static const char hierarchySprite[] = "%s sprite: '%s' f=%d %s @ 0x%x\n";
static const char hierarchyCharacter[] = "%s ch: '%s' @ 0x%x\n";

class RenderFX {
public:
    void TraceHierarchy(gameswf::character* character, int flags, int depth);

private:
    unsigned char unknown0[60];
    RootFields* m_root;                                         // +60
};

void RenderFX::TraceHierarchy(gameswf::character* character, int flags, int depth)
{
    if (!character)
        character = m_root->movie;
    if (depth == 0)
        gameswf::log_msg(hierarchyStart);
    const CharacterFields& fields = *reinterpret_cast<const CharacterFields*>(character);
    if ((flags & 1) && (!fields.visible || _ZN7gameswf9character16get_world_cxformEv(character).m_[3][0] == 0.0f))
        return;
    if ((flags & 8) && !fields.traceable)
        return;

    char indent[256];
    memset(indent, 0, sizeof(indent));
    for (int i = 0; i < depth; ++i)
        memcpy(indent + strlen(indent), hierarchyIndent, sizeof(hierarchyIndent));

    if (characterMethods(character).is(character, 32)) {
        const char* name = fields.name.c_str();
        const char* text = reinterpret_cast<const EditTextFields*>(character)->text.c_str();
        gameswf::log_msg(hierarchyEdit, indent, name, text, character);
    } else if (characterMethods(character).is(character, 2)) {
        const char* name = fields.name.c_str();
        int frame = characterMethods(character).getCurrentFrame(character);
        int state = characterMethods(character).getPlayState(character);
        gameswf::log_msg(hierarchySprite, indent, name, frame, state ? hierarchyStop : hierarchyPlay, character);
        for (int i = 0; i < fields.children.size(); ++i)
            TraceHierarchy(fields.children.m_buffer[i], flags, depth + 1);
    } else {
        gameswf::log_msg(hierarchyCharacter, indent, fields.name.c_str(), character);
    }
}
