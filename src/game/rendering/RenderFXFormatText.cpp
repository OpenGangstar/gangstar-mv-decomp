// Reconstructed from Miami retail assembly.
//
// RenderFX::FormatHTML/FormatText print into the translation unit's shared
// 8 KB string buffer and pass it to SetText. The TU also carries
// glitch::ps::vHalf from the particle headers; its dynamic initializer puts
// it first in the TU's .bss, ahead of s_stringBuffer.

typedef __builtin_va_list va_list;

extern "C" int vsprintf(char* buffer, const char* format, va_list args);

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X;
    T Y;
    T Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

namespace gameswf {
class character;
}

class RenderFX {
public:
    void SetText(gameswf::character* character, const char* text, bool html);
    void SetText(const char* name, const char* text, bool html);
    void FormatHTML(const char* name, const char* format, ...);
    void FormatText(const char* name, const char* format, ...);
    void FormatHTML(gameswf::character* character, const char* format, ...);
    void FormatText(gameswf::character* character, const char* format, ...);
};

static char s_stringBuffer[8192];

void RenderFX::FormatHTML(const char* name, const char* format, ...)
{
    va_list args;
    __builtin_va_start(args, format);
    vsprintf(s_stringBuffer, format, args);
    SetText(name, s_stringBuffer, true);
}

void RenderFX::FormatText(const char* name, const char* format, ...)
{
    va_list args;
    __builtin_va_start(args, format);
    vsprintf(s_stringBuffer, format, args);
    SetText(name, s_stringBuffer, false);
}

void RenderFX::FormatHTML(gameswf::character* character, const char* format, ...)
{
    va_list args;
    __builtin_va_start(args, format);
    vsprintf(s_stringBuffer, format, args);
    SetText(character, s_stringBuffer, true);
}

void RenderFX::FormatText(gameswf::character* character, const char* format, ...)
{
    va_list args;
    __builtin_va_start(args, format);
    vsprintf(s_stringBuffer, format, args);
    SetText(character, s_stringBuffer, false);
}
