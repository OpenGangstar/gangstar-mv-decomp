// Miami Vehicle::adjustPosForSquishedPedestrian, reconstructed from the pinned
// Miami listing (no WCH counterpart). Observed offsets: wheel count +0x84,
// wheel array +0x88 (72-byte entries, position at +12, adjusted height at +36).
namespace glitch {
namespace core {
template <class T> struct vector3d {
    T X, Y, Z;
};
template <class T> struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
    bool isPointInside(const vector3d<T>& p) const
    {
        return p.X >= MinEdge.X && p.X <= MaxEdge.X && p.Y >= MinEdge.Y && p.Y <= MaxEdge.Y
            && p.Z >= MinEdge.Z && p.Z <= MaxEdge.Z;
    }
};
}
}

struct VehicleWheel {
    unsigned char pad0[12];
    glitch::core::vector3d<float> position;
    unsigned char pad1[36 - 24];
    float squishHeight;
    unsigned char pad2[72 - 40];
};

class Vehicle {
public:
    void adjustPosForSquishedPedestrian(const glitch::core::aabbox3d<float>& box);

    unsigned char pad0[0x84];
    int m_wheelCount;
    VehicleWheel* m_wheels;
};

void Vehicle::adjustPosForSquishedPedestrian(const glitch::core::aabbox3d<float>& box)
{
    for (int i = 0; i < m_wheelCount; ++i) {
        VehicleWheel& wheel = m_wheels[i];
        if (box.isPointInside(wheel.position))
            wheel.squishHeight = box.MaxEdge.Z;
    }
}
