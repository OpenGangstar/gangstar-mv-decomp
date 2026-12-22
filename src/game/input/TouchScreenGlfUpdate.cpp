// Reconstructed from Miami retail assembly.
// TouchScreenGlf::update drains every glf touch pad of gamepad 0, converts
// each event point to screen coordinates and dispatches it to the
// TouchScreenBase press (0), move (1, 2) or release (3) handler before the
// common TouchScreenBase update. Only the glf members read here are
// modelled.

template <class T>
class Point2D {
public:
    Point2D(T px, T py) : x(px), y(py) {}
    virtual ~Point2D() {}

    T x;
    T y;
};

extern template class Point2D<short>;

namespace glf {

class TouchPad {
public:
    struct TpEvent {
        int type;
        short x;
        short y;
    };

    long Uid() const;
    bool ConsumeEvent(TpEvent& event);

private:
    unsigned char unobserved0[500];
};

class Gamepad {
public:
    TouchPad& GetTouchPad(unsigned int index)
    {
        if (index >= m_touchPadCount)
            index = m_touchPadCount;
        return m_touchPads[index];
    }

    unsigned int GetTouchPadCount() const { return m_touchPadCount; }

    unsigned char unobserved0[28];
    unsigned int m_touchPadCount;  // +28
    TouchPad* m_touchPads;         // +32
};

class InputManager {
public:
    Gamepad* GetGamepad(unsigned int index);
};

}  // namespace glf

class TouchScreenBase {
public:
    virtual void unknownTouchScreenSlot0();
    virtual void unknownTouchScreenSlot1();
    virtual void unknownTouchScreenSlot2();
    virtual void unknownTouchScreenSlot3();
    virtual void unknownTouchScreenSlot4();
    virtual void unknownTouchScreenSlot5();
    virtual void unknownTouchScreenSlot6();
    virtual void unknownTouchScreenSlot7();
    virtual void unknownTouchScreenSlot8();
    virtual void onTouchPressed(Point2D<short>& point, long id);   // slot 9 (+36)
    virtual void onTouchMoved(Point2D<short>& point, long id);     // slot 10 (+40)
    virtual void onTouchReleased(Point2D<short>& point, long id);  // slot 11 (+44)

    void update(double elapsed);
    static void ConvertCoord(Point2D<short>& point);

protected:
    long getID(long externalId);
};

class TouchScreenGlf : public TouchScreenBase {
public:
    void update(double elapsed);

private:
    unsigned char unobserved4[468];
    glf::InputManager* m_inputManager;  // +472
};

void TouchScreenGlf::update(double elapsed)
{
    glf::Gamepad* gamepad = m_inputManager->GetGamepad(0);
    for (unsigned int i = 0; i < gamepad->GetTouchPadCount(); ++i) {
        glf::TouchPad& touchPad = gamepad->GetTouchPad(i);
        long id = getID(touchPad.Uid());
        glf::TouchPad::TpEvent event;
        while (touchPad.ConsumeEvent(event)) {
            Point2D<short> point(event.x, event.y);
            ConvertCoord(point);
            if (event.type == 0)
                onTouchPressed(point, id);
            else if (event.type == 1)
                onTouchMoved(point, id);
            else if (event.type == 2)
                onTouchMoved(point, id);
            else if (event.type == 3)
                onTouchReleased(point, id);
        }
    }
    TouchScreenBase::update(elapsed);
}
