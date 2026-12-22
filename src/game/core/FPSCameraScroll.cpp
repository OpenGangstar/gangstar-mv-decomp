// Reconstructed from Miami retail assembly.
// FPSCamera::scroll turns a one-finger drag into camera motion:
// - the horizontal drag (scaled by the field of view over the render-target
//   width, then to radians) yaws the player through a Z-axis quaternion;
// - the vertical drag (field of view over the render-target height) tilts
//   the camera through incVerticalAngle.
// It then remembers the touch point for the next frame.
// glitch::core::quaternion::set is the Irrlicht 1.4 double-precision
// Euler form, inlined with X and Y zero. The list model is the STLport
// shape used in FPSCameraUpdateTouchInputs.cpp. The player's Character base
// (+4) is reached through an inline accessor, so the base adjustment has no
// null check, as in retail. Slot and field names are placeholders.

extern "C" double sin(double value);
extern "C" double cos(double value);

namespace glitch { namespace core {
class quaternion {
public:
    quaternion() {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion operator*(const quaternion& other) const;
    quaternion& normalize();
    quaternion& set(float x, float y, float z)
    {
        double angle;
        angle = x * 0.5;
        const double sr = sin(angle);
        const double cr = cos(angle);
        angle = y * 0.5;
        const double sp = sin(angle);
        const double cp = cos(angle);
        angle = z * 0.5;
        const double sy = sin(angle);
        const double cy = cos(angle);
        const double cpcy = cp * cy;
        const double spcy = sp * cy;
        const double cpsy = cp * sy;
        const double spsy = sp * sy;
        X = static_cast<float>(sr * cpcy - cr * spsy);
        Y = static_cast<float>(cr * spcy + sr * cpsy);
        Z = static_cast<float>(cr * cpsy - sr * spcy);
        W = static_cast<float>(cr * cpcy + sr * spsy);
        return normalize();
    }
    float X, Y, Z, W;
};
} }

namespace std {
struct ListNodeBase { ListNodeBase* next; ListNodeBase* previous; };
template <class T, class Allocator> class list {
    struct Node : ListNodeBase { T value; };
    ListNodeBase sentinel;
public:
    const T& front() const { return static_cast<Node*>(sentinel.next)->value; }
};
}

template <class T> class GameAllocator;
template <class T> class Point2D {
public:
    virtual ~Point2D();
    T x, y;
};
typedef std::list<Point2D<short>*, GameAllocator<Point2D<short>*> > FPSPointList;

class Character {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual const glitch::core::quaternion& getRotation();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void setRotation(const glitch::core::quaternion& rotation);
};

class PlayerBase {
public:
    virtual void slot0();
};

class Player : public PlayerBase, public Character {
public:
    static Player* s_player;
    Character* character() { return this; }
};

class CameraManager {
public:
    static CameraManager* getInstance();
    float getFOV() const;
};

struct RenderTarget {
    unsigned char unknown0[20];
    int left;     // +20
    int top;      // +24
    int right;    // +28
    int bottom;   // +32
};

struct VideoDriverView {
    unsigned char unknown0[204];
    RenderTarget** renderTargetsEnd;   // +204
};

struct DeviceView {
    unsigned char unknown0[16];
    VideoDriverView* driver;   // +16
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    DeviceView* device;   // +0x179bc
};

static inline RenderTarget* currentRenderTarget()
{
    return Application::GetInstance()->device->driver->renderTargetsEnd[-1];
}

static inline int renderTargetHeight()
{
    const RenderTarget* target = currentRenderTarget();
    return target->bottom - target->top;
}

static inline int renderTargetWidth()
{
    const RenderTarget* target = currentRenderTarget();
    return target->right - target->left;
}

class FPSCamera {
public:
    void scroll(const FPSPointList& points);
    void incVerticalAngle(float delta);

    unsigned char unknown0[56];
    int previousX;   // +56
    int previousY;   // +60
};

void FPSCamera::scroll(const FPSPointList& points)
{
    const Point2D<short>* point = points.front();
    int x = point->x;
    int y = point->y;
    int deltaX = previousX - x;
    int deltaY = previousY - y;
    int height = renderTargetHeight();
    int width = renderTargetWidth();
    float horizontalFov = CameraManager::getInstance()->getFOV();
    float verticalFov = CameraManager::getInstance()->getFOV();
    float vertical = verticalFov / height * deltaY;
    Character* character = Player::s_player->character();
    float yaw = horizontalFov / width * deltaX * -0.017453292f;
    character->setRotation(character->getRotation() * glitch::core::quaternion(0.0f, 0.0f, yaw));
    incVerticalAngle(-vertical);
    previousX = x;
    previousY = y;
}
