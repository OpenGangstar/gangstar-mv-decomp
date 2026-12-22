// PhysicAttributes::Clean(), Miami reconstruction.
// Adapted from gangstar-wch 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/PhysicAttributes.cpp:540 (see src/game/world/WCH-LICENSE.txt).
// Miami iterates a stored mesh-buffer count instead of the heightmap node, keeps four neighbour
// tables per buffer, frees overlapping lists through their per-triangle counts, and also releases
// the packed heightmap index and position tables. The heightmap node is not dropped here.
// Partial ABI views only.

struct HeightmapVertex {
    short x, y, z;
};

template<class T>
static inline void cleanPhysicArray(T*& array)
{
    if (array)
        delete[] array;
    array = 0;
}

class PhysicAttributes {
public:
    static void Clean();

    static int s_meshBufferCnt;
    static unsigned short*** s_neighbors;
    static unsigned short*** s_overlapping;
    static unsigned short** s_overlappingCnt;
    static unsigned char** s_neighborsWrongWay;
    static unsigned short* s_neighborsCnt;
    static unsigned short* s_cliffVertexKeyMap;
    static unsigned short* s_cliffTriMap;
    static unsigned short** s_heightmapIndex;
    static HeightmapVertex* s_heightmapPosition;
    static float** s_nodeCost;
};

void PhysicAttributes::Clean()
{
    for (int i = 0; i < s_meshBufferCnt; ++i) {
        for (int j = 0; j < 4; ++j)
            cleanPhysicArray(s_neighbors[i][j]);
        cleanPhysicArray(s_neighbors[i]);
        cleanPhysicArray(s_neighborsWrongWay[i]);
        for (int j = 0; j < static_cast<unsigned short>(s_neighborsCnt[i] / 3); ++j) {
            if (s_overlappingCnt[i][j])
                cleanPhysicArray(s_overlapping[i][j]);
        }
        cleanPhysicArray(s_overlapping[i]);
        cleanPhysicArray(s_overlappingCnt[i]);
        cleanPhysicArray(s_heightmapIndex[i]);
    }
    cleanPhysicArray(s_neighbors);
    cleanPhysicArray(s_neighborsWrongWay);
    cleanPhysicArray(s_neighborsCnt);
    cleanPhysicArray(s_cliffVertexKeyMap);
    cleanPhysicArray(s_cliffTriMap);
    cleanPhysicArray(s_overlapping);
    cleanPhysicArray(s_overlappingCnt);
    cleanPhysicArray(s_heightmapPosition);
    cleanPhysicArray(s_heightmapIndex);
    if (s_nodeCost) {
        for (int i = 0; i < 2; ++i)
            cleanPhysicArray(s_nodeCost[i]);
        cleanPhysicArray(s_nodeCost);
    }
}
