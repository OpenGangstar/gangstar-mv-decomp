// Reconstructed from Miami retail assembly.
// Platform touch callbacks: convert to a Point2D<short> and forward to TouchScreenBase.

template <class T> struct Point2D {
    Point2D(T x = 0, T y = 0) : x(x), y(y) {}
    virtual ~Point2D() {}

    T x;
    T y;
};

class TouchScreenBase {
public:
    virtual ~TouchScreenBase();
    virtual void touchBegan(const Point2D<short>& point, long id);
    virtual void touchMoved(const Point2D<short>& point, long id);
    virtual void touchEnded(const Point2D<short>& point, long id);
    virtual void touchCancelled(const Point2D<short>& point, long id);

    static void ConvertCoord(Point2D<short>& point);

protected:
    long getID(long externalId);

    unsigned char storage4[460];
    bool enabled;   // +464
    int slotCount;  // +468
};

void operator delete(void*) throw();

bool isAcceptingInteractionEvents();

class TouchScreenAndroid : public TouchScreenBase {
public:
    void touchBegan(float x, float y, double time, int taps, float, float, long externalId);
    void touchMoved(float x, float y, double time, int taps, float, float, long externalId);
    void touchEnded(float x, float y, double time, int taps, float, float, long externalId);
    void touchCancelled(float x, float y, double time, int taps, float, float, long externalId);
};

void TouchScreenAndroid::touchCancelled(float x, float y, double, int, float, float, long externalId)
{
    if (!enabled)
        return;
    if (!isAcceptingInteractionEvents())
        return;
    long id = getID(externalId);
    Point2D<short> point((short)x, (short)y);
    ConvertCoord(point);
    TouchScreenBase::touchCancelled(point, id);
}

void TouchScreenAndroid::touchEnded(float x, float y, double, int, float, float, long externalId)
{
    if (!enabled)
        return;
    if (!isAcceptingInteractionEvents())
        return;
    long id = getID(externalId);
    Point2D<short> point((short)x, (short)y);
    ConvertCoord(point);
    TouchScreenBase::touchEnded(point, id);
}

void TouchScreenAndroid::touchMoved(float x, float y, double, int, float, float, long externalId)
{
    if (!enabled)
        return;
    if (!isAcceptingInteractionEvents())
        return;
    long id = getID(externalId);
    Point2D<short> point((short)x, (short)y);
    ConvertCoord(point);
    TouchScreenBase::touchMoved(point, id);
}

void TouchScreenAndroid::touchBegan(float x, float y, double, int, float, float, long externalId)
{
    if (!enabled)
        return;
    if (!isAcceptingInteractionEvents())
        return;
    long id = getID(externalId);
    Point2D<short> point((short)x, (short)y);
    ConvertCoord(point);
    TouchScreenBase::touchBegan(point, id);
}
