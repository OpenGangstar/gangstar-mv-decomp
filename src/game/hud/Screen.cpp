// Reconstructed from Miami retail assembly.
// Screen.cpp translation unit (retail file symbol index 3599): HudScreen, the
// full-screen touch element. It drives the look camera from touch drags and
// picks tapped targets.
// HudElement shape adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.h; tappedTarget adapted from
// src/game/core/CameraManager.cpp:384 and getClickedTarget from :490. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views: only consumed virtual slots and observed storage
// are declared; the glitch math types declare copy constructors, matching
// the by-reference argument passing seen in retail.

extern "C" int abs(int value);
extern "C" int sprintf(char* buffer, const char* format, ...);

namespace glitch {
namespace video {
class IVideoDriver;
}
namespace core {
template <class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d& other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d operator*(const T v) const { return vector3d(X * v, Y * v, Z * v); }
    vector3d operator/(const T v) const
    {
        T i = (T)1.0 / v;
        return vector3d(X * i, Y * i, Z * i);
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
    vector3d& normalize();

    T X;
    T Y;
    T Z;
};

template <class T>
class position2d {
public:
    position2d() {}
    position2d(const position2d& other) : X(other.X), Y(other.Y) {}

    T X;
    T Y;
};

template <class T>
class line3d {
public:
    line3d(const line3d& other) : start(other.start), end(other.end) {}

    vector3d<T> start;
    vector3d<T> end;
};

template <class T>
class aabbox3d {
public:
    aabbox3d() {}
    aabbox3d(const vector3d<T>& minimum, const vector3d<T>& maximum) : MinEdge(minimum), MaxEdge(maximum) {}
    vector3d<T> getCenter() const { return (MinEdge + MaxEdge) / 2; }
    bool intersectsWithSegment(const line3d<T>& segment, T& nearDistance, T& farDistance) const;

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

// The retail callers pass the rectangle through a caller-owned copy, the
// ABI used for classes with a user-provided copy constructor.
template <class T>
class rect {
public:
    rect() {}
    rect(T x1, T y1, T x2, T y2) : left(x1), top(y1), right(x2), bottom(y2) {}
    rect(const rect& other)
        : left(other.left), top(other.top), right(other.right), bottom(other.bottom)
    {
    }

    bool isRectCollided(const rect& other) const
    {
        return bottom > other.top && top < other.bottom && right > other.left && left < other.right;
    }

    T left;
    T top;
    T right;
    T bottom;
};
} // namespace core

namespace scene {
class ICameraSceneNode;

class ISceneCollisionManager {
public:
    virtual void unobservedSlot0();
    virtual void unobservedSlot4();
    virtual void unobservedSlot8();
    virtual void unobservedSlot12();
    virtual void unobservedSlot16();
    virtual core::line3d<float> getRayFromScreenCoordinates(core::position2d<int> position,
                                                            ICameraSceneNode* camera);
    virtual core::position2d<int> getScreenCoordinatesFrom3DPosition(core::vector3d<float> position,
                                                                     ICameraSceneNode* camera);
};

struct SceneManagerPrefix {
    unsigned char unobserved0[44];
    ISceneCollisionManager* collisionManager; // +44
};
} // namespace scene
} // namespace glitch

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

template <class T>
class Point2D {
public:
    virtual ~Point2D() {}

    T x;
    T y;
};

extern template class Point2D<short>;

class Timer {
public:
    virtual void unknownTimerSlot0();
    virtual void unknownTimerSlot1();
    virtual void unknownTimerSlot2();
    virtual unsigned int getTime();  // slot 3 (+12)
};

struct ApplicationDevice {
    unsigned char unobserved0[28];
    glitch::scene::SceneManagerPrefix* sceneManager; // +28
    Timer* timer;                                    // +32
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;

