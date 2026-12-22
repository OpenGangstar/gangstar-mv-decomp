// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: bounding box +44..+64, colours +68/+72/+76.

namespace glitch {
namespace core {
template<class T> struct vector3d {
    T X, Y, Z;
};
} // namespace core
namespace video {
struct SColor {
    unsigned int color;
};
} // namespace video
} // namespace glitch

void lerpColor(glitch::video::SColor& out, const glitch::video::SColor& from,
               const glitch::video::SColor& to, float t);

class EnvZone {
public:
    bool Contains(const glitch::core::vector3d<float>& point);
    void Mix(EnvZone* other, float t, glitch::video::SColor& ambient,
             glitch::video::SColor& fog, glitch::video::SColor& light);

private:
    unsigned char unknown0[44];
    glitch::core::vector3d<float> minEdge; // +44
    glitch::core::vector3d<float> maxEdge; // +56
    glitch::video::SColor ambientColor;    // +68
    glitch::video::SColor fogColor;        // +72
    glitch::video::SColor lightColor;      // +76
};

bool EnvZone::Contains(const glitch::core::vector3d<float>& point)
{
    return (minEdge.X <= point.X && point.X <= maxEdge.X)
         & (minEdge.Y <= point.Y && point.Y <= maxEdge.Y)
         & (minEdge.Z <= point.Z && point.Z <= maxEdge.Z);
}

void EnvZone::Mix(EnvZone* other, float t, glitch::video::SColor& ambient,
                  glitch::video::SColor& fog, glitch::video::SColor& light)
{
    if (!other)
        other = this;
    lerpColor(ambient, other->ambientColor, ambientColor, t);
    lerpColor(fog, other->fogColor, fogColor, t);
    lerpColor(light, other->lightColor, lightColor, t);
}
