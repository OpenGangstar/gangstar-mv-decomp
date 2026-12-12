// Adapted from WCH src/game/characters/PhysicAttributes.cpp:1279-1417,
// commit 69988911f45f44aa0abe5305ed57be7161e1d984. See the MIT notice
// in src/game/rendering/WCH-LICENSE.txt. Partial Miami ABI views only.

extern "C" long lrand48();

namespace glitch {
namespace core {
// The caller supplies an address for the by-value argument. A nontrivial
// copy constructor models that ABI while preserving the value signature.
template<class T> struct vector3d {
    T x, y, z;

    vector3d(T a, T b, T c) : x(a), y(b), z(c) {}
    vector3d(const vector3d& v) : x(v.x), y(v.y), z(v.z) {}
};
}
}

typedef glitch::core::vector3d<float> Position;

struct HeightVertex {
    short x, y, z;

    Position unpack() const
    {
        return Position(x * 4, y * 4, z);
    }
};

struct PhysicInfo {
    unsigned short buffer;
    unsigned short triangle;
    unsigned char unknown04[0x50 - 4];
    unsigned short side;
    unsigned short previous;
    unsigned short previousBuffer;
    unsigned short lane;
    unsigned char enteringIntersection;
    unsigned char unknown59[0xd0 - 0x59];
};

class PhysicAttributes {
public:
    Position GetNextRandomPos(int slot, int mode, Position position);

private:
    static Position GetRandomDestination(unsigned short material, unsigned short& surface,
                                         const Position& origin, float minimum, float maximum);
    static unsigned short*** s_neighbors;
    static unsigned char** s_neighborsWrongWay;
    static float** s_nodeCost;
    static unsigned short** s_heightmapIndex;
    static HeightVertex* s_heightmapPosition;
    static int MATERIAL_TYPE_ROAD;
    static int MATERIAL_TYPE_INTERSECTION;
    static int MATERIAL_TYPE_SIDEWALK;

    unsigned char unknown00[0x30];
    PhysicInfo* info;
    unsigned char unknown34[4];
    int intersectionGuard;
};

// The low 13 bits identify a triangle. The high three select its buffer.
static inline unsigned short triangleOffset(unsigned short neighbor)
{
    return (neighbor & 0x1fff) * 3;
}

static inline bool wrongWay(unsigned char flags, int edge)
{
    return (flags & 3) == edge + 1 || ((flags >> 2) & 3) == edge + 1;
}

