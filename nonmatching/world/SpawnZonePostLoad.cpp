// Nonmatching candidate; see SpawnZonePostLoad.md.
// Uses the class views of src/game/world/SpawnPoint.cpp with these changes:
// - `points` (+124) is a SpawnPointInfoVector with
//   `void reserve(unsigned int count)`, which calls the external
//   std::vector<const SpawnPointInfo*, GameAllocator<const SpawnPointInfo*> >::reserve;
//   GetVisiblePoints then needs `SpawnPointInfo* point = const_cast<SpawnPointInfo*>(points.start[i])`;
// - the growth stand-in and SpawnPointInfoVector::push_back come before this function;
// - PhysicAttributes has `static void FillPointsFromZone(int kind,
//   const glitch::core::aabbox3d<float>& box,
//   std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> >& points);`
// - aabbox3d gets the member below, and SpawnPointInfo the layout below.

#if 0 // aabbox3d member
    bool isPointInside(const vector3d<T>& p) const
    {
        bool inside = p.X >= MinEdge.X && p.X <= MaxEdge.X;
        inside &= p.Y >= MinEdge.Y && p.Y <= MaxEdge.Y;
        inside &= p.Z >= MinEdge.Z && p.Z <= MaxEdge.Z;
        return inside;
    }
#endif

struct SpawnPointInfo {
    SpawnPointInfo() { memset(this, 0, sizeof(*this)); }

    unsigned char region;               // +0
    unsigned short surface;             // +2
    short linkedId;                     // +4
    vector3df position;                 // +8
    glitch::core::quaternion rotation;  // +20
    SpawnZoneOwner* owner;              // +36
    void* link;                         // +40
};

typedef std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> > SpawnPointInfoList;

namespace std {
template <> void SpawnPointInfoList::push_back(const SpawnPointInfo& value);
}

// Collects the zone's points, from the placed spawn points or from the height map, and
// lists all of them.
void SpawnZone::PostLoad()
{
    if (kind == 17 || kind == 6 || kind == 5) {
        for (SpawnPoint** it = s_spawnPoints.begin(); it != s_spawnPoints.end(); ++it) {
            SpawnPoint* point = *it;
            if (point->kind == 17 || point->kind == 6 || point->kind == 5) {
                const vector3df position = point->position;
                if (box.isPointInside(position)) {
                    SpawnPointInfo info;
                    info.region = point->physicsType;
                    info.surface = point->physicsFlags;
                    info.linkedId = -1;
                    info.position = position;
                    info.rotation = point->rotation;
                    info.owner = reinterpret_cast<SpawnZoneOwner*>(point);
                    reinterpret_cast<SpawnPointInfoList&>(roadBlocks).push_back(info);
                }
            }
        }
    } else if (kind == 16) {
        for (SpawnPoint** it = s_spawnPoints.begin(); it != s_spawnPoints.end(); ++it) {
            SpawnPoint* point = *it;
            if (point->kind == 16) {
                SpawnPointInfo info;
                info.region = point->physicsType;
                info.surface = point->physicsFlags;
                info.linkedId = -1;
                info.position.X = point->position.X;
                info.position.Y = point->position.Y;
                info.position.Z = point->position.Z;
                info.rotation = point->rotation;
                info.owner = reinterpret_cast<SpawnZoneOwner*>(point);
                reinterpret_cast<SpawnPointInfoList&>(roadBlocks).push_back(info);
            }
        }
    } else {
        PhysicAttributes::FillPointsFromZone(kind, box, reinterpret_cast<SpawnPointInfoList&>(roadBlocks));
    }
    points.reserve(roadBlocks.size());
    for (unsigned int i = 0; i < roadBlocks.size(); ++i)
        points.push_back(reinterpret_cast<SpawnPointInfo*>(&roadBlocks.start[i]));
}
