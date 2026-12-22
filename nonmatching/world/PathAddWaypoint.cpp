// Research reconstruction of Miami Path::addWaypoint. The vector helpers are
// a reduced model of STLport 5 vector push_back/_M_insert_overflow with the
// game's CustomAlloc/CustomFree allocator; vector3d follows WCH core/Vector3.h
// (altered Irrlicht 1.4.2 excerpt; Irrlicht zlib notice: Copyright (C)
// 2002-2008 Nikolaus Gebhardt, provided 'as-is', altered versions marked as
// such, notice retained).
extern "C" double sqrt(double);
extern "C" void* memmove(void*, const void*, unsigned int);
void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int flags);

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T getLength() const { return (T) sqrt((double)(X * X + Y * Y + Z * Z)); }
    T getDistanceFrom(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLength();
    }
};
}
}

namespace std {
struct __true_type {};
struct __false_type {};

template<class T> struct __type_traits_pod { typedef __false_type pod; };
template<> struct __type_traits_pod<float> { typedef __true_type pod; };

template<class T> class GameVector {
public:
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int n) { return start[n]; }

    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            new (finish) T(value);
            ++finish;
        } else {
            typedef typename __type_traits_pod<T>::pod Pod;
            _M_insert_overflow(finish, value, Pod(), 1, true);
        }
    }

    void _M_insert_overflow(T* position, const T& value, const __false_type&,
                            unsigned int fillLength, bool)
    {
        const unsigned int oldSize = size();
        unsigned int length = oldSize + (oldSize > fillLength ? oldSize : fillLength);
        T* newStart = static_cast<T*>(CustomAlloc(length * sizeof(T)));
        T* newFinish = newStart;
        for (int n = position - start; n > 0; --n) {
            new (newFinish) T(*(start + (position - start - n)));
            ++newFinish;
        }
        new (newFinish) T(value);
        ++newFinish;
        _M_clear();
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }

    void _M_insert_overflow(T* position, const T& value, const __true_type&,
                            unsigned int fillLength, bool)
    {
        const unsigned int oldSize = size();
        unsigned int length = oldSize + (oldSize > fillLength ? oldSize : fillLength);
        T* newStart = static_cast<T*>(CustomAlloc(length * sizeof(T)));
        int bytes = reinterpret_cast<char*>(position) - reinterpret_cast<char*>(start);
        T* newFinish = newStart;
        if (bytes != 0)
            newFinish = reinterpret_cast<T*>(static_cast<char*>(memmove(newStart, start, bytes)) + bytes);
        *newFinish++ = value;
        CustomFree(start, 0);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }

    void _M_clear()
    {
        T* cur = finish;
        while (cur != start)
            --cur;
        CustomFree(cur, 0);
    }

    T* start;
    T* finish;
    T* endOfStorage;
};
}

inline void* operator new(unsigned int, void* place) { return place; }

class Path {
public:
    void addWaypoint(glitch::core::vector3d<float> point);

private:
    unsigned char before68[0x68];
    std::GameVector<glitch::core::vector3d<float> > waypoints;
    std::GameVector<float> distances;
};

void Path::addWaypoint(glitch::core::vector3d<float> point)
{
    float distance;
    unsigned int count = waypoints.size();
    if (count == 0)
        distance = 0.0f;
    else
        distance = distances[distances.size() - 1] + point.getDistanceFrom(waypoints[count - 1]);
    distances.push_back(distance);
    waypoints.push_back(point);
}