    unsigned char unobserved0[0x179bc];
    ApplicationDevice* device; // +0x179bc
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    virtual void unknownTouchScreenSlot0();
    virtual void unknownTouchScreenSlot1();
    virtual void unknownTouchScreenSlot2();
    virtual void unknownTouchScreenSlot3();
    virtual void unknownTouchScreenSlot4();
    virtual void unknownTouchScreenSlot5();
    virtual void unknownTouchScreenSlot6();
    virtual void unknownTouchScreenSlot7();
    virtual void unknownTouchScreenSlot8();
    virtual void unknownTouchScreenSlot9();
    virtual void unknownTouchScreenSlot10();
    virtual void unknownTouchScreenSlot11();
    virtual void unknownTouchScreenSlot12();
    virtual void unknownTouchScreenSlot13();
    virtual void unknownTouchScreenSlot14();
    virtual void unknownTouchScreenSlot15();
    virtual Point2D<short>* getTouchPoint(long id);  // slot 16 (+64)
    virtual void unknownTouchScreenSlot17();
    virtual void unknownTouchScreenSlot18();
    virtual Point2D<short> getTouchDelta(long id);  // slot 19 (+76)
};

class Camera {
public:
    virtual void unknownCameraSlot0();
    virtual void unknownCameraSlot1();
    virtual void unknownCameraSlot2();
    virtual void unknownCameraSlot3();
    virtual void unknownCameraSlot4();
    virtual void unknownCameraSlot5();
    virtual void updateAngles(int dx, int dy);  // slot 6 (+24)

    const glitch::core::vector3d<float>& getPosition() const;
};

class LevelObject;

class CameraManager {
public:
    static CameraManager* getInstance();
    bool isActiveCamera(int camera) const;
    void enterMode(int mode, LevelObject* target, float duration, int flags);

    glitch::scene::ICameraSceneNode* camera; // +0
    int m_mode;               // +4
    Camera* m_camera;         // +8
    unsigned char unobserved12[24];
    bool m_releaseTouch;      // +36
};

class MenuManager {
public:
    static MenuManager* getInstance();
    bool consumedCursors() const;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class Lock {
public:
    static Lock* getInstance();
    void setTarget(LevelObject* target);
};

class Vehicle {
public:
    int getVelDirec();
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    LevelObject* GetFirst(int list);
    static bool isHelicopter(LevelObject* object);
    static bool isVehicle(const LevelObject* object);
};

class MeshNode {
public:
    virtual void slot0();
    virtual void slot4();
    virtual void slot8();
    virtual void slot12();
    virtual void slot16();
    virtual void slot20();
    virtual void slot24();
    virtual void slot28();
    virtual void slot32();
    virtual void slot36();
    virtual void slot40();
    virtual void slot44();
    virtual const glitch::core::aabbox3d<float>& getBoundingBox();             // +48
    virtual const glitch::core::aabbox3d<float>& getTransformedBoundingBox();  // +52
};

struct SceneNode {
    unsigned char unobserved0[284];
    unsigned int flags;  // +284; bit 0 = visible
    bool isVisible() const { return flags & 1; }
};

// LevelObject virtual slots: +92 position, +136 isDead, +152 getSkinMesh.
class LevelObject {
public:
    virtual void slot0();
    virtual void slot4();
    virtual void slot8();
    virtual void slot12();
    virtual void slot16();
    virtual void slot20();
    virtual void slot24();
    virtual void slot28();
    virtual void slot32();
    virtual void slot36();
    virtual void slot40();
    virtual void slot44();
    virtual void slot48();
    virtual void slot52();
    virtual void slot56();
    virtual void slot60();
    virtual void slot64();
    virtual void slot68();
    virtual void slot72();
    virtual void slot76();
    virtual void slot80();
    virtual void slot84();
    virtual void slot88();
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void slot96();
    virtual void slot100();
    virtual void slot104();
    virtual void slot108();
    virtual void slot112();
    virtual void slot116();
    virtual void slot120();
    virtual void slot124();
    virtual void slot128();
    virtual void slot132();
    virtual bool isDead() const;
    virtual void slot140();
    virtual void slot144();
    virtual void slot148();
    virtual MeshNode* getSkinMesh();

    bool isEnabled() const;
    bool isVisibleOnScreen();
    int getObjectType() const { return type; }

    static signed char s_type[];

