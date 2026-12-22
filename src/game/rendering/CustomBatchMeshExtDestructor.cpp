// Reconstructed from Miami retail assembly.
// CCustomBatchMeshExt destructors (D1, D2, D0). The class derives from the
// glitch template CBatchMeshExt<SSegmentExt*> (weak vtable, inline
// destructor), which derives from CBatchMesh. It owns the per-segment extra
// data in a GameAllocator vector at +0x7c. Each segment is destroyed
// explicitly and returned to the SSegmentExt pool. An explicit
// instantiation declaration keeps the template's vtable out of this unit.
// The save/load overrides come first so that the key function, and with it
// the vtable, stays with them.

void CustomFree(void* pointer, int flags);

namespace glitch {
namespace io { class IReadFile; class IWriteFile; }
namespace os { enum E_ENDIAN { EEN_LITTLE, EEN_BIG }; }

namespace scene {
class CBatchMesh {
public:
    virtual ~CBatchMesh();
    unsigned char unknown4[0x7c - 4];
};

template <typename T>
class CBatchMeshExt : public CBatchMesh {
public:
    virtual ~CBatchMeshExt() {}
    virtual void loadSegmentExtraData(void* data, io::IReadFile* file, bool swap) {}
    virtual void saveSegmentExtraData(const void* data, io::IWriteFile* file, os::E_ENDIAN endian) const {}
};
}
}

struct SSegmentExt {
    ~SSegmentExt();
    static void Free(void* pointer);
};

extern template class glitch::scene::CBatchMeshExt<SSegmentExt*>;

template <typename T>
struct SegmentVector {
    ~SegmentVector()
    {
        if (start)
            CustomFree(start, 0);
    }
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
    T* start;
    T* finish;
    T* endOfStorage;
};

class CCustomBatchMeshExt : public glitch::scene::CBatchMeshExt<SSegmentExt*> {
public:
    virtual void loadSegmentExtraData(void* data, glitch::io::IReadFile* file, bool swap);
    virtual ~CCustomBatchMeshExt();

    SegmentVector<SSegmentExt*> segments;   // +0x7c
};

CCustomBatchMeshExt::~CCustomBatchMeshExt()
{
    for (unsigned int i = 0; i < segments.size(); ++i) {
        if (SSegmentExt* segment = segments[i]) {
            segment->~SSegmentExt();
            SSegmentExt::Free(segment);
        }
    }
}
