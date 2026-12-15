// Reconstructed from Miami retail assembly.
// HudScreen touch state and screen-zone helpers. Only observed storage is
// declared.

class LevelObject;

namespace glitch {
namespace video {
class IVideoDriver;
}
namespace core {
// The retail callers pass the rectangle through a caller-owned copy, the
// ABI used for classes with a user-provided copy constructor.
template <class T>
class rect {
public:
    rect(const rect& other)
        : left(other.left), top(other.top), right(other.right), bottom(other.bottom)
    {
    }

    T left;
    T top;
    T right;
    T bottom;
};
} // namespace core
} // namespace glitch

class HudScreen {
public:
    bool isUsed() const;
    void resetTouch();
    void debug(glitch::video::IVideoDriver* driver);
    bool isInsideScreenZone(LevelObject* object, glitch::core::rect<int> zone) const;
    bool isInsideScreenOuterZone(LevelObject* object) const;
    bool isInsideScreenInnerZone(LevelObject* object) const;

private:
    unsigned char unobserved0[89];
    bool used;                         // +89
    bool touched;                      // +90
    unsigned char unobserved91[1];
    int touchId;                       // +92
    unsigned char unobserved96[20];
    glitch::core::rect<int> innerZone; // +116
    glitch::core::rect<int> outerZone; // +132
};

bool HudScreen::isUsed() const
{
    return used;
}

void HudScreen::resetTouch()
{
    touchId = 0;
    touched = false;
}

void HudScreen::debug(glitch::video::IVideoDriver*)
{
}

bool HudScreen::isInsideScreenOuterZone(LevelObject* object) const
{
    return isInsideScreenZone(object, outerZone);
}

bool HudScreen::isInsideScreenInnerZone(LevelObject* object) const
{
    return isInsideScreenZone(object, innerZone);
}
