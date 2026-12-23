// CCustomBatchGridSceneNode.cpp: one source for the retail translation unit
// CCustomBatchGridSceneNode.cpp (STT_FILE #5060, retail path
// sources/Game/GLitchExtensions/CCustomBatchGridSceneNode.cpp), verified in per-TU
// mode (miami_tu_v1). It merges the former units
// CCustomBatchGridSceneNodeIsAllDoneLoading, BatchGridSetReleased,
// CCustomBatchGridSceneNodeSetLoaded,
// CustomBatchGridDoRelease, CollisionCallbackCreate and CollisionCallbackDestroy, and
// this file's functions from BatchGridRegisterAndSpriteRenderer and WorldFreeStubs,
// on one class view. Functions appear in retail address order.
//
// The retail-WEAK copies that no matched code of this file references are selected
// too: SViewRectSub, buildTextureMatIdMap<256> and the SToProcess destructors and out
// as kept_weak; the IViewCallback and SToDelete destructors, in and out through their
// weak vtables (declared COMDAT referrers). Their D2s are discarded. Not selected
// here: SToProcess::in (unmatched; nonmatching/rendering/BatchGridSToProcess.md) and
// the large unmatched members (collision building, billboards, cells, texture pool,
// constructors and destructor).
//
// setReleased calls a local IPA clone of vector<SSegment*>::resize (size argument
// folded to 0); resizeSegmentsToZero stands in for it (a local extra whose linked
// bytes and relocations are verified equal to the clone's; uncredited).
//
// Reconstructed from Miami retail assembly. Class view: offsets are those of the
// retail loads and stores; gaps are unobserved.

void operator delete(void*) throw();
extern "C" float ceilf(float value);
inline void* operator new(__SIZE_TYPE__, void* place) { return place; }

namespace glitch {
namespace core {
template <typename T>
struct vector2d {
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d<T>& other) : X(other.X), Y(other.Y) {}
    T X;
    T Y;
};

template <typename T>
struct position2d {
    position2d(T x, T y) : X(x), Y(y) {}
    position2d(const position2d<T>& other) : X(other.X), Y(other.Y) {}
    T X;
    T Y;
};
}

namespace scene {
class CBatchSceneNode;
class CBatchMesh {
public:
    struct SSegment;
};

template <class Node, class Mesh> class CBatchGridSceneNodeTmpl {
public:
    void onRegisterSceneNode();
};
}
}

// Minimal STLport-shaped containers: vector::push_back, the vector<bool> bit
// reference, and deque<void*>::push_back (finish iterator at +16).
namespace std {
struct __false_type {};

template <typename T>
class allocator {};

template <typename T, typename A = allocator<T> >
class vector {
public:
    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int index) { return _M_start[index]; }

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
    void _M_fill_insert(T* position, unsigned int count, const T& value);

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

};

template <typename A>
class vector<bool, A> {
public:
    _Bit_reference operator[](unsigned int index);

    _Bit_iterator _M_start;
    _Bit_iterator _M_finish;
    unsigned int* _M_end_of_storage;
};

template <class T, class A = allocator<T> > class deque {
public:
    void push_back(const T& value)
    {
        if (finishCur != finishLast - 1) {
            *finishCur = value;
            ++finishCur;
        } else {
            _M_push_back_aux_v(value);
        }
    }
    void _M_push_back_aux_v(const T& value);

private:
    T* startCur;
    T* startFirst;
    T* startLast;
    T** startNode;
    T* finishCur;   // +16
    T* finishFirst; // +20
    T* finishLast;  // +24
    T** finishNode; // +28
};
}

template <class T> class GameAllocator {};

class CStreamTexture {
public:
    int getPoolMaterialID();
};

// Indexes the streamed textures by pool material id. Retail keeps the <256>
// instantiation as a weak copy here; its caller is not matched yet (kept_weak).
template <unsigned int N>
void buildTextureMatIdMap(std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >& textures,
                          CStreamTexture* (&map)[N])
{
    for (int i = 0; i < textures.size(); ++i)
        map[textures[i]->getPoolMaterialID()] = textures[i];
}

