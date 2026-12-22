// Character::updateCameraOffset(float), Miami reconstruction from retail assembly.
// Steers the normalised camera offset towards the character's back (or front), or points it away
// from the current target when one is tracked.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator*(T v) const { return vector3d(X * v, Y * v, Z * v); }
    vector3d& normalize();
};
class quaternion;
} namespace scene { class ISceneNode; } }
typedef glitch::core::vector3d<float> CameraVector;
typedef glitch::core::vector3d<float> Vector3;

namespace Data { class AnimationSet; }

class GS3DStuff {
public:
    static unsigned int s_dt;
};

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int,void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int,glitch::scene::ISceneNode*,int,void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int,int);
    virtual int getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual CameraVector GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual CameraVector GetRight() const;
    virtual CameraVector GetFront() const;
    virtual void SetPosition(const CameraVector& position); // slot 27 (+108)
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void playSound(int sound); // slot 51 (+204)
    virtual void slot52();
    virtual void slot53(int); // slot 53 (+212)
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void onDriverLeft(); // slot 61 (+244)
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual bool slot68(); // slot 68 (+272)
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual void slot77();
    virtual void slot78();
    virtual void slot79();
    virtual void slot80();
    virtual void slot81();
    virtual void slot82();
    virtual void slot83();
    virtual void slot84();
    virtual void slot85();
    virtual void slot86();
    virtual void slot87();
    virtual void slot88();
    virtual void slot89();
    virtual void slot90();
    virtual void slot91();
    virtual void slot92();
    virtual void slot93();
    virtual void slot94();
    virtual void slot95();
    virtual void slot96(int, bool, bool, int); // slot 96 (+384)
    virtual void slot97();
    virtual void playAnimation(int animation, float speed, bool loop, int blend, int priority, bool queued); // slot 98 (+392)
};

class Character : public LevelObject {
public:
    void updateCameraOffset(float amount);

    unsigned char pad_0004[0x508 - 4];
    Vector3 cameraOffset;                      // 0x508
    unsigned char pad_0514[0x64c - 0x514];
    LevelObject* cameraTarget;                 // 0x64c
    unsigned char pad_0650[0x674 - 0x650];
    bool cameraFacesFront;                     // 0x674
    unsigned char pad_0675[1];
    bool cameraTracksTarget;                   // 0x676
};

void Character::updateCameraOffset(float amount)
{
    if (cameraTracksTarget && !slot68() && cameraTarget) {
        Vector3 position = GetPosition();
        Vector3 targetPosition = cameraTarget->GetPosition();
        const float y = position.Y - targetPosition.Y;
        const float z = position.Z - targetPosition.Z;
        const float x = position.X - targetPosition.X;
        Vector3 away(x, y, z);
        cameraOffset = away.normalize();
        return;
    }
    Vector3 front = GetFront();
    if (!cameraFacesFront) {
        front = -front;
    }
    const float frontX = front.X;
    const float frontY = front.Y;
    const float frontZ = front.Z;
    const float step = GS3DStuff::s_dt * 0.001f;
    const float backX = -frontX;
    const float deltaX = amount * backX;
    cameraOffset.X = step * deltaX + cameraOffset.X;
    const float backY = -frontY;
    const float deltaY = amount * backY;
    cameraOffset.Y = step * deltaY + cameraOffset.Y;
    const float backZ = -frontZ;
    const float deltaZ = amount * backZ;
    cameraOffset.Z = step * deltaZ + cameraOffset.Z;
    cameraOffset.normalize();
}
