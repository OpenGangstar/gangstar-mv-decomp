// Reconstructed from Miami retail assembly.
// CCustomBatchGridSceneNode::doStream: look up the streamed segment's
// collision descriptor in the batch mesh. Each per-segment record is
// `recordStride` bytes from `records`, with the descriptor pointer at +0x2c.
// Type 2 segments register a collision callback and join the current cell's
// segment list, but only while the current cell (+0x1f0/+0x1f4) is valid.
// Types 3-10 register a callback and report the segment as handled. Type 1
// registers one only when its shape list is empty. Otherwise the segment's
// own flag at +0x20 is returned. Names are inferred from use.

namespace std {
struct __true_type {};

template <typename T, typename A>
class vector {
public:
    void push_back(const T& value)
    {
        if (_M_finish != _M_end_of_storage) {
            *_M_finish = value;
            ++_M_finish;
        } else {
            _M_insert_overflow(_M_finish, value, __true_type(), 1, true);
        }
    }
    unsigned int size() const { return _M_finish - _M_start; }

    void _M_insert_overflow(T* position, const T& value, const __true_type&,
                            unsigned int count, bool atEnd);

    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};
}

template <typename T>
class GameAllocator {};

void CreateCollisionCallback(int kind, void* first, void* second);

struct CollisionShape;

struct SCollisionDescriptor {
    short getType() const { return type; }

    short type;                                                         // +0
    std::vector<CollisionShape*, GameAllocator<CollisionShape*> >* shapes;   // +4
};

namespace glitch { namespace scene {
class CBatchMesh {
public:
    struct SSegment {
        unsigned int unknown0;
        int id;                     // +4
        unsigned char unknown8[0x20 - 8];
        bool streamed;              // +0x20
    };

    SCollisionDescriptor* getCollision(int id) const
    {
        return *reinterpret_cast<SCollisionDescriptor* const*>(records + id * recordStride + 0x2c);
    }

    unsigned char unknown0[8];
    unsigned char* records;         // +8
    unsigned char unknownC[0x70 - 0xc];
    int recordStride;               // +0x70
};
} }

typedef std::vector<glitch::scene::CBatchMesh::SSegment*,
                    GameAllocator<glitch::scene::CBatchMesh::SSegment*> > SegmentVector;

class CCustomBatchGridSceneNode {
public:
    bool doStream(glitch::scene::CBatchMesh::SSegment* segment);

    unsigned char unknown0[0x12c];
    glitch::scene::CBatchMesh* batchMesh;   // +0x12c
    unsigned char unknown130[0x15c - 0x130];
    int gridWidth;                          // +0x15c
    unsigned char unknown160[0x1d8 - 0x160];
    SegmentVector* cellSegments;            // +0x1d8
    unsigned char unknown1dc[0x1f0 - 0x1dc];
    int currentX;                           // +0x1f0
    int currentY;                           // +0x1f4
};

bool CCustomBatchGridSceneNode::doStream(glitch::scene::CBatchMesh::SSegment* segment)
{
    SCollisionDescriptor* collision = batchMesh->getCollision(segment->id);
    if (collision) {
        if (collision->getType() == 2) {
            const int width = gridWidth;
            const int x = currentX;
            const int y = currentY;
            if (x != 0xffff && y != 0xffff) {
                CreateCollisionCallback(0, reinterpret_cast<void*>(segment->id), 0);
                cellSegments[y * width + x].push_back(segment);
            }
        }
        if (collision->getType() == 8 || collision->getType() == 7 || collision->getType() == 6 ||
            collision->getType() == 9 || collision->getType() == 10 || collision->getType() == 3 ||
            collision->getType() == 5 || collision->getType() == 4) {
            CreateCollisionCallback(0, reinterpret_cast<void*>(segment->id), 0);
            return true;
        }
        if (collision->shapes && collision->shapes->size() == 0 && collision->getType() == 1)
            CreateCollisionCallback(0, reinterpret_cast<void*>(segment->id), 0);
    }
    return segment->streamed;
}
