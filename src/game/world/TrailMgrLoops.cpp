// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/TrailMgr.cpp:110. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view: Miami embeds four 88-byte trails at +4, the
// allocation flags at +356 and the trail count at +360.

struct TrailPoint {
    unsigned char unknown0[24];
    int remainingLife; // +24
};

class Trail {
public:
    void SetSegmentWidth(float width);
    void Update();
    void Render();

    unsigned char unknown0[36];
    TrailPoint* points; // +36
    unsigned char unknown40[48];
};

class TrailMgr {
public:
    void FreeTrail(Trail* trail);
    void Render();
    void Update();
    void SetSegmentWidth(float width);

private:
    int unknown0;
    Trail trails[4];     // +4
    bool allocated[4];   // +356
    int trailCount;      // +360
};

void TrailMgr::FreeTrail(Trail* trail)
{
    for (int i = 0; i < trailCount; ++i) {
        if (trail == &trails[i]) {
            allocated[i] = false;
            return;
        }
    }
}

void TrailMgr::Render()
{
    for (int i = 0; i < trailCount; ++i) {
        if (trails[i].points->remainingLife > 0)
            trails[i].Render();
    }
}

void TrailMgr::Update()
{
    for (int i = 0; i < trailCount; ++i)
        trails[i].Update();
}

void TrailMgr::SetSegmentWidth(float width)
{
    for (int i = 0; i < trailCount; ++i)
        trails[i].SetSegmentWidth(width);
}
