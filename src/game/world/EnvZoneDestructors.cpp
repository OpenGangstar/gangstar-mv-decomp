// Reconstructed from Miami retail assembly.
// Partial Miami ABI views; EnvZone::slot0 is an undefined key function so
// the vtable stays external.

struct EnvZoneSound {
    int unknown0;
};

class LevelObject {
public:
    virtual ~LevelObject();

private:
    char unknown4[40];
};

class EnvZone;

class EnvZoneMgr {
public:
    static EnvZoneMgr* Get();
    void Remove(EnvZone* zone);
};

class EnvZone : public LevelObject {
public:
    virtual void slot0();
    virtual ~EnvZone();

private:
    char unknown44[52];
    EnvZoneSound* sound; // +96
};

EnvZone::~EnvZone()
{
    if (sound)
        delete sound;
    sound = 0;
    EnvZoneMgr::Get()->Remove(this);
}
