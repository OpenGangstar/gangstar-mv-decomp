// Reconstructed from Miami retail assembly.
// Partial Miami ABI views; LevelObject is a 44-byte prefix here.

class LevelObject {
public:
    LevelObject();
    virtual void slot0();

private:
    char unknown4[40];
};

class CoverObject : public LevelObject {
public:
    CoverObject();
    virtual void slot1();

private:
    int unknown44; // +44
};

CoverObject::CoverObject()
{
    unknown44 = 0;
}