template void buildTextureMatIdMap<256u>(std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >& textures,
                                         CStreamTexture* (&map)[256]);

struct StreamTextureVector {
    CStreamTexture** first;
    CStreamTexture** last;
    unsigned int size() const { return last - first; }
};

class CStreamTextureManager {
public:
    static CStreamTextureManager* Get();
    StreamTextureVector& getTexturesToStream();
};

struct SCollisionShape {
    short type;
};

struct SSegmentEntry {
    unsigned char unknown0[44];
    SCollisionShape* collision;  // +44
};

struct SSegmentTable {
    unsigned char unknown0[8];
    char* entries;               // +8
    unsigned char unknown12[100];
    int stride;                  // +112
};

typedef std::vector<glitch::scene::CBatchMesh::SSegment*, GameAllocator<glitch::scene::CBatchMesh::SSegment*> >
    SegmentList;

// Stands in for the retail clone of SegmentList::resize(0, value), GCC's IPA
// specialisation with the size folded in; its body reproduces the clone's code
// (erase(begin(), end()) when not empty, otherwise an empty fill-insert at the end).
void resizeSegmentsToZero(SegmentList* list, glitch::scene::CBatchMesh::SSegment* const& value);

extern bool g_createCollisions;
extern std::deque<void*> gCollisionSegmentHandles;
extern std::deque<void*> g_removedCollisionSegmentHandles;

void DestroyCollisionCallback(int unused, void* handle, void* user);

// The base template's members are not modelled; the fields below are this class's
// view from offset 0.
class CCustomBatchGridSceneNode
    : public glitch::scene::CBatchGridSceneNodeTmpl<glitch::scene::CBatchSceneNode, glitch::scene::CBatchMesh> {
public:
    // The grid visitors are header inlines: retail keeps their D1, D0, in, out and
    // vtables as weak copies and has no D2 (discarded here). Nothing matched in this
    // file constructs them, so `used` emits them (kept_weak).
    class IViewCallback {
    public:
        virtual __attribute__((used)) ~IViewCallback() {}
        virtual void in(int x, int y, int width, int height) = 0;
        virtual void out(int x, int y, int width, int height) = 0;
    };

    // Queues each still-unvisited cell inside the grid and marks it visited (in() is
    // not reconstructed yet).
    struct SToProcess : public IViewCallback {
        virtual __attribute__((used)) ~SToProcess() {}
        virtual void in(int x, int y, int width, int height);
        virtual __attribute__((used)) void out(int, int, int, int) {}

        std::vector<bool>* visited;                             // +4
        std::vector<glitch::core::vector2d<int> >* cells;       // +8
    };

    // Queues each visited cell inside the grid and clears its visited bit.
    struct SToDelete : public IViewCallback {
        virtual __attribute__((used)) ~SToDelete() {}
        virtual __attribute__((used)) void in(int x, int y, int width, int height)
        {
            if (y < 0 || x < 0 || y >= height || x >= width)
                return;
            int index = width * y + x;
            if (!(*visited)[index])
                return;
            (*visited)[index] = false;
            cells->push_back(glitch::core::vector2d<int>(x, y));
        }
        virtual __attribute__((used)) void out(int, int, int, int) {}

        std::vector<bool>* visited;                             // +4
        std::vector<glitch::core::vector2d<int> >* cells;       // +8
    };

    struct SViewRect {
        float X0;   // +0
        float Y0;   // +4
        float X1;   // +8
        float Y1;   // +0xc
    };

    // Visits the cells of view: out() for those also inside other, in() for the rest.
    // A header inline that retail keeps as a weak copy; its callers are not matched yet,
    // so `used` emits it (kept_weak).
    __attribute__((used)) void SViewRectSub(const SViewRect& view, const SViewRect& other,
                                            IViewCallback& callback, int first, int second)
    {
        if (view.X1 - view.X0 == 0.0f && view.Y1 - view.Y0 == 0.0f)
            return;

        const int startY = (int)view.Y0;
        const int endY = (int)ceilf(view.Y1);
        const int startX = (int)view.X0;
        const int endX = (int)ceilf(view.X1);
        const int otherStartY = (int)other.Y0;
        const int otherEndY = (int)ceilf(other.Y1);
        const int otherStartX = (int)other.X0;
        const int otherEndX = (int)ceilf(other.X1);

        for (int y = startY; y < endY; ++y) {
            for (int x = startX; x < endX; ++x) {
                if (x >= otherStartX && x < otherEndX && y >= otherStartY && y < otherEndY)
                    callback.out(x, y, first, second);
                else
                    callback.in(x, y, first, second);
            }
        }
    }

    bool IsAllDoneLoading();
    void onRegisterSceneNode();
    void updateBillboards();
    void setLoaded(int x, int y);
    void setReleased(int x, int y);
    bool doRelease(void* segment) const;

    unsigned char unknown0[300];
    SSegmentTable* m_segments;                                      // +0x12c
    unsigned char unknown130[0x15c - 0x130];
    int gridWidth;                                                  // +0x15c
    unsigned char unknown160[0x1d8 - 0x160];
    SegmentList* cellSegments;                                      // +0x1d8
    unsigned char unknown1dc[0x1f0 - 0x1dc];
    int lastLoadedX;                                                // +0x1f0
    int lastLoadedY;                                                // +0x1f4
    std::vector<glitch::core::position2d<int> > loaded;            // +0x1f8
    std::vector<glitch::core::position2d<int> > released;          // +0x204
};

