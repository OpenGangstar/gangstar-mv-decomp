// Reconstructed from Miami retail assembly.
// CCustomBatchGridSceneNode::setReleased(int, int): queue the released cell
// and clear its segment list. Retail calls GCC's IPA-CP clone
// vector<SSegment*>::resize(0, value).clone.13 (size argument folded away);
// it is declared here with an asm label, as in other clone-calling units.

namespace glitch { namespace core {
template <typename T>
struct position2d {
    position2d(T x, T y) : X(x), Y(y) {}
    position2d(const position2d<T>& other) : X(other.X), Y(other.Y) {}
    T X;
    T Y;
};
} }

namespace glitch { namespace scene { namespace CBatchMesh { struct SSegment; } } }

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
}

inline void* operator new(__SIZE_TYPE__, void* place) { return place; }

struct SegmentList {
    glitch::scene::CBatchMesh::SSegment** start;
    glitch::scene::CBatchMesh::SSegment** finish;
    glitch::scene::CBatchMesh::SSegment** endOfStorage;
};

void resizeSegmentsToZero(SegmentList* list, glitch::scene::CBatchMesh::SSegment* const& value)
    __asm__("_ZNSt6vectorIPN6glitch5scene10CBatchMesh8SSegmentE13GameAllocatorIS4_EE6resizeEjRKS4_.clone.13");

class CCustomBatchGridSceneNode {
public:
    void setReleased(int x, int y);

    unsigned char unknown0[0x15c];
    int gridWidth;                                                  // +0x15c
    unsigned char unknown160[0x1d8 - 0x160];
    SegmentList* cellSegments;                                      // +0x1d8
    unsigned char unknown1dc[0x204 - 0x1dc];
    std::vector<glitch::core::position2d<int> > released;          // +0x204
};

void CCustomBatchGridSceneNode::setReleased(int x, int y)
{
    released.push_back(glitch::core::position2d<int>(x, y));
    resizeSegmentsToZero(&cellSegments[y * gridWidth + x], 0);
}
