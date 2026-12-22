// Character::debug(IVideoDriver*), Miami reconstruction from retail assembly.
// Draws the path-finding destination and waypoint lines and the character's local axes.
// The axis drawing follows the same pattern as CustomBillboardSceneNodeDebug.cpp.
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
};
template<class T> class CMatrix4 {
public:
    T M[16];
};
class quaternion;
}
namespace video {
class IVideoDriver;
class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : b(blue), g(green), r(red), a(alpha) {}

    unsigned char b, g, r, a;
};
}
namespace scene {
class ISceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13();
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const; // slot 14 (+56)
};
}
}
typedef glitch::core::vector3d<float> CameraVector;
typedef glitch::core::vector3d<float> Vector3;

class GS3DStuff {
public:
    static void draw3DLineBuffered(const Vector3& origin, const Vector3& endpoint, glitch::video::SColor color);
};

extern bool gDebugPathFinding;
extern bool gDebugCharacter;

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
    virtual float slot37(); // slot 37 (+148)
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
    virtual void slot53();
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
    virtual void slot68();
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
    virtual void slot96();
    virtual void slot97();
    virtual void playAnimation(int animation, float speed, bool loop, int blend, int priority, bool queued); // slot 98 (+392)
};


class Character : public LevelObject {
public:
    void debug(glitch::video::IVideoDriver* driver);

    unsigned char pad_0004[0x10 - 4];
    glitch::scene::ISceneNode* sceneNode;     // 0x10
    unsigned char pad_0014[0x514 - 0x14];
    Vector3 destination;                       // 0x514
    Vector3 waypoint;                          // 0x520
};

void Character::debug(glitch::video::IVideoDriver*)
{
    using glitch::video::SColor;

    if (gDebugPathFinding) {
        {
            Vector3 position = GetPosition();
            position.Z += 100.0f;
            Vector3 target = destination;
            target.Z = slot37();
            GS3DStuff::draw3DLineBuffered(position, target, SColor(255, 255, 255, 255));
        }
        {
            Vector3 position = GetPosition();
            position.Z += 75.0f;
            Vector3 target = waypoint;
            target.Z = slot37();
            GS3DStuff::draw3DLineBuffered(position, target, SColor(255, 0, 0, 255));
        }
    }
    if (!gDebugCharacter)
        return;

    {
        const Vector3 right = GetRight();
        const Vector3 front = GetFront();
        const glitch::core::CMatrix4<float>& transform = sceneNode->getAbsoluteTransformation();
        const float upX = transform.M[8];
        const float upY = transform.M[9];
        const float upZ = transform.M[10];
        Vector3 origin = GetPosition();
        origin.Z += 100.0f;

        const float rightEndY = right.Y * 300.0f + origin.Y;
        const float rightEndX = right.X * 300.0f + origin.X;
        Vector3 endpoint(rightEndX, rightEndY, origin.Z);
        GS3DStuff::draw3DLineBuffered(origin, endpoint, SColor(255, 0, 0, 255));

        const float frontEndY = front.Y * 300.0f + origin.Y;
        const float frontEndX = front.X * 300.0f + origin.X;
        endpoint = Vector3(frontEndX, frontEndY, origin.Z);
        GS3DStuff::draw3DLineBuffered(origin, endpoint, SColor(255, 0, 255, 0));

        const float upEndY = upY * 300.0f + origin.Y;
        const float upEndZ = upZ * 300.0f + origin.Z;
        const float upEndX = upX * 300.0f + origin.X;
        endpoint = Vector3(upEndX, upEndY, upEndZ);
        GS3DStuff::draw3DLineBuffered(origin, endpoint, SColor(255, 255, 0, 0));
    }
}
