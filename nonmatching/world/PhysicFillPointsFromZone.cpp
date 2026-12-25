// Inactive research source (attempt 25); no credit yet, although every byte agrees with retail.
// See PhysicFillPointsFromZone.md. The complete change against src/game/world/PhysicAttributes.cpp, with the
// quaternion members, the changed GetHeightmapPosition and AddDynamicCollisionShapes, is in
// PhysicUpdateManagedBroadPhase.patch.

// One spawn position taken from a triangle of the navigation heightmap.
struct SpawnPointInfo {
    SpawnPointInfo()
        : surface(0), triangle(0), position(glitch::core::noInit), rotation(glitch::core::noInit)
    {
        __builtin_memset(this, 0, sizeof(*this));
    }
    unsigned char surface;             // +0
    unsigned char laneCount;           // +1
    unsigned short triangle;           // +2
    short linkedId;                    // +4
    vector3df position;                // +8
    glitch::core::quaternion rotation; // +20
    void* owner;                       // +36
    void* link;                        // +40
};

// Centre of a heightmap triangle.
static inline vector3df heightmapCenter(int region, int first)
{
    const vector3df a = PhysicAttributes::GetHeightmapPosition(region, first);
    const vector3df b = PhysicAttributes::GetHeightmapPosition(region, first + 1);
    const vector3df c = PhysicAttributes::GetHeightmapPosition(region, first + 2);
    vector3df center;
    center.X = (a.X + b.X + c.X) * (1.0f / 3.0f);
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
    unsigned int materialCount = 0;
    const int* materials = 0;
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
                __builtin_memcpy(&info.rotation, &rotation, sizeof(info.rotation));
                points.push_back(info);
            }
        }
    }
}
