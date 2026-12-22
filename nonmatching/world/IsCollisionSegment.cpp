// Reconstructed from Miami retail assembly.
// isCollisionSegment reports whether a batch-grid segment should get
// collision. It requires all of the following:
// - collision creation is enabled (g_createCollisions);
// - the segment has an SSegmentExt;
// - the extension's target list exists and is empty;
// - its type is 1-6, 9 or 10 (retail tests 1, 3, 2, 5, 4, 6, 9, then
//   10; GCC swaps adjacent pairs of an || chain, so the source lists 3,
//   1, 5, 2, 6, 4, 9, and 10 is a separate return).
// The segment argument is an index passed as void*. Field names are
// placeholders.

typedef char VerifyPointerSize[sizeof(void*) == sizeof(unsigned int) ? 1 : -1];

template <class T>
struct SegmentVector {
    unsigned int size() const { return finish - start; }
    T* start;
    T* finish;
    T* endOfStorage;
};

struct SSegmentExt {
    short type;                         // +0
    SegmentVector<void*>* targets;      // +4
};

struct CBatchMeshView {
    unsigned char unknown0[8];
    unsigned char* segments;            // +8
    unsigned char unknown12[100];
    unsigned int segmentStride;         // +112
};

class CCustomBatchGridSceneNode {
public:
    unsigned char unknown0[300];
    CBatchMeshView* mesh;               // +300
};

extern bool g_createCollisions;

bool isCollisionSegment(CCustomBatchGridSceneNode* node, void* segment)
{
    CBatchMeshView* mesh = node->mesh;
    SSegmentExt* ext = *reinterpret_cast<SSegmentExt**>(
        mesh->segments + reinterpret_cast<unsigned int>(segment) * mesh->segmentStride + 44);
    if (!g_createCollisions || !ext || !ext->targets || ext->targets->size() != 0)
        return false;
    short type = ext->type;
    if (type == 3 || type == 1 || type == 5 || type == 2 || type == 6 || type == 4 || type == 9)
        return true;
    return type == 10;
}
