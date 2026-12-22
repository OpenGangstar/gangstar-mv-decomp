// Reconstructed from Miami retail assembly.
// Partial Miami ABI views: four 88-byte trails follow the vptr.

class Trail {
public:
    Trail();
    virtual ~Trail();

private:
    char unknown4[84];
};

class TrailMgr {
public:
    TrailMgr();
    virtual void slot0();
    virtual ~TrailMgr();

private:
    Trail trails[4]; // +4
};

TrailMgr::TrailMgr()
{
}
