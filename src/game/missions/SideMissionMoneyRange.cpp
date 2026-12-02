// Algorithm leads: pinned WCH SideMission.cpp at
// 69988911f45f44aa0abe5305ed57be7161e1d984; MIT notice in ../rendering/WCH-LICENSE.txt.
// Isolated ABI views only: unused virtual signatures and complete class layout remain provisional.
extern "C" double sqrt(double);
namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(const vector3d&);
};
} namespace scene { class ISceneNode; } }

class LevelObject;
class Checkpoint {
public:
    // Actual named primary prefix through GetPosition at byte92. No metadata is defined.
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~Checkpoint();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual float getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    int getRadius() const { return radius; }
private:
    unsigned char unobserved4[72];
    int radius;
};

class SideMission {
public:
    static float calculateMoney(glitch::core::vector3d<float> from,
        glitch::core::vector3d<float> to, int baseRate, int multiplier);
    static bool isInCheckpointRange(glitch::core::vector3d<float> position, Checkpoint* checkpoint);
};

typedef char MissionMoneyVectorExtent[sizeof(glitch::core::vector3d<float>) == 12 ? 1 : -1];

float SideMission::calculateMoney(glitch::core::vector3d<float> from,
    glitch::core::vector3d<float> to, int baseRate, int multiplier)
{
    const float dx = from.X - to.X;
    const float dy = from.Y - to.Y;
    const float dz = from.Z - to.Z;
    const float distance = static_cast<float>(sqrt(static_cast<double>(dx * dx + dy * dy + dz * dz)));
    return baseRate * (distance / 100000.0f) * multiplier;
}

bool SideMission::isInCheckpointRange(glitch::core::vector3d<float> position, Checkpoint* checkpoint)
{
    const glitch::core::vector3d<float> center = checkpoint->GetPosition();
    const float dx = position.X - center.X;
    const float dy = position.Y - center.Y;
    const float dz = position.Z - center.Z;
    const float distance = static_cast<float>(sqrt(static_cast<double>(dx * dx + dy * dy + dz * dz)));
    return static_cast<float>(checkpoint->getRadius()) >= distance;
}
