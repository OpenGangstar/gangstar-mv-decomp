// Reconstructed from Miami retail assembly.
// Partial Miami ABI views; EnvZone::slot0 is an undefined key function so
// the vtable stays external. The copy constructor default-constructs the
// LevelObject base and copies the zone bounds and colours.

class LevelObject {
public:
    LevelObject();
    virtual ~LevelObject();

private:
    char unknown4[40];
};

class EnvZone;

class EnvZoneMgr {
public:
    static EnvZoneMgr* Get();
    void Add(EnvZone* zone);
};

class EnvZone : public LevelObject {
public:
    EnvZone();
    EnvZone(const EnvZone& other);
    virtual void slot0();

private:
    float minX; // +44
    float minY;
    float minZ;
    float maxX; // +56
    float maxY;
    float maxZ;
    int unknown68;
    int unknown72;
    int unknown76;
    int unknown80; // +80
    int unknown84;
    int unknown88;
    int unknown92;
    void* sound; // +96
};

EnvZone::EnvZone()
    : minX(-1.0f), minY(-1.0f), minZ(-1.0f), maxX(1.0f), maxY(1.0f), maxZ(1.0f)
{
    EnvZoneMgr::Get()->Add(this);
    unknown80 = -1;
    unknown84 = -1;
    unknown88 = -1;
    unknown92 = -1;
    sound = 0;
}

EnvZone::EnvZone(const EnvZone& other)
    : LevelObject(), minX(other.minX), minY(other.minY), minZ(other.minZ), maxX(other.maxX),
      maxY(other.maxY), maxZ(other.maxZ), unknown68(other.unknown68),
      unknown72(other.unknown72), unknown76(other.unknown76)
{
}
