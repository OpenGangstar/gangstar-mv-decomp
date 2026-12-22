// HudScreen::processTouchRelease non-virtual thunk (+8). Source copied from
// the vehicles worker's verified unit hud-screen-touch-release with the
// interface bases added; only the thunk is credited to this unit.
// Reconstructed from Miami retail assembly.
// HudScreen::processTouchRelease ends a touch on the HUD screen. A long
// press or a drag of 10+ pixels hands the camera back; a quick second tap
// recentres the vehicle or on-foot camera; a single quick tap locks or
// releases the target under the finger.

extern "C" int abs(int value);

namespace glitch {
namespace core {
template <class T>
struct position2d {
    T X;
    T Y;
};
template <class T>
struct vector3d {
    T X;
    T Y;
    T Z;
};
}
}

class LevelObject;

class Timer {
public:
    virtual void unknownTimerSlot0();
    virtual void unknownTimerSlot1();
    virtual void unknownTimerSlot2();
    virtual unsigned int getTime();  // slot 3 (+12)
};

struct TimeSource {
    unsigned char unobserved0[32];
    Timer* timer;  // +32
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unobserved0[0x179bc];
    TimeSource* m_time;  // +0x179bc
};

class Camera {
public:
    const glitch::core::vector3d<float>& getPosition() const;
};

class CameraManager {
public:
    static CameraManager* getInstance();
    bool isActiveCamera(int camera) const;
    void enterMode(int mode, LevelObject* target, float duration, int flags);

    unsigned char unobserved0[4];
    int m_mode;               // +4
    Camera* m_camera;         // +8
    unsigned char unobserved12[24];
    bool m_releaseTouch;      // +36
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
    static bool isHelicopter(LevelObject* object);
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
};

class Player : public PlayerPrimary, public Character {
public:
    static Player* s_player;

    void lockTarget(LevelObject* target, bool lock);
    void delockTarget();
    LevelObject* _GetTarget();
    void _SetTarget(LevelObject* target, bool lock);

    unsigned char unobserved8[0x588 - 8];
    unsigned int stateFlags;  // +0x588
    unsigned char unobserved58c[0x67a - 0x58c];
    bool targetLocked;        // +0x67a
};

// Interface bases of the Miami HUD elements: primary at +0, drawable at +4,
// touchable at +8.
class HudThunkPrimary {
public:
    virtual ~HudThunkPrimary();
};

class HudThunkDrawable {
public:
    virtual ~HudThunkDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class HudThunkTouchable {
public:
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudScreen : public HudThunkPrimary, public HudThunkDrawable, public HudThunkTouchable {
public:
    virtual ~HudScreen();
    virtual void processTouchRelease();
    LevelObject* tappedTarget(const glitch::core::position2d<int>& point,
                              const glitch::core::vector3d<float>& origin) const;

    unsigned char unobserved0[77];
    bool m_touched;                                // +89
    bool m_dragging;                               // +90
    unsigned char unobserved91[1];
    unsigned int m_touchStart;                     // +92
    unsigned int m_lastTap;                        // +96
    glitch::core::position2d<int> m_touchPoint;    // +100
    int m_dragX;                                   // +108
    int m_dragY;                                   // +112
};

void HudScreen::processTouchRelease()
{
    if (m_touchStart) {
        unsigned int now = Application::GetInstance()->m_time->timer->getTime();
        if (now - m_touchStart > 499 || abs(m_dragX) > 9 || abs(m_dragY) > 9) {
            CameraManager::getInstance()->m_releaseTouch = true;
            m_dragging = false;
        } else {
            m_dragging = false;
            unsigned int tap = Application::GetInstance()->m_time->timer->getTime();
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
