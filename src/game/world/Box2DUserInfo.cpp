// Reconstructed from Miami retail assembly.
// Box2D user-data record attached to bodies. Field meanings are provisional.

class LevelObject;

class Box2DUserInfo {
public:
    Box2DUserInfo(LevelObject* owner, float a, float b, float c, float d, bool flag, void* data,
                  float e, float f);
    ~Box2DUserInfo();

private:
    LevelObject* owner; // +0
    float value4;       // +4
    float value8;       // +8
    float value12;      // +12
    float value16;      // +16
    bool flag;          // +20
    void* data;         // +24
    float value28;      // +28
    float value32;      // +32
};

Box2DUserInfo::Box2DUserInfo(LevelObject* owner, float a, float b, float c, float d, bool flag,
                             void* data, float e, float f)
    : owner(owner), value4(a), value8(b), value12(c), value16(d), flag(flag), data(data),
      value28(e), value32(f)
{
}

Box2DUserInfo::~Box2DUserInfo() {}
