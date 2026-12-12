// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/menufx.cpp. See src/game/rendering/WCH-LICENSE.txt.

namespace gameswf {
class character;
}

class RenderFX {
public:
    int GetFrameCount(gameswf::character* character);
    bool IsAnimOver(gameswf::character* character);
};

namespace {

// Partial Miami vtable view relative to the address point.
// Only the type test and the two frame queries are identified here.
struct CharacterAnimationMethods {
    void (*firstMethods[2])();
    bool (*is)(const gameswf::character*, int);
    void (*beforeFrameQueries[75])();
    int (*getCurrentFrame)(const gameswf::character*);
    int (*getFrameCount)(const gameswf::character*);
};

inline const CharacterAnimationMethods& animationMethods(const gameswf::character* character)
{
    return **reinterpret_cast<const CharacterAnimationMethods* const*>(character);
}

}

int RenderFX::GetFrameCount(gameswf::character* character)
{
    if (character && animationMethods(character).is(character, 2))
        return animationMethods(character).getFrameCount(character);
    return 0;
}

bool RenderFX::IsAnimOver(gameswf::character* character)
{
    if (!character || !animationMethods(character).is(character, 2))
        return false;

    // Both games make the first pair of calls even though their results are discarded.
    animationMethods(character).getCurrentFrame(character);
    animationMethods(character).getFrameCount(character);
    const int current = animationMethods(character).getCurrentFrame(character);
    return current >= animationMethods(character).getFrameCount(character) - 1;
}
