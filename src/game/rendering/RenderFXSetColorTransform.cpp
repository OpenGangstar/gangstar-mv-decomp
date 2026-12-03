// Adapted from OpenGangstar/gangstar-wch-decomp, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp.
namespace gameswf {

class cxform {
public:
    float channels[4][2];
};

class character {
public:
    void set_cxform(const cxform& color);
};

}

// Partial declarations for the member call and its fully populated argument.
class RenderFX {
public:
    void SetColorTransform(gameswf::character* character, unsigned int multiply, unsigned int add);
};

namespace {

inline float finiteColor(float value)
{
    return value >= -__FLT_MAX__ && value <= __FLT_MAX__ ? value : 0.0f;
}

}

void RenderFX::SetColorTransform(gameswf::character* character, unsigned int multiply, unsigned int add)
{
    if (!character)
        return;

    gameswf::cxform color;
    color.channels[0][0] = finiteColor(static_cast<float>((multiply >> 16) & 255u) / 255.0f);
    color.channels[1][0] = finiteColor(static_cast<float>((multiply >> 8) & 255u) / 255.0f);
    color.channels[2][0] = finiteColor(static_cast<float>(multiply & 255u) / 255.0f);
    color.channels[3][0] = finiteColor(static_cast<float>(multiply >> 24) / 255.0f);
    color.channels[0][1] = finiteColor(static_cast<float>((add >> 16) & 255u));
    color.channels[1][1] = finiteColor(static_cast<float>((add >> 8) & 255u));
    color.channels[2][1] = finiteColor(static_cast<float>(add & 255u));
    color.channels[3][1] = finiteColor(static_cast<float>(add >> 24));
    character->set_cxform(color);
}
