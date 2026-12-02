// Isolated observed four-byte color-storage view for Miami DayTime.cpp.
// Original member names, constructors and complete class declarations remain unknown.
namespace glitch {
namespace video {
struct SColor {
    unsigned char bytes[4];
};
}
}

void lerpColor(glitch::video::SColor& out, const glitch::video::SColor& first,
               const glitch::video::SColor& second, float amount)
{
    out.bytes[3] = static_cast<unsigned char>(static_cast<float>(static_cast<int>(first.bytes[3]))
        + amount * static_cast<float>(second.bytes[3] - first.bytes[3]));
    out.bytes[0] = static_cast<unsigned char>(static_cast<float>(static_cast<int>(first.bytes[0]))
        + amount * static_cast<float>(second.bytes[0] - first.bytes[0]));
    out.bytes[1] = static_cast<unsigned char>(static_cast<float>(static_cast<int>(first.bytes[1]))
        + amount * static_cast<float>(second.bytes[1] - first.bytes[1]));
    out.bytes[2] = static_cast<unsigned char>(static_cast<float>(static_cast<int>(first.bytes[2]))
        + amount * static_cast<float>(second.bytes[2] - first.bytes[2]));
}
