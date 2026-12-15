// Reconstructed from Miami retail assembly.
// Byte-channel colour interpolation: each channel is
// (unsigned char)(from + t * (to - from)) via soft-float
// (__aeabi_i2f/fmul/fadd PLT, ARM libgcc __aeabi_f2uiz).
// glitch::video::SColor interpolates byte 3 (alpha) first, then bytes 0..2;
// glf::color_argb interpolates bytes 0..3 in order.

namespace glitch { namespace video {
struct SColor {
    unsigned char c0;
    unsigned char c1;
    unsigned char c2;
    unsigned char alpha;
};
} }

namespace glf {
struct color_argb {
    unsigned char c0;
    unsigned char c1;
    unsigned char c2;
    unsigned char c3;
};
}

static inline unsigned char lerpByte(unsigned char from, unsigned char to, float t)
{
    return (unsigned char)(from + t * (to - from));
}

void lerpColor(glitch::video::SColor& out, const glitch::video::SColor& from,
               const glitch::video::SColor& to, float t)
{
    out.alpha = lerpByte(from.alpha, to.alpha, t);
    out.c0 = lerpByte(from.c0, to.c0, t);
    out.c1 = lerpByte(from.c1, to.c1, t);
    out.c2 = lerpByte(from.c2, to.c2, t);
}

void lerpColor(glf::color_argb& out, const glf::color_argb& from,
               const glf::color_argb& to, float t)
{
    out.c0 = lerpByte(from.c0, to.c0, t);
    out.c1 = lerpByte(from.c1, to.c1, t);
    out.c2 = lerpByte(from.c2, to.c2, t);
    out.c3 = lerpByte(from.c3, to.c3, t);
}
