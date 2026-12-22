// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/menufx.cpp. See src/game/world/WCH-LICENSE.txt.
// Miami calls character::set_cxform instead of writing the transform inline.

namespace gameswf {

class cxform {
public:
    static cxform identity;

    float channels[4][2];
};

class character {
public:
    void set_cxform(const cxform& color);
};

}

class RenderFX {
public:
    gameswf::character* Find(const char* name);
    void SetAlpha(const char* characterName, float alpha);
};

namespace {

inline float finiteColor(float value)
{
    return value >= -__FLT_MAX__ && value <= __FLT_MAX__ ? value : 0.0f;
}

}

void RenderFX::SetAlpha(const char* characterName, float alpha)
{
    gameswf::character* character = Find(characterName);
    if (character) {
        gameswf::cxform color = gameswf::cxform::identity;
        color.channels[3][0] = finiteColor(alpha);
        character->set_cxform(color);
    }
}