bool isSegmentLoaded(CCustomBatchGridSceneNode* node, void* segment)
{
    return true;
}

bool CCustomBatchGridSceneNode::IsAllDoneLoading()
{
    return CStreamTextureManager::Get()->getTexturesToStream().size() == 0;
}

void resizeSegmentsToZero(SegmentList* list, glitch::scene::CBatchMesh::SSegment* const& value)
{
    glitch::scene::CBatchMesh::SSegment** start = list->_M_start;
    glitch::scene::CBatchMesh::SSegment** finish = list->_M_finish;
    unsigned int size = finish - start;
    if (0 < size) {
        if (finish != start)
            list->_M_finish = start;
    } else {
        list->_M_fill_insert(finish, 0, value);
    }
}

// Billboards are refreshed only while collision creation is enabled.
void CCustomBatchGridSceneNode::onRegisterSceneNode()
{
    if (g_createCollisions)
        updateBillboards();
    glitch::scene::CBatchGridSceneNodeTmpl<glitch::scene::CBatchSceneNode,
                                           glitch::scene::CBatchMesh>::onRegisterSceneNode();
}

// Queues the loaded cell and remembers it as the last one.
void CCustomBatchGridSceneNode::setLoaded(int x, int y)
{
    loaded.push_back(glitch::core::position2d<int>(x, y));
    lastLoadedX = x;
    lastLoadedY = y;
}

// Queues the released cell and clears its segment list.
void CCustomBatchGridSceneNode::setReleased(int x, int y)
{
    released.push_back(glitch::core::position2d<int>(x, y));
    resizeSegmentsToZero(&cellSegments[y * gridWidth + x], 0);
}

void DestroyCollisionCallback(int unused, void* handle, void* user)
{
    g_removedCollisionSegmentHandles.push_back(handle);
}

// A segment whose collision shape is of type 1 is queued for collision removal and
// kept; any other segment may be released.
bool CCustomBatchGridSceneNode::doRelease(void* segment) const
{
    SSegmentTable* table = m_segments;
    SSegmentEntry* entry = reinterpret_cast<SSegmentEntry*>(table->entries + table->stride * (int)segment);
    SCollisionShape* collision = entry->collision;
    if (collision && collision->type == 1) {
        DestroyCollisionCallback(0, segment, (void*)this);
        return false;
    }
    return true;
}

// Segment handles are queued only while collision creation is enabled.
void CreateCollisionCallback(int unused, void* handle, void* user)
{
    if (__builtin_expect(g_createCollisions, 0))
        gCollisionSegmentHandles.push_back(handle);
}
