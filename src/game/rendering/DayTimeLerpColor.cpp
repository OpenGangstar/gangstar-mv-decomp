// Reconstructed from Miami retail assembly.
// Day-time sky colour interpolation helpers. Floats are soft-float
// (__aeabi_fsub/fmul/fadd via PLT); each channel is a + t * (b - a).
// SColorf interpolates alpha first, then r, g, b. SkyColors interpolates
// its five gradient colours, two further SColor values, then three floats;
// the SColor overload stays external.

namespace glitch { namespace video {
struct SColor {
    unsigned int color;
};
struct SColorf {
    float r;
    float g;
    float b;
    float a;
};
} }

namespace DayTime {
struct SkyColors {
    glitch::video::SColor gradient[5];  // +0
    glitch::video::SColor sun;          // +20
    glitch::video::SColor fog;          // +24
    float value28;                      // +28
    float value32;                      // +32
    float value36;                      // +36
};
}

static inline float lerpValue(float from, float to, float t)
{
    return from + t * (to - from);
}

void lerpColor(glitch::video::SColor& out, const glitch::video::SColor& from,
               const glitch::video::SColor& to, float t);

void lerpColor(glitch::video::SColorf& out, const glitch::video::SColorf& from,
               const glitch::video::SColorf& to, float t)
{
    out.a = lerpValue(from.a, to.a, t);
    out.r = lerpValue(from.r, to.r, t);
    out.g = lerpValue(from.g, to.g, t);
    out.b = lerpValue(from.b, to.b, t);
}

void lerpColor(DayTime::SkyColors& out, const DayTime::SkyColors& from,
               const DayTime::SkyColors& to, float t)
{
    for (int i = 0; i < 5; ++i)
        lerpColor(out.gradient[i], from.gradient[i], to.gradient[i], t);
    lerpColor(out.sun, from.sun, to.sun, t);
    lerpColor(out.fog, from.fog, to.fog, t);
    out.value28 = lerpValue(from.value28, to.value28, t);
    out.value32 = lerpValue(from.value32, to.value32, t);
    out.value36 = lerpValue(from.value36, to.value36, t);
}