    unsigned short flags;      // +4
    unsigned char unobserved6[6];
    LevelObject* next;         // +12
    SceneNode* sceneNode;      // +16
    unsigned char unobserved20[16];
    unsigned char type;        // +36
};


class PlayerPrimary {
public:
    virtual void unknownPlayerSlot0();
    virtual void unknownPlayerSlot1();
    virtual void unknownPlayerSlot2();
    virtual void unknownPlayerSlot3();
    virtual void unknownPlayerSlot4();
    virtual bool isDead();                // slot 5 (+20)
    virtual void unknownPlayerSlot6();
    virtual void unknownPlayerSlot7();
    virtual void unknownPlayerSlot8();
    virtual void unknownPlayerSlot9();
    virtual void unknownPlayerSlot10();
    virtual void unknownPlayerSlot11();
    virtual void unknownPlayerSlot12();
    virtual void unknownPlayerSlot13();
    virtual void unknownPlayerSlot14();
    virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16();
    virtual Vehicle* getVehicle();        // slot 17 (+68)
    virtual void unknownPlayerSlot18();
    virtual void unknownPlayerSlot19();
    virtual void unknownPlayerSlot20();
    virtual void unknownPlayerSlot21();
    virtual void unknownPlayerSlot22();
    virtual void unknownPlayerSlot23();
    virtual void unknownPlayerSlot24();
    virtual void unknownPlayerSlot25();
    virtual void unknownPlayerSlot26();
    virtual void unknownPlayerSlot27();
    virtual void unknownPlayerSlot28();
    virtual void unknownPlayerSlot29();
    virtual void unknownPlayerSlot30();
    virtual void unknownPlayerSlot31();
    virtual void unknownPlayerSlot32();
    virtual void unknownPlayerSlot33();
    virtual bool isInCover();             // slot 34 (+136)
};

class Character {
public:
    virtual void unknownCharacterSlot0();
    bool isInAVehicle() const;
};

class Player : public PlayerPrimary, public Character {
public:
    static Player* s_player;
    // The picker reads the bit through an accessor, processTouchRelease directly.
    bool hasStateFlag0() const { return stateFlags & 1; }

    void lockTarget(LevelObject* target, bool lock);
    void delockTarget();
    LevelObject* _GetTarget();
    void _SetTarget(LevelObject* target, bool lock);

    unsigned char unobserved8[0x588 - 8];
    unsigned int stateFlags;  // +0x588
    unsigned char unobserved58c[0x67a - 0x58c];
    bool targetLocked;        // +0x67a
};

class ASprite;

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable() {}
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class ITouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

struct HudTouchRegion {
    float coordinates[4];
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite* sprite, int frame, bool hand);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    unsigned int flags;          // +12
    HudTouchRegion touchRegion;  // +16
    float unknown32;
    float unknown36;
    bool wasInRegionLastFrame;   // +40
    ASprite* sprite;             // +44
    int frame;                   // +48
    int unknown52;
    int unknown56;
    int unknown60;
    int unknown64;
    unsigned char unobserved68[20];
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    unsigned char unknown0[224];
    ITouchable* screenTouchable;  // +224
};

class HudScreen : public HudElement {
public:
    HudScreen();
    virtual ~HudScreen();
    virtual void processTouch(long id);
    virtual void processTouchRelease();
    virtual bool isUsed() const;

    void resetTouch();
    void debug(glitch::video::IVideoDriver* driver);
    bool isInsideScreenZone(LevelObject* object, glitch::core::rect<int> zone) const;
    bool isInsideScreenOuterZone(LevelObject* object) const;
    bool isInsideScreenInnerZone(LevelObject* object) const;
    LevelObject* getClickedTarget(glitch::core::line3d<float> ray, bool primary) const;
    LevelObject* tappedTarget(const glitch::core::position2d<int>& point,
                              const glitch::core::vector3d<float>& origin) const;

private:
    void setupScreenZones();

