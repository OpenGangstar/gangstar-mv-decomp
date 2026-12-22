// PhysicAttributes::UpdateEdgesCollisions(int), Miami reconstruction.
// Adapted from gangstar-wch 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/PhysicAttributes.cpp:498 (see src/game/world/WCH-LICENSE.txt).
// Miami packs each neighbour as a 13-bit triangle number and a 3-bit region, reads indices from
// the global index tables, and after the direct neighbour walks the triangle fan around the
// shared vertex, adding a collision shape for each outer vertex until it returns to the
// current triangle.
// Partial ABI views only.

class Box2DUserInfo {
public:
    ~Box2DUserInfo();
    static void Free(void* pointer);
    static void operator delete(void* pointer) { Free(pointer); }
};

class b2Body {
public:
    unsigned char unobserved0[144];
    Box2DUserInfo* userData;                                 // +144
};

class b2World {
public:
    void DestroyBody(b2Body* body);
};

struct PhysicInfo {
    unsigned short region;                                   // 0x00
    unsigned short surface;                                  // 0x02
    unsigned char unknown04[0x5c - 0x04];
    b2Body* bodies[12];                                      // 0x5c
    bool onGround;                                           // 0x8c
    unsigned char unknown8d[0xd0 - 0x8d];
};

class PhysicAttributes {
public:
    void UpdateEdgesCollisions(int slot);
    void AddCollisionShapes(int slot, unsigned short vertex);

    static b2World* s_world;
    static unsigned short** s_heightmapIndex;
    static unsigned short*** s_neighbors;

    unsigned char unknown0[0x30];
    PhysicInfo* info;                                        // 0x30
};

void PhysicAttributes::UpdateEdgesCollisions(int slot)
{
    PhysicInfo& current = info[slot];
    if (!current.onGround)
        return;
    for (int i = 0; i < 12; ++i) {
        if (current.bodies[i]) {
            if (current.bodies[i]->userData) {
                delete current.bodies[i]->userData;
                current.bodies[i]->userData = 0;
            }
            s_world->DestroyBody(current.bodies[i]);
            current.bodies[i] = 0;
        }
    }

    unsigned short* indices = s_heightmapIndex[current.region];
    unsigned short vertices[3];
    const unsigned short first = indices[current.surface];
    vertices[0] = first;
    const unsigned short second = indices[current.surface + 1];
    vertices[1] = second;
    const unsigned short third = indices[current.surface + 2];
    vertices[2] = third;
    AddCollisionShapes(slot, first);
    AddCollisionShapes(slot, second);
    AddCollisionShapes(slot, third);

    for (int edge = 0; edge < 3; ++edge) {
        const int region = current.region;
        const int surface = current.surface;
        const unsigned int neighbor = s_neighbors[region][edge][static_cast<unsigned short>(surface / 3)];
        const unsigned int triangle = (neighbor & 0x1fff) * 3;
        if (triangle == 0x1fff * 3)
            continue;
        const int neighborRegion = neighbor >> 13;
        const unsigned short* own = s_heightmapIndex[region];
        const unsigned short* adjacent = s_heightmapIndex[neighborRegion];
        for (int k = 0; k < 3; ++k) {
            const unsigned short candidate = adjacent[triangle + k];
            if (candidate != own[surface] && candidate != own[surface + 1] && candidate != own[surface + 2]) {
                AddCollisionShapes(slot, candidate);
                break;
            }
        }

        unsigned int previousTriangle = surface;
        int previousRegion = region;
        unsigned int currentTriangle = triangle;
        int currentRegion = neighborRegion;
        unsigned short** neighbors = s_neighbors[neighborRegion];
        for (;;) {
            for (int j = 0; j < 3; ++j) {
                const unsigned int next = neighbors[j][currentTriangle / 3];
                const unsigned int nextTriangle = (next & 0x1fff) * 3;
                if (nextTriangle == 0x1fff * 3)
                    goto nextEdge;
                const int nextRegion = next >> 13;
                if (previousTriangle == nextTriangle && previousRegion == nextRegion)
                    continue;
                const unsigned short* nextIndices = s_heightmapIndex[nextRegion];
                for (int k = 0; k < 3; ++k) {
                    if (nextIndices[nextTriangle + k] == vertices[edge]) {
                        const unsigned short candidate = nextIndices[nextTriangle + (k + 2) % 3];
                        if (candidate == first || candidate == second || candidate == third)
                            goto nextEdge;
                        AddCollisionShapes(slot, candidate);
                        previousRegion = currentRegion;
                        currentRegion = nextRegion;
                        neighbors = s_neighbors[nextRegion];
                        previousTriangle = currentTriangle;
                        currentTriangle = nextTriangle;
                        j = 0;
                        break;
                    }
                }
            }
        }
    nextEdge:;
    }
}
