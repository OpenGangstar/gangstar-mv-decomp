// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/menufx.cpp:412-415, 509-512, 771-847, 859-862 and
// 911-914. See src/game/world/WCH-LICENSE.txt.
//
// Miami offsets verified from retail: controllers at +88 (40-byte records,
// enabled flag at +36), input behavior +248, event listener +252, root +60,
// context +64. DestroyContext goes through gameswf::destruct; GetAlpha reads
// the alpha multiplier through the character's colour-transform pointer.

namespace gameswf {
class character;
class player_context;
class root;
template<class T> void destruct(const T* object);
}

namespace {
// Root display-object view: flash root at +16, text buffering flag at +133.
struct FlashCharacterRoot {
    unsigned char prefix[16];
    gameswf::root* flashRoot;          // +16
    unsigned char unknown20[113];
    bool textBufferingEnabled;         // +133
};
// gameswf::cxform: four rows of (multiply, add).
struct ColorTransform {
    float channels[4][2];
};
struct CharacterColor {
    unsigned char prefix[88];
    ColorTransform* color;             // +88
};
}

class RenderFX {
public:
    struct Event;
    class EventListener {
    public:
        // Declared non-virtual here: only the out-of-line body is emitted.
        bool CanHandleEvent(Event& event);
    };
    struct Controller {
        unsigned char unknown0[36];
        bool enabled;                  // +36
        unsigned char unknown37[3];
    };

    static void DestroyContext(gameswf::player_context* context);
    void SetEventListener(EventListener* listener);
    void SetControllerEnabled(int index, bool enabled);
    void SetInputBehavior(int behavior);
    void SetContext(gameswf::character* character);
    gameswf::root* GetRoot() const;
    gameswf::root* GetFlashRoot() const;
    void SetTextBufferingEnabled(bool enabled);
    float GetAlpha(gameswf::character* character) const;
    bool GotoFrame(gameswf::character* character, const char* label, bool play);
    bool GotoFrame(const char* characterName, const char* label, bool play);
    bool PlayAnim(gameswf::character* character, const char* label, int flags);
    bool PlayAnim(const char* characterName, const char* label, int flags);

private:
    unsigned char unknown0[60];
    gameswf::root* root;               // +60 (smart_ptr storage)
    gameswf::character* context;       // +64
    unsigned char unknown68[20];
    Controller controllers[4];         // +88
    int inputBehavior;                 // +248
    EventListener* listener;           // +252
};

bool RenderFX::EventListener::CanHandleEvent(Event&)
{
    return true;
}

void RenderFX::SetEventListener(EventListener* listener)
{
    this->listener = listener;
}

void RenderFX::SetControllerEnabled(int index, bool enabled)
{
    controllers[index].enabled = enabled;
}

void RenderFX::SetInputBehavior(int behavior)
{
    inputBehavior = behavior;
}

gameswf::root* RenderFX::GetFlashRoot() const
{
    return reinterpret_cast<const FlashCharacterRoot*>(root)->flashRoot;
}

gameswf::root* RenderFX::GetRoot() const
{
    return root;
}

void RenderFX::SetTextBufferingEnabled(bool enabled)
{
    reinterpret_cast<FlashCharacterRoot*>(root)->textBufferingEnabled = enabled;
}

float RenderFX::GetAlpha(gameswf::character* character) const
{
    return character ? reinterpret_cast<const CharacterColor*>(character)->color->channels[3][0] : 0.0f;
}

void RenderFX::SetContext(gameswf::character* character)
{
    context = character;
}

void RenderFX::DestroyContext(gameswf::player_context* context)
{
    if (context)
        gameswf::destruct(context);
}

bool RenderFX::PlayAnim(gameswf::character* character, const char* label, int)
{
    return GotoFrame(character, label, true);
}

bool RenderFX::PlayAnim(const char* characterName, const char* label, int)
{
    return GotoFrame(characterName, label, true);
}
