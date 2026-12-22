// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.{h,cpp}, TouchScreenIPhone.{h,cpp},
// TouchScreenWin32.h and src/game/core/Point2D.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
// Miami constructors and destructors of the touch screen classes. The
// Android, Glf and Win32 variants are reconstructed from Miami retail assembly.
// update() is declared ahead of each destructor so that the class vtables
// stay external to this translation unit.

namespace glitch {
namespace core {
template <class T>
class rect;
}

struct SEvent;

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual bool OnEvent(const SEvent& event) = 0;
};
}  // namespace glitch

namespace glf {
class InputManager;
}

template <class T>
struct Rct;
struct TouchIDList;

template <class T>
struct Point2D {
    Point2D(T x = 0, T y = 0) : x(x), y(y) {}
    virtual ~Point2D() {}

    T x;
    T y;
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double) = 0;
};

class TouchScreenBase : public IUpdatable {
public:
    TouchScreenBase();
    virtual void update(double elapsed);
    virtual ~TouchScreenBase();
    virtual short getLeftBound() const = 0;
    virtual short getRightBound() const = 0;
    virtual short getTopBound() const = 0;
    virtual short getBottomBound() const = 0;
    virtual Rct<short> getDimension() const;
    virtual void getDimension(Rct<short>& result) const;
    virtual void touchBegan(const Point2D<short>& point, long id);
    virtual void touchMoved(const Point2D<short>& point, long id);
    virtual void touchEnded(const Point2D<short>& point, long id);
    virtual void touchCancelled(const Point2D<short>& point, long id);
    virtual bool isRegionPressed(const glitch::core::rect<float>& region) const;
    virtual long getTouchIDInitiatedInRegion(const glitch::core::rect<float>& region) const;
    virtual long getTouchIDInRegion(const glitch::core::rect<float>& region) const;
    virtual Point2D<short>* getTouchPoint(long id);
    virtual Point2D<short>* getFirstTouchPoint(long id);
    virtual int getNumPoints(long id) const;
    virtual Point2D<short> getTouchDisplacement(long id) const;
    virtual int getSwipeDirection(long id) const;
    virtual TouchIDList getTouchIDList() const;

    void clear();

    static TouchScreenBase* s_touchScreenBase;

protected:
    struct _TouchPointInfo {
        _TouchPointInfo() : hasPoints(false), active(false) {}

        Point2D<short> first;
        Point2D<short> current;
        Point2D<short> previous;
        double lastTouchTime;
        bool hasPoints;
        int numPoints;
        int swipeDirection;
        bool active;
        long externalId;
        unsigned char unknown52[4];
    };

    unsigned char unknown4[4];
    _TouchPointInfo points[8];
    double currentTime;
    bool enabled;
    int slotCount;
};

class TouchScreenAndroid : public TouchScreenBase {
public:
    TouchScreenAndroid(float left, float top, float right, float bottom);
    virtual short getLeftBound() const;
    virtual ~TouchScreenAndroid();
    virtual short getRightBound() const;
    virtual short getTopBound() const;
    virtual short getBottomBound() const;
    virtual long getTouchIDInRegion(const glitch::core::rect<float>& region) const;
    virtual bool isRegionPressed(const glitch::core::rect<float>& region) const;

private:
    short left, right, top, bottom;
};

class TouchScreenGlf : public TouchScreenBase {
public:
    TouchScreenGlf(glf::InputManager& inputManager);
    virtual void update(double elapsed);
    virtual ~TouchScreenGlf();
    virtual short getLeftBound() const;
    virtual short getRightBound() const;
    virtual short getTopBound() const;
    virtual short getBottomBound() const;

private:
    glf::InputManager& inputManager;
};

class TouchScreenIPhone : public TouchScreenBase {
public:
    TouchScreenIPhone(float left, float top, float right, float bottom);
    virtual short getLeftBound() const;
    virtual ~TouchScreenIPhone();
    virtual short getRightBound() const;
    virtual short getTopBound() const;
    virtual short getBottomBound() const;
    virtual long getTouchIDInRegion(const glitch::core::rect<float>& region) const;
    virtual bool isRegionPressed(const glitch::core::rect<float>& region) const;

private:
    short left, right, top, bottom;
};

class TouchScreenWin32 : public TouchScreenBase, public glitch::IEventReceiver {
public:
    TouchScreenWin32();
    virtual bool OnEvent(const glitch::SEvent& event);
    virtual ~TouchScreenWin32();
    virtual short getLeftBound() const;
    virtual short getRightBound() const;
    virtual short getTopBound() const;
    virtual short getBottomBound() const;
};

TouchScreenAndroid::~TouchScreenAndroid()
{
}

TouchScreenAndroid::TouchScreenAndroid(float left, float top, float right, float bottom)
{
    this->left = static_cast<short>(left);
    this->right = static_cast<short>(right);
    this->top = static_cast<short>(top);
    this->bottom = static_cast<short>(bottom);
    s_touchScreenBase = this;
}

TouchScreenBase::TouchScreenBase()
{
    enabled = true;
    slotCount = 0;
    currentTime = 0.0;
}

TouchScreenBase::~TouchScreenBase()
{
    clear();
}

TouchScreenGlf::TouchScreenGlf(glf::InputManager& inputManager) : inputManager(inputManager)
{
    s_touchScreenBase = this;
    slotCount = 0;
}

TouchScreenGlf::~TouchScreenGlf()
{
}

TouchScreenIPhone::~TouchScreenIPhone()
{
}

TouchScreenIPhone::TouchScreenIPhone(float left, float top, float right, float bottom)
{
    this->left = static_cast<short>(left);
    this->right = static_cast<short>(right);
    this->top = static_cast<short>(top);
    this->bottom = static_cast<short>(bottom);
    s_touchScreenBase = this;
}

TouchScreenWin32::~TouchScreenWin32()
{
}

TouchScreenWin32::TouchScreenWin32()
{
    s_touchScreenBase = this;
    slotCount = 0;
}
