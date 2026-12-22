// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp.
// See src/game/world/WCH-LICENSE.txt.
//
// Miami RenderFX::SetEnabled skips the state animations while bit 6 of the
// input behavior word (+248) is set; the sprite's enabled byte is at +250.

namespace gameswf {
class character;
}

namespace {

// Partial Miami vtable view relative to the address point.
struct CharacterAnimationMethods {
    void (*firstMethods[2])();
    bool (*is)(const gameswf::character*, int);
};

inline const CharacterAnimationMethods& animationMethods(const gameswf::character* character)
{
    return **reinterpret_cast<const CharacterAnimationMethods* const*>(character);
}

struct SpriteEnabledState {
    unsigned char unknown0[250];
    bool enabled;                      // +250
};

}

static const char disabledAnimation[] = "disabled";
static const char activateAnimation[] = "activated";
static const char focusOutAnimation[] = "focus_out";

class RenderFX {
public:
    bool PlayAnim(gameswf::character* character, const char* label, int flags);
    void SetEnabled(gameswf::character* character, bool enabled);

private:
    unsigned char unknown0[248];
    int inputBehavior;                 // +248
};

void RenderFX::SetEnabled(gameswf::character* character, bool enabled)
{
    if (!character || !animationMethods(character).is(character, 2))
        return;

    SpriteEnabledState& sprite = *reinterpret_cast<SpriteEnabledState*>(character);
    if (sprite.enabled != enabled && !(inputBehavior & 0x40)) {
        if (enabled) {
            if (!PlayAnim(character, activateAnimation, 0))
                PlayAnim(character, focusOutAnimation, 0);
        } else {
            PlayAnim(character, disabledAnimation, 0);
        }
    }
    sprite.enabled = enabled;
}
