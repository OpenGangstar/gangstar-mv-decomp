// Reconstructed from Miami retail assembly.
// Partial Miami ABI view; ~Trail is the key function and is not defined here,
// so the vtable stays external. Sizes the point ring and its index counts,
// allocates the zeroed point records and builds the mesh scene node.

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new[](unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

struct TrailPoint {
    TrailPoint() : x(0), y(0), z(0), nx(0), ny(0), nz(0), time(0.0f) {}
    int x, y, z;
    int nx, ny, nz;
    float time;
};

class Trail {
public:
    virtual ~Trail();
    bool Init(int pointCount, int unknownB, int unknownC, float width, float fadeDistance);
    void SetSegmentWidth(float width);
    void CreateMeshSceneNode();

private:
    int unknown4;
    int unknown8;
    int unknown12;
    int pointCount;   // +16
    int segmentCount; // +20
    int unknown24;
    int vertexCount;  // +28
    int indexCount;   // +32
    TrailPoint* points; // +36
    int unknown40[5];
    float fadeDistanceSq; // +60
    unsigned char color[4];
    bool active; // +68
    int unknown72[3];
    int unknown84;
};

bool Trail::Init(int pointCount, int unknownB, int unknownC, float width, float fadeDistance)
{
    unknown12 = unknownB;
    fadeDistanceSq = fadeDistance * fadeDistance;
    unknown4 = unknownC;
    SetSegmentWidth(width);
    vertexCount = pointCount * 2;
    segmentCount = pointCount - 1;
    unknown24 = (pointCount - 1) * 2;
    indexCount = segmentCount * 4 + unknown24;
    this->pointCount = pointCount;
    points = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Trail\\Trail.cpp", 58, 2)
        TrailPoint[pointCount];
    unknown84 = 0;
    active = false;
    CreateMeshSceneNode();
    return true;
}
