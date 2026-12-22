// Reconstructed from Miami retail assembly.
// Partial Miami ABI views: four 88-byte trails follow the vptr.

class Trail {
public:
    virtual ~Trail();

private:
    char unknown4[84];
};

class TrailMgr {
public:
    virtual ~TrailMgr();
    void CleanUp();

private:
    Trail trails[4]; // +4
};

TrailMgr::~TrailMgr()
{
    CleanUp();
}
