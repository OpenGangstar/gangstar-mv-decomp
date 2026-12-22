// PhysicAttributes::UpdateDynamicCollisions(), Miami reconstruction from retail assembly.
// Destroys the previous dynamic collision bodies, then adds collision shapes for the three
// vertices of the current heightmap triangle and for the opposite vertex of each neighbouring
// triangle (neighbour value: region in the top 3 bits, triangle in the low 13; 0x1fff = none).
// Partial ABI views only.

class b2Body {
public:
    unsigned char unobserved0[144];
    void* userData;                            // +144
};

class b2World {
public:
    void DestroyBody(b2Body* body);
};

class Box2DUserInfo {
public:
    ~Box2DUserInfo();
    static void Free(void* storage);
};

template <class T>
class BodyVector {
public:
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
    void clear()
    {
        if (start != finish)
            finish = start;
    }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};

struct HeightmapLocation {
    unsigned short region;
    unsigned short index;
};

class PhysicAttributes {
public:
    void UpdateDynamicCollisions();
    void AddDynamicCollisionShapes(unsigned short vertex);

    static b2World* s_world;
    static unsigned short*** s_neighbors;
    static unsigned short** s_heightmapIndex;

    unsigned char unobserved0[32];
    BodyVector<b2Body*> dynamicBodies;         // +32
    unsigned char unobserved44[4];
    HeightmapLocation* location;               // +48
};

void PhysicAttributes::UpdateDynamicCollisions()
{
    for (int i = 0; i < dynamicBodies.size(); ++i) {
        b2Body* body = dynamicBodies[i];
        Box2DUserInfo* info = static_cast<Box2DUserInfo*>(body->userData);
        if (info) {
            info->~Box2DUserInfo();
            Box2DUserInfo::Free(info);
            body->userData = 0;
        }
        s_world->DestroyBody(body);
    }
    dynamicBodies.clear();

    HeightmapLocation* here = location;
    AddDynamicCollisionShapes(s_heightmapIndex[here->region][here->index]);
    AddDynamicCollisionShapes(s_heightmapIndex[here->region][here->index + 1]);
    AddDynamicCollisionShapes(s_heightmapIndex[here->region][here->index + 2]);

    for (int side = 0; side < 3; ++side) {
        unsigned short region = here->region;
        unsigned short index = here->index;
        unsigned int neighbor = s_neighbors[region][side][static_cast<unsigned short>(index / 3)];
        int neighborIndex = (neighbor & 0x1fff) * 3;
        if (neighborIndex == 0x1fff * 3)
            continue;
        const unsigned short* mine = s_heightmapIndex[region];
        const unsigned short* other = &s_heightmapIndex[neighbor >> 13][neighborIndex];
        int k;
        for (k = 0; k < 3; ++k) {
            unsigned short vertex = other[k];
            if (vertex != mine[index] && vertex != mine[index + 1] && vertex != mine[index + 2])
                break;
        }
        if (k != 3)
            AddDynamicCollisionShapes(other[k]);
    }
}
