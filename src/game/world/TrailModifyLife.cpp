// Adapted from MIT-licensed WCH Trail.cpp:83-90 at
// 69988911f45f44aa0abe5305ed57be7161e1d984. See WCH-LICENSE.txt.
// Constructor/Init/AddPoint independently establish the accessed Miami prefix.
struct TrailPoint {
    float left[3];
    float right[3];
    int remainingLife;
};
class Trail {
public:
    virtual ~Trail();
    void ModifyLife(float scale);
private:
    int trailLifetime;
    float segmentWidth;
    int trailMode;
    int trailPointCount;
    int segmentCount;
    int triangleCount;
    int vertexCount;
    int indexCount;
    TrailPoint* points;
    int unknown40;
    int activePointCount;
};

void Trail::ModifyLife(float scale)
{
    activePointCount = 0;
    for (int i = 0; i < trailPointCount; ++i) {
        if (points[i].remainingLife <= 0) break;
        points[i].remainingLife = static_cast<int>(points[i].remainingLife * scale);
        ++activePointCount;
    }
}
