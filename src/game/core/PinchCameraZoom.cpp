// Reconstructed from Miami retail assembly. DebugCamera pinch zoom (the
// FPSCamera copy moved to the FPSCamera.cpp translation unit): the distance
// between the first and last touch point changes the field of view (+64) by
// the step (+68), clamped to [6, 50] degrees, and the camera is told through
// its virtual setFOV (+36) when it changed.
// Reconstructed from Miami retail assembly. FPSCamera pinch zoom (DebugCamera
// has the same body, in DebugCamera.cpp): the distance between the first and last touch point changes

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

