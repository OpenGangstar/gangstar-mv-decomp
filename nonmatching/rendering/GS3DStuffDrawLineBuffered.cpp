// Reconstructed from Miami retail assembly.
// push_back overflow paths call GCC IPA clones, reached through asm-label externs.

inline void* operator new(unsigned int, void* place) { return place; }

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X;
    T Y;
    T Z;
};
}
namespace video {
struct SColor {
    unsigned char r, g, b, a;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

void insertPositionOverflow(vector3df* position, const vector3df& value, unsigned int count, bool atEnd)
    __asm__("_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb.clone.22");
void insertColorOverflow(glitch::video::SColor* position, const glitch::video::SColor& value, unsigned int count, bool atEnd)
    __asm__("_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE22_M_insert_overflow_auxEPS2_RKS2_RKSt12__false_typejb.clone.28");
void insertIndexOverflow(unsigned short* position, const unsigned short& value, unsigned int count, bool atEnd)
    __asm__("_ZNSt6vectorIt13GameAllocatorItEE18_M_insert_overflowEPtRKtRKSt11__true_typejb.clone.27");

struct PositionList {
    void push_back(const vector3df& value)
    {
        if (_M_finish != _M_end_of_storage) {
            new (_M_finish) vector3df(value);
            ++_M_finish;
        } else {
            insertPositionOverflow(_M_finish, value, 1, true);
        }
    }

    vector3df* _M_start;
    vector3df* _M_finish;
    vector3df* _M_end_of_storage;
};

struct ColorList {
    void push_back(const glitch::video::SColor& value)
    {
        if (_M_finish != _M_end_of_storage) {
            new (_M_finish) glitch::video::SColor(value);
            ++_M_finish;
        } else {
            insertColorOverflow(_M_finish, value, 1, true);
        }
    }

    glitch::video::SColor* _M_start;
    glitch::video::SColor* _M_finish;
    glitch::video::SColor* _M_end_of_storage;
};

struct IndexList {
    unsigned int size() const { return _M_finish - _M_start; }

    void push_back(const unsigned short& value)
    {
        if (_M_finish != _M_end_of_storage) {
            *_M_finish = value;
            ++_M_finish;
        } else {
            insertIndexOverflow(_M_finish, value, 1, true);
        }
    }

    unsigned short* _M_start;
    unsigned short* _M_finish;
    unsigned short* _M_end_of_storage;
};

class GS3DStuff {
public:
    static void draw3DLineBuffered(const vector3df& start, const vector3df& end, glitch::video::SColor color);

    static PositionList BufferedLinePositions;
    static ColorList BufferedLineColor;
    static IndexList BufferedLineIndexes;
};

void GS3DStuff::draw3DLineBuffered(const vector3df& start, const vector3df& end, glitch::video::SColor color)
{
    BufferedLinePositions.push_back(start);
    BufferedLinePositions.push_back(end);
    BufferedLineColor.push_back(color);
    BufferedLineColor.push_back(color);
    BufferedLineIndexes.push_back(BufferedLineIndexes.size());
    BufferedLineIndexes.push_back(BufferedLineIndexes.size());
}
