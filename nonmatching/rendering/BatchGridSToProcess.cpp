// Reconstructed from Miami retail assembly.
// CCustomBatchGridSceneNode work-list helpers. Minimal STLport-shaped
// declarations reproduce vector<bool>::operator[] (retail external),
// bit-iterator advance and vector<vector2d<int>>::push_back.

namespace glitch { namespace core {
template <typename T>
struct vector2d {
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d<T>& other) : X(other.X), Y(other.Y) {}
    T X;
    T Y;
};
} }

namespace std {
struct __false_type {};

template <typename T>
class allocator {};

template <typename T, typename A = allocator<T> >
class vector {
public:
    void push_back(const T& value)
    {
        if (_M_finish != _M_end_of_storage) {
            new (_M_finish) T(value);
            ++_M_finish;
        } else {
            _M_insert_overflow_aux(_M_finish, value, __false_type(), 1, true);
        }
    }

    void _M_insert_overflow_aux(T* position, const T& value, const __false_type&,
                                unsigned int count, bool atEnd);

    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};

struct _Bit_reference {
    unsigned int* _M_p;
    unsigned int _M_mask;

    operator bool() const { return (*_M_p & _M_mask) != 0; }
    _Bit_reference& operator=(bool value)
    {
        if (value)
            *_M_p |= _M_mask;
        else
            *_M_p &= ~_M_mask;
        return *this;
    }
};

struct _Bit_iterator {
    unsigned int* _M_p;
    unsigned int _M_offset;

    void _M_advance(int distance)
    {
        int n = distance + _M_offset;
        _M_p += n / 32;
        n = n % 32;
        if (__builtin_expect(n < 0, 1)) {
            n += 32;
            --_M_p;
        }
        _M_offset = (unsigned int)n;
    }

    _Bit_iterator operator+(int distance) const
    {
        _Bit_iterator result = *this;
        result._M_advance(distance);
        return result;
    }

    _Bit_reference operator*() const
    {
        _Bit_reference reference = { _M_p, 1U << _M_offset };
        return reference;
    }
};

template <typename A>
class vector<bool, A> {
public:
    _Bit_reference operator[](unsigned int index);
    _Bit_iterator begin() { return _M_start; }

    _Bit_iterator _M_start;
    _Bit_iterator _M_finish;
    unsigned int* _M_end_of_storage;
};
}

inline void* operator new(__SIZE_TYPE__, void* place) { return place; }

class CCustomBatchGridSceneNode {
public:
    struct SToDelete {
        void in(int x, int y, int width, int height);
        unsigned int unknown0;                                  // +0
        std::vector<bool>* visited;                             // +4
        std::vector<glitch::core::vector2d<int> >* cells;       // +8
    };
    struct SToProcess {
        void in(int x, int y, int width, int height);
        unsigned int unknown0;                                  // +0
        std::vector<bool>* visited;                             // +4
        std::vector<glitch::core::vector2d<int> >* cells;       // +8
    };
};

void CCustomBatchGridSceneNode::SToDelete::in(int x, int y, int width, int height)
{
    if (y < 0 || x < 0 || y >= height || x >= width)
        return;
    int index = width * y + x;
    if (!(*visited)[index])
        return;
    (*visited)[index] = false;
    cells->push_back(glitch::core::vector2d<int>(x, y));
}

void CCustomBatchGridSceneNode::SToProcess::in(int x, int y, int width, int height)
{
    if (y < 0 || x < 0 || y >= height || x >= width)
        return;
    int index = width * y + x;
    if ((*visited)[index])
        return;
    *(visited->begin() + index) = true;
    cells->push_back(glitch::core::vector2d<int>(x, y));
}
