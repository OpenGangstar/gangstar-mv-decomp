// Reconstructed from Miami retail assembly.
// Partial Miami ABI view; ~Trail is the key function and is not defined here,
// so the vtable stays external.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    T X, Y, Z;
};
} // namespace core
} // namespace glitch

template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}

private:
    T* px;
};

class Trail {
public:
    Trail();
    virtual ~Trail();
    void SetSegmentWidth(float width);

private:
    int maxPoints; // +4
    int unknown8;
    int unknown12;
    int unknown16; // +16
    int unknown20;
    int unknown24;
    int unknown28;
    int unknown32;
    int unknown36;
    int unknown40;
    int unknown44;
    glitch::core::vector3d<float> origin; // +48
    int unknown60;
    unsigned char colorB; // +64
    unsigned char colorG;
    unsigned char colorR;
    unsigned char colorA; // +67
    bool active;          // +68
    intrusive_ptr<void> material; // +72
    intrusive_ptr<void> texture;  // +76
    intrusive_ptr<void> buffer;   // +80
};

Trail::Trail()
{
    maxPoints = 600;
    SetSegmentWidth(25.0f);
    colorA = 0xff;
    colorR = 0xff;
    colorG = 0xff;
    colorB = 0xff;
    unknown16 = 0;
    unknown20 = 0;
    unknown24 = 0;
    unknown28 = 0;
    unknown32 = 0;
    unknown36 = 0;
    unknown40 = 0;
    unknown44 = 0;
    active = false;
}
