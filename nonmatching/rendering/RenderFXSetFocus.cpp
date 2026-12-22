// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp.
// See src/game/world/WCH-LICENSE.txt.
//
// Miami RenderFX::SetFocus moves a controller's focus: the old enabled
// sprite plays "focus_out" and gets a focus-out event, and the new character
// plays "focus_in" when the listener accepts its focus-in event. Both
// notifications are skipped while input is disabled (flags +248 bit 0x40).
// The stack protector is on.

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

template<class T> class smart_ptr {
public:
    T* get() const { return m_ptr; }
    void set_ref(T* pointer);
private:
    T* m_ptr;
};

}

namespace {

// Partial Miami character vtable view relative to the address point.
struct CharacterMethods {
    void (*firstMethods[2])();
    bool (*is)(const gameswf::character*, int);    // +8
};

inline const CharacterMethods& characterMethods(const gameswf::character* character)
{
    return **reinterpret_cast<const CharacterMethods* const*>(character);
}

struct CharacterNameFields {
    unsigned char unknown0[68];
    gameswf::tu_string name;             // +68
};

struct SpriteEnabledState {
    unsigned char unknown0[250];
    bool enabled;                        // +250
};

}

static const char focusOutAnimation[] = "focus_out";
static const char focusInAnimation[] = "focus_in";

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

    class EventListener {
    public:
        virtual void OnEvent(Event& event);
        virtual void method4();
        virtual bool CanHandleEvent(Event& event);   // +8
    };

    struct Controller {
        unsigned char unknown0[16];
        gameswf::smart_ptr<gameswf::character> focused;   // +16
        unsigned char unknown20[20];
    };

    void PlayAnim(gameswf::character* character, const char* animation, int frame);
    void SendEvent(Event& event);
    void SetFocus(gameswf::character* character, int index);

private:
    unsigned char unknown0[88];
    Controller controllers[4];           // +88
    unsigned int inputFlags;             // +248
    EventListener* listener;             // +252
};

void RenderFX::SetFocus(gameswf::character* character, int index)
{
    Event event;
    gameswf::character* previous = controllers[index].focused.get();
    if (previous == character)
        return;
    if (__builtin_expect(!(inputFlags & 0x40) && previous && characterMethods(previous).is(previous, 2) &&
                         reinterpret_cast<SpriteEnabledState*>(previous)->enabled, 1)) {
        PlayAnim(previous, focusOutAnimation, 0);
        event.character = previous;
        event.payload.y = 0.0f;
        event.payload.x = 0.0f;
        event.payload.z = 0.0f;
        event.payload.unknown24 = 0;
        event.type = 1;
        event.characterName = reinterpret_cast<const CharacterNameFields*>(previous)->name.c_str();
        event.characterPath[0] = 0;
        event.payload.unknown28 = 0;
        event.consumed = false;
        event.payload.controller = index;
        SendEvent(event);
    }
    controllers[index].focused.set_ref(character);
    if (__builtin_expect(!(inputFlags & 0x40) && character, 1)) {
        event.character = character;
        event.payload.y = 0.0f;
        event.payload.x = 0.0f;
        event.payload.z = 0.0f;
        event.payload.unknown24 = 0;
        event.type = 0;
        event.characterName = reinterpret_cast<const CharacterNameFields*>(character)->name.c_str();
        event.characterPath[0] = 0;
        event.payload.unknown28 = 0;
        event.consumed = false;
        event.payload.controller = index;
        if (listener->CanHandleEvent(event)) {
            PlayAnim(character, focusInAnimation, 0);
            SendEvent(event);
        } else {
            controllers[index].focused.set_ref(0);
        }
    }
}