Position PhysicAttributes::GetNextRandomPos(int slot, int mode, Position position)
{
    PhysicInfo& state = info[slot];
    if (state.triangle == 0x5ffd)
        return position;

    const unsigned short buffer = state.previousBuffer;
    const int previous = state.previous;
    const unsigned short side = state.side;
    if (side == 0xffff) {
        float best = 9999999.0f;
        int bestEdge = 0;
        for (int i = 0; i < 3; ++i) {
            const unsigned short tri = state.triangle / 3;
            const unsigned short neighbor = s_neighbors[state.buffer][i][tri];
            if (triangleOffset(neighbor) == 0x5ffd || s_nodeCost[mode][static_cast<unsigned int>(neighbor) >> 13] == 999.0f)
                continue;
            if (mode == 1 && wrongWay(s_neighborsWrongWay[state.buffer][tri], i))
                continue;

            const unsigned short* indices = s_heightmapIndex[state.buffer];
            const Position a = s_heightmapPosition[indices[state.triangle + i]].unpack();
            const Position b = s_heightmapPosition[indices[state.triangle + (i + 1) % 3]].unpack();
            const float dx = (a.x + b.x) * 0.5f - position.x;
            const float dy = (a.y + b.y) * 0.5f - position.y;
            const float dz = (a.z + b.z) * 0.5f - position.z;
            const float distance = dx * dx + dy * dy + dz * dz;
            if (best > distance) {
                best = distance;
                bestEdge = i;
            }
        }
        state.side = bestEdge;
        state.previous = state.triangle;
        state.previousBuffer = state.buffer;
    } else {
        const int tri = previous / 3;
        state.previous = triangleOffset(s_neighbors[buffer][side][tri]);
        state.previousBuffer = static_cast<unsigned int>(s_neighbors[buffer][side][tri]) >> 13;
    }

    // Try each side once from a random start. Keep the return edge as
    // a fallback while looking for a different traversable neighbor.
    const int start = lrand48() % 3;
    int i = start;
    bool wrapped = false;
    int chosen = -1;
    while (!(wrapped && i == start)) {
        if (i > 2) {
            i = 0;
            wrapped = true;
            if (i == start)
                break;
        }
        const unsigned short tri = state.previous / 3;
        const unsigned short neighbor = s_neighbors[state.previousBuffer][i][tri];
        const unsigned short next = triangleOffset(neighbor);
        if (next == 0x5ffd || s_nodeCost[mode][static_cast<unsigned int>(neighbor) >> 13] == 999.0f) {
            ++i;
            continue;
        }
        if (next == previous) {
            chosen = i;
            ++i;
            continue;
        }
        if (mode == 1 && wrongWay(s_neighborsWrongWay[state.previousBuffer][tri], i)) {
            ++i;
            continue;
        }
        chosen = i;
        break;
    }

    int exitEdge = chosen;
    if (mode != 1 && chosen == -1) {
        unsigned short surface;
        const Position destination = GetRandomDestination(MATERIAL_TYPE_SIDEWALK, surface,
                                                          position, 0.0f, 0.0f);
        state.previousBuffer = MATERIAL_TYPE_SIDEWALK;
        state.previous = surface;
        state.side = 0xffff;
        return destination;
    }
    if (chosen == -1)
        exitEdge = 0;

    if (mode == 1 && ((s_neighborsWrongWay[state.previousBuffer][state.previous / 3] >> 4) & 3)
                     == exitEdge + 1) {
        const unsigned int oldTriangle = state.previous;
        const int oldBuffer = state.previousBuffer;
        const unsigned short tri = oldTriangle / 3;
        state.previous = triangleOffset(s_neighbors[oldBuffer][exitEdge][tri]);
        state.previousBuffer = s_neighbors[oldBuffer][exitEdge][tri] >> 13;
        const unsigned short nextTri = state.previous / 3;
        for (int j = 0; j < 3; ++j) {
            const unsigned short neighbor = s_neighbors[state.previousBuffer][j][nextTri];
            if (triangleOffset(neighbor) == oldTriangle && (static_cast<unsigned int>(neighbor) >> 13) == oldBuffer) {
                state.side = (j + 1) % 3;
                break;
            }
        }
    } else {
        state.side = exitEdge;
    }

    if (state.previousBuffer == MATERIAL_TYPE_ROAD
        && (static_cast<unsigned int>(s_neighbors[state.previousBuffer][state.side][state.previous / 3]) >> 13)
           == MATERIAL_TYPE_INTERSECTION
        && intersectionGuard <= 0) {
        state.enteringIntersection = 1;
        intersectionGuard = 5000;
    }

    const unsigned short* indices = s_heightmapIndex[state.previousBuffer];
    const Position end = s_heightmapPosition[indices[state.previous + (state.side + 1) % 3]].unpack();
    const Position origin = s_heightmapPosition[indices[state.previous + state.side]].unpack();
    const Position edge(end.x - origin.x, end.y - origin.y, end.z - origin.z);
    int lanes = static_cast<unsigned int>(s_neighborsWrongWay[state.previousBuffer][state.previous / 3]) >> 6;
    if (lanes == 0)
        lanes = 1;
    if (state.lane > lanes)
        state.lane = lanes;

    const float offset = state.lane * 2.0f - 1.0f;
    const float width = 1.0f / (lanes * 2.0f);
    const Position base = s_heightmapPosition[s_heightmapIndex[state.previousBuffer]
                                             [state.previous + state.side]].unpack();
    return Position(base.x + edge.x * offset * width,
                    base.y + edge.y * offset * width,
                    base.z + edge.z * offset * width);
}
