// Trail.cpp: Miami translation unit (retail file symbol index 5918).
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/Trail.cpp and TrailMgr.cpp. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view: only the fields that the matched functions use.
// ~Trail is the key function, so the two-slot vtable is emitted here.
// Not matched yet: BuildPoint, AddPoint, both Update overloads,
// CreateMeshSceneNode and the static initializer.

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new[](unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;

private:
    void* vtable;
    int ReferenceCounter;
};

namespace core {
// The user copy constructor makes by-value vectors travel by reference.
template <class T> struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    T X, Y, Z;
};
} // namespace core

namespace video {
class CMaterial;
class ITexture : public IReferenceCounted {};
} // namespace video

namespace scene {
class IMeshBuffer : public IReferenceCounted {};

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25();
    virtual void remove(); // +104
};
} // namespace scene
} // namespace glitch

inline void intrusive_ptr_release(const glitch::IReferenceCounted* p)
{
    p->drop();
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    void reset()
    {
        if (px) {
            T* old = px;
            px = 0;
            intrusive_ptr_release(old);
        }
    }

private:
    T* px;
};

// Retail calls the out-of-line copy kept by another translation unit.
template <> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
} // namespace boost

template <class T> inline void DropZ(T*& node)
{
    if (node) {
        node->remove();
        node->drop();
        node = 0;
    }
}

class Application {
public:
    static Application* GetInstance();
};

struct TrailPoint {
    TrailPoint() : x(0), y(0), z(0), nx(0), ny(0), nz(0), time(0.0f) {}
    int x, y, z;
    int nx, ny, nz;
    // Init clears the word as a float; ModifyLife scales it as an int.
    union {
        float time;
        int remainingLife; // +24
    };
};

class Trail {
public:
    Trail();
    virtual ~Trail();
    void SetSegmentWidth(float width);
    void SetLastAddedPoint(glitch::core::vector3d<float> point);
    void Render();
    void ModifyLife(float scale);
    void CleanUp();
    bool Init(int pointCount, int unknownB, int unknownC, float width, float fadeDistance);
    void CreateMeshSceneNode();

private:
    int trailLifetime;     // +4
    float segmentWidth;    // +8
    int trailMode;         // +12
    int trailPointCount;   // +16
    int segmentCount;      // +20
    int triangleCount;     // +24
    int vertexCount;       // +28
    int indexCount;        // +32
    TrailPoint* points;    // +36
    int unknown40;         // +40
    int activePointCount;  // +44
    glitch::core::vector3d<float> lastAdded; // +48
    float fadeDistanceSq;  // +60
    unsigned char colorB;  // +64
    unsigned char colorG;
    unsigned char colorR;
    unsigned char colorA;  // +67
    bool active;           // +68
    boost::intrusive_ptr<glitch::video::CMaterial> material;   // +72
    boost::intrusive_ptr<glitch::video::ITexture> texture;     // +76
    boost::intrusive_ptr<glitch::scene::IMeshBuffer> mesh;     // +80
    glitch::scene::ISceneNode* meshSceneNode;                  // +84
};

void Trail::SetSegmentWidth(float width)
{
    segmentWidth = width;
}

Trail::Trail()
{
    trailLifetime = 600;
    SetSegmentWidth(25.0f);
    colorA = 0xff;
    colorR = 0xff;
    colorG = 0xff;
    colorB = 0xff;
    trailPointCount = 0;
    segmentCount = 0;
    triangleCount = 0;
    vertexCount = 0;
    indexCount = 0;
    points = 0;
    unknown40 = 0;
    activePointCount = 0;
    active = false;
}

void Trail::SetLastAddedPoint(glitch::core::vector3d<float> point)
{
    lastAdded = point;
}

void Trail::Render() {}

void Trail::ModifyLife(float scale)
{
    activePointCount = 0;
    for (int i = 0; i < trailPointCount; ++i) {
        if (points[i].remainingLife <= 0) break;
        points[i].remainingLife = static_cast<int>(points[i].remainingLife * scale);
        ++activePointCount;
    }
}

// Miami drops the mesh scene node and mesh directly instead of queueing the
// node for deletion.
void Trail::CleanUp()
{
    Application::GetInstance();
    DropZ(meshSceneNode);
    mesh.reset();
    trailLifetime = 600;
    SetSegmentWidth(25.0f);
    trailPointCount = 0;
    segmentCount = 0;
    triangleCount = 0;
    vertexCount = 0;
    indexCount = 0;
    unknown40 = 0;
    activePointCount = 0;
    delete[] reinterpret_cast<char*>(points);
    points = 0;
    active = false;
}

Trail::~Trail()
{
    CleanUp();
}

// Sizes the point ring and its index counts, allocates the zeroed point
// records and builds the mesh scene node.
bool Trail::Init(int pointCount, int unknownB, int unknownC, float width, float fadeDistance)
{
    trailMode = unknownB;
    fadeDistanceSq = fadeDistance * fadeDistance;
    trailLifetime = unknownC;
    SetSegmentWidth(width);
    vertexCount = pointCount * 2;
    segmentCount = pointCount - 1;
    triangleCount = (pointCount - 1) * 2;
    indexCount = segmentCount * 4 + triangleCount;
    trailPointCount = pointCount;
    points = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Trail\\Trail.cpp", 58, 2)
        TrailPoint[pointCount];
    meshSceneNode = 0;
    active = false;
    CreateMeshSceneNode();
    return true;
}
