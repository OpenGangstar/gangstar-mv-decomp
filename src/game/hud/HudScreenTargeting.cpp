// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/core/CameraManager.cpp:384 (tappedTarget). See src/game/world/WCH-LICENSE.txt.
// Miami moved the tap picking into HudScreen and adds isInsideScreenZone,
// reconstructed from Miami retail assembly. Only consumed virtual slots are
// declared; the glitch math types declare copy constructors, matching the
// by-reference argument passing seen in retail.

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d& normalize();

    T X;
    T Y;
    T Z;
};

template <class T>
class position2d {
public:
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
class rect {
public:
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

struct ApplicationDevice {
    unsigned char unobserved0[28];
    glitch::scene::SceneManagerPrefix* sceneManager; // +28
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179bc];
    ApplicationDevice* device; // +0x179bc
};

class CameraManager {
public:
    static CameraManager* getInstance();

    glitch::scene::ICameraSceneNode* camera; // +0
};

// LevelObject virtual slots: +92 position, +136 isDead.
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
};

class HudScreen {
public:
    bool isInsideScreenZone(LevelObject* object, glitch::core::rect<int> zone) const;
    LevelObject* getClickedTarget(glitch::core::line3d<float> ray, bool primary) const;
    LevelObject* tappedTarget(const glitch::core::position2d<int>& point,
                              const glitch::core::vector3d<float>& origin) const;
};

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