    bool m_enabled;                                // +88
    bool m_touched;                                // +89
    bool m_dragging;                               // +90
    unsigned int m_touchStart;                     // +92
    unsigned int m_lastTap;                        // +96
    glitch::core::position2d<int> m_touchPoint;    // +100
    int m_dragX;                                   // +108
    int m_dragY;                                   // +112
    glitch::core::rect<int> m_innerZone;           // +116
    glitch::core::rect<int> m_outerZone;           // +132
};

// setupScreenZones formats two debug strings whose output is discarded in
// the retail build.
#define HUD_DEBUG_PRINTF(...)                 \
    do {                                      \
        char* text = new char[100];           \
        sprintf(text, __VA_ARGS__);           \
        delete text;                          \
    } while (0)

bool HudScreen::isUsed() const
{
    return m_touched;
}

void HudScreen::resetTouch()
{
    m_touchStart = 0;
    m_dragging = false;
}

void HudScreen::debug(glitch::video::IVideoDriver*)
{
}

// setupScreenZones centres an inner and an outer touch zone on the screen
// (25%/50% and 50%/75% of the half extents).
void HudScreen::setupScreenZones()
{
    int width;
    int height;
    Application::GetInstance()->GetScreenDimensions(width, height);
    int centerX = width >> 1;
    int centerY = height >> 1;

    m_innerZone.left = (int)((float)centerX - (float)(centerX * 25) * 0.01f);
    m_innerZone.top = (int)((float)centerY - (float)(centerY * 50) * 0.01f);
    m_innerZone.right = (int)((float)centerX + (float)(centerX * 25) * 0.01f);
    m_innerZone.bottom = (int)((float)centerY + (float)(centerY * 50) * 0.01f);

    m_outerZone.left = (int)((float)centerX - (float)(centerX * 50) * 0.01f);
    m_outerZone.top = (int)((float)centerY - (float)(centerY * 75) * 0.01f);
    m_outerZone.right = (int)((float)centerX + (float)(centerX * 50) * 0.01f);
    m_outerZone.bottom = (int)((float)centerY + (float)(centerY * 75) * 0.01f);

    HUD_DEBUG_PRINTF("--SW--%d----SH--%d--", centerX, centerY);
    HUD_DEBUG_PRINTF("--m_innerZone.UpperLeftCorner.X--%d----m_innerZone.UpperLeftCorner.Y--%d--",
                     m_innerZone.left, m_innerZone.top);
}

static inline glitch::scene::ISceneCollisionManager* collisionManager()
{
    return Application::GetInstance()->device->sceneManager->collisionManager;
}

bool HudScreen::isInsideScreenZone(LevelObject* object, glitch::core::rect<int> zone) const
{
    glitch::scene::ISceneCollisionManager* collision = collisionManager();
    const glitch::core::position2d<int> screen = collision->getScreenCoordinatesFrom3DPosition(
        object->GetPosition(), CameraManager::getInstance()->camera);
    const glitch::core::rect<int> box(screen.X - 10, screen.Y - 10, screen.X + 10, screen.Y + 10);
    return zone.isRectCollided(box);
}

bool HudScreen::isInsideScreenOuterZone(LevelObject* object) const
{
    return isInsideScreenZone(object, m_outerZone);
}

bool HudScreen::isInsideScreenInnerZone(LevelObject* object) const
{
    return isInsideScreenZone(object, m_innerZone);
}

void HudScreen::processTouch(long id)
{
    if (m_enabled && CameraManager::getInstance()->m_mode != 4
        && !MenuManager::getInstance()->consumedCursors()
        && !ScriptManager::getInstance()->isInCinematic()) {
        TouchScreenBase* touchScreen = TouchScreenBase::s_touchScreenBase;
        unsigned int now = Application::GetInstance()->device->timer->getTime();
        if (!m_touchStart)
            m_touchStart = now;
        if (id != -1) {
            short dx;
            short dy;
            {
                Point2D<short> delta = touchScreen->getTouchDelta(id);
                dx = delta.x;
                dy = delta.y;
            }
            if (!m_dragging) {
                m_dragging = true;
                m_dragX = 0;
                m_dragY = 0;
            }
            m_dragX += dx;
            m_dragY += dy;
            if (CameraManager::getInstance()->isActiveCamera(0))
                CameraManager::getInstance()->m_camera->updateAngles(dx, dy);
            if (CameraManager::getInstance()->isActiveCamera(1))
                CameraManager::getInstance()->m_camera->updateAngles(dx, dy);
        }
        Point2D<short>* point = touchScreen->getTouchPoint(id);
        if (point) {
            m_touchPoint.X = point->x;
            m_touchPoint.Y = point->y;
        }
        m_touched = true;
        return;
    }
    m_touched = ScriptManager::getInstance()->isInCinematic();
}

// Returns the first object whose padded bounding box the ray hits. With `primary` only characters
// (type 8) are considered. The padding grows with the distance and doubles for characters while
// the player's state flag 0 is set.
LevelObject* HudScreen::getClickedTarget(glitch::core::line3d<float> ray, bool primary) const
{
    using glitch::core::aabbox3d;
    using glitch::core::vector3d;
    LevelObject* object = GameObjectManager::s_gom->GetFirst(0);
    while (object) {
        if (primary && LevelObject::s_type[object->getObjectType()] != 8) {
            object = object->next;
            continue;
        }
        if (!object->isEnabled() || !object->sceneNode || !object->sceneNode->isVisible() ||
            !object->isVisibleOnScreen() || !(object->flags & 4) || object->isDead()) {
            object = object->next;
            continue;
        }
        if (LevelObject::s_type[object->getObjectType()] == 8 &&
            reinterpret_cast<Character*>(object)->isInAVehicle()) {
            object = object->next;
            continue;
        }
        MeshNode* mesh = object->getSkinMesh();
        if (!mesh) {
            object = object->next;
            continue;
        }
        float padding = object->GetPosition().getDistanceFromSQ(ray.start) / 40000.0f;
        if (LevelObject::s_type[object->getObjectType()] == 8 && Player::s_player->hasStateFlag0())
            padding += padding;
        aabbox3d<float> box;
        if (GameObjectManager::isVehicle(object))
            box = mesh->getTransformedBoundingBox();
        else
            box = mesh->getBoundingBox();
        const vector3d<float> center = box.getCenter();
        vector3d<float> lower = box.MinEdge - center;
        const vector3d<float> minimum = box.MinEdge + lower.normalize() * padding;
        vector3d<float> upper = box.MaxEdge - center;
        const vector3d<float> maximum = upper.normalize() * padding + box.MaxEdge;
        float nearDistance;
        float farDistance;
        const aabbox3d<float> padded(minimum, maximum);
        if (padded.intersectsWithSegment(ray, nearDistance, farDistance))
            return object;
        object = object->next;
    }
    return 0;
}

LevelObject* HudScreen::tappedTarget(const glitch::core::position2d<int>& point,
                                     const glitch::core::vector3d<float>&) const
{
    const glitch::core::position2d<int> cursor(point);
    glitch::scene::ISceneCollisionManager* collision = collisionManager();
    const glitch::core::line3d<float> ray =
        collision->getRayFromScreenCoordinates(cursor, CameraManager::getInstance()->camera);
    glitch::core::vector3d<float> direction = ray.end - ray.start;
    direction.normalize();

    LevelObject* result = getClickedTarget(ray, true);
    if (!result)
        result = getClickedTarget(ray, false);
    if (result && result->isDead())
        result = 0;
    return result;
}

void HudScreen::processTouchRelease()
{
    if (m_touchStart) {
        unsigned int now = Application::GetInstance()->device->timer->getTime();
        if (now - m_touchStart > 499 || abs(m_dragX) > 9 || abs(m_dragY) > 9) {
            CameraManager::getInstance()->m_releaseTouch = true;
            m_dragging = false;
        } else {
            m_dragging = false;
            unsigned int tap = Application::GetInstance()->device->timer->getTime();
            if (tap - m_lastTap <= 499) {
                if (CameraManager::getInstance()->m_mode != 1 && CameraManager::getInstance()->m_mode != 2) {
                    if (CameraManager::getInstance()->isActiveCamera(0) && !(Player::s_player->stateFlags & 1))
                        CameraManager::getInstance()->enterMode(0, reinterpret_cast<LevelObject*>(static_cast<Character*>(Player::s_player)),
                                                                0.3f, Player::s_player->isInCover() ? 4 : 0);
                } else {
                    Lock::getInstance()->setTarget(0);
                    if (Player::s_player->getVehicle() && !Player::s_player->getVehicle()->getVelDirec()) {
                        if (GameObjectManager::isHelicopter(reinterpret_cast<LevelObject*>(Player::s_player->getVehicle())))
                            CameraManager::getInstance()->enterMode(2, reinterpret_cast<LevelObject*>(Player::s_player->getVehicle()), 0.3f, 0);
                        else
                            CameraManager::getInstance()->enterMode(1, reinterpret_cast<LevelObject*>(Player::s_player->getVehicle()), 0.3f, 0);
                    }
                }
            } else {
                if (!Player::s_player->isDead()) {
                    LevelObject* target = tappedTarget(m_touchPoint, CameraManager::getInstance()->m_camera->getPosition());
                    if (target) {
                        if (!Player::s_player->targetLocked)
                            Player::s_player->lockTarget(target, true);
                        else
                            Player::s_player->delockTarget();
                    } else if (Player::s_player->_GetTarget()) {
                        Player::s_player->_SetTarget(0, true);
                    }
                }
            }
            m_lastTap = tap;
        }
        m_touchStart = 0;
    }
    m_touched = false;
}

HudScreen::~HudScreen() {}

// The constructor registers the screen as the HUD manager's screen
// touchable and then lays out its touch zones.
HudScreen::HudScreen() : HudElement(0, 0, true)
{
    m_enabled = false;
    m_touched = false;
    m_dragging = false;
    m_innerZone.bottom = 0;
    m_outerZone.left = 0;
    m_outerZone.top = 0;
    m_outerZone.right = 0;
    m_outerZone.bottom = 0;
    m_touchStart = 0;
    m_lastTap = 0;
    m_touchPoint.X = 0;
    m_touchPoint.Y = 0;
    m_dragX = 0;
    m_dragY = 0;
    m_innerZone.left = 0;
    m_innerZone.top = 0;
    m_innerZone.right = 0;
    CHudManager::s_hudManager->screenTouchable = this;
    setupScreenZones();
}
