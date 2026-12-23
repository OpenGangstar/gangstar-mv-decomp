// Inactive research source; no credit. See PhysicFillPointsFromZone.md.
// Uses the class views of src/game/world/PhysicAttributes.cpp and these declarations.
// quaternion also needs a constructor taking X, Y, Z and W.

// One spawn position taken from a triangle of the navigation heightmap.
struct SpawnPointInfo {
    SpawnPointInfo() : unknown4(0), owner(0), link(0) {}
    unsigned char surface;             // +0
    unsigned char laneCount;           // +1
    unsigned short triangle;           // +2
    int unknown4;                      // +4
    vector3df position;                // +8
    glitch::core::quaternion rotation; // +20
    void* owner;                       // +36
    void* link;                        // +40
};

namespace std {
template <class T, class A> class vector {
public:
    void push_back(const T& value);
};
} // namespace std

// One corner of a heightmap triangle. The constructor converts the height and Y at once; X
// stays packed until the centre is computed.
struct HeightmapCorner {
    HeightmapCorner(int region, int index)
        : vertex(PhysicAttributes::s_heightmapPosition[PhysicAttributes::s_heightmapIndex[region][index]]),
          Y(vertex.y * 4), Z(vertex.z) {}
    const HeightmapVertex& vertex;
    float Y;
    float Z;
};

// Centre of a heightmap triangle; X and Y are stored in quarter units.
static inline vector3df heightmapCenter(int region, int first)
{
    const HeightmapCorner a(region, first);
    const HeightmapCorner b(region, first + 1);
    const HeightmapCorner c(region, first + 2);
    vector3df center;
    center.X = ((float)(a.vertex.x * 4) + (float)(b.vertex.x * 4) + (float)(c.vertex.x * 4)) * (1.0f / 3.0f);
    center.Y = (a.Y + b.Y + c.Y) * (1.0f / 3.0f);
    center.Z = (a.Z + b.Z + c.Z) * (1.0f / 3.0f);
    return center;
}

static inline float clampToRange(float value, float low, float high)
{
    return high < value ? high : (low > value ? low : value);
}

// Appends one spawn point per triangle centre inside the zone: pavements and parks for
// pedestrians (8), roads for cars (3) and water for boats (5). Only every fourth park
// triangle is used, and only road points carry a rotation.
void PhysicAttributes::FillPointsFromZone(int type, const aabbox3df& zone,
                                          std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> >& points)
{
    const int* materials = 0;
    unsigned int materialCount = 0;
    if (type == 8) {
        static int civMatIds[] = { MATERIAL_TYPE_SIDEWALK, MATERIAL_TYPE_PARK };
        materials = civMatIds;
        materialCount = 2;
    } else if (type == 3) {
        static int carMatIds[] = { MATERIAL_TYPE_ROAD };
        materials = carMatIds;
        materialCount = 1;
    } else if (type == 5) {
        static int boatMatIds[] = { MATERIAL_TYPE_WATER };
        materials = boatMatIds;
        materialCount = 1;
    }
    for (int m = 0; m < materialCount; ++m) {
        const int material = materials[m];
        const unsigned int indexCount = s_neighborsCnt[material];
        int found = 0;
        for (int i = 0; i < indexCount; i += 3) {
            const vector3df center = heightmapCenter(material, i);
            const float height = clampToRange(center.Z, zone.MinEdge.Z, zone.MaxEdge.Z);
            bool inside = zone.MinEdge.X <= center.X && zone.MaxEdge.X >= center.X;
            inside &= zone.MinEdge.Y <= center.Y && zone.MaxEdge.Y >= center.Y;
            inside &= zone.MinEdge.Z <= height && zone.MaxEdge.Z >= height;
            if (inside) {
                glitch::core::quaternion rotation(0.0f, 0.0f, 0.0f, 0.0f);
                if (material == MATERIAL_TYPE_ROAD)
                    rotation = GetRotationFromTri(material, i);
                ++found;
                if (material == MATERIAL_TYPE_PARK && found % 4 != 0)
                    continue;
                SpawnPointInfo info;
                info.surface = material;
                info.laneCount = 1;
                info.triangle = i;
                info.position = center;
                info.rotation = rotation;
                points.push_back(info);
            }
        }
    }
}
