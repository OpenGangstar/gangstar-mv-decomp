// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/Trail.cpp:36. See src/game/world/WCH-LICENSE.txt.
// Miami drops the mesh scene node (+84) and mesh (+80) directly instead of
// queueing the node for deletion.

namespace glitch {
class IReferenceCounted {
public:
    void drop() const;

private:
    int referenceCount;
};

namespace scene {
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

template<class T> inline void DropZ(T*& node)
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

struct TrailPoint;

class Trail {
public:
    void CleanUp();
    void SetSegmentWidth(float width);

private:
    int unknown0;
    int trailLifetime;     // +4
    float segmentWidth;    // +8
    int unknown12;
    int trailPointCount;   // +16
    int segmentCount;      // +20
    int triangleCount;     // +24
    int vertexCount;       // +28
    int indexCount;        // +32
    TrailPoint* points;    // +36
    int unknown40;         // +40
    int activePointCount;  // +44
    unsigned char unknown48[20];
    bool unknown68;        // +68
    unsigned char unknown69[11];
    glitch::IReferenceCounted* mesh;        // +80
    glitch::scene::ISceneNode* meshSceneNode; // +84
};

void Trail::CleanUp()
{
    Application::GetInstance();
    DropZ(meshSceneNode);
    if (mesh) {
        glitch::IReferenceCounted* oldMesh = mesh;
        mesh = 0;
        oldMesh->drop();
    }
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
    unknown68 = false;
}
