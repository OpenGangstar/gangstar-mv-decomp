// Reconstructed from Miami retail assembly. Pinch zoom shared by DebugCamera
// and FPSCamera: the distance between the first and last touch point changes
// the field of view (+64) by the step (+68), clamped to [6, 50] degrees, and
// the camera is told through its virtual setFOV (+36) when it changed.

extern "C" float sqrtf(float value);

template <class T>
struct Point2D {
    virtual ~Point2D();

    T x;  // +4
    T y;  // +6
};

template <class T>
class GameAllocator {
};

namespace std {

template <class T, class Allocator>
class list {
    struct node {
        node* next;
        node* prev;
        T data;
    };

public:
    class const_iterator {
    public:
        explicit const_iterator(node* position) : current(position) {}
        const T& operator*() const { return current->data; }
        const_iterator& operator--()
        {
            current = current->prev;
            return *this;
        }

    private:
        node* current;
    };

    const_iterator begin() const { return const_iterator(header.next); }
    const_iterator end() const { return const_iterator(const_cast<node*>(reinterpret_cast<const node*>(&header))); }

private:
    struct {
        node* next;
        node* prev;
    } header;
};

}  // namespace std

typedef std::list<Point2D<short>*, GameAllocator<Point2D<short>*> > PointList;

class DebugCamera {
public:
    virtual ~DebugCamera();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void setFOV(float fov);  // slot 9 (+36)

    void zoom(const PointList& points);

private:
    unsigned char unobserved4[48];
    int previousDistance;  // +52
    unsigned char unobserved56[8];
    float fov;             // +64
    float zoomStep;        // +68
};

class FPSCamera {
public:
    virtual ~FPSCamera();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void setFOV(float fov);  // slot 9 (+36)

    void zoom(const PointList& points);

private:
    unsigned char unobserved4[48];
    int previousDistance;  // +52
    unsigned char unobserved56[8];
    float fov;             // +64
    float zoomStep;        // +68
};

void DebugCamera::zoom(const PointList& points)
{
    Point2D<short>* first = *points.begin();
    PointList::const_iterator tail = points.end();
    --tail;
    Point2D<short>* last = *tail;
    float y = first->y - last->y;
    float x = first->x - last->x;
    int distance = static_cast<int>(sqrtf(x * x + y * y));
    int delta = distance - previousDistance;
    if (delta < 0)
        delta = -delta;
    float old = fov;
    if (distance > previousDistance) {
        fov -= delta * zoomStep;
        if (fov < 6.0f)
            fov = 6.0f;
    } else if (distance < previousDistance) {
        fov += delta * zoomStep;
        if (fov > 50.0f)
            fov = 50.0f;
    }
    previousDistance = distance;
    if (fov != old)
        setFOV(fov);
}

void FPSCamera::zoom(const PointList& points)
{
    Point2D<short>* first = *points.begin();
    PointList::const_iterator tail = points.end();
    --tail;
    Point2D<short>* last = *tail;
    float y = first->y - last->y;
    float x = first->x - last->x;
    int distance = static_cast<int>(sqrtf(x * x + y * y));
    int delta = distance - previousDistance;
    if (delta < 0)
        delta = -delta;
    float old = fov;
    if (distance > previousDistance) {
        fov -= delta * zoomStep;
        if (fov < 6.0f)
            fov = 6.0f;
    } else if (distance < previousDistance) {
        fov += delta * zoomStep;
        if (fov > 50.0f)
            fov = 50.0f;
    }
    previousDistance = distance;
    if (fov != old)
        setFOV(fov);
}
