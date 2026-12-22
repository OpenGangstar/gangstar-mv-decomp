// Reconstructed from Miami retail assembly (emitted from GS3DStuff.cpp).
// operator<<(WriteFileStream&, const SSegmentExt&) serializes one batch
// segment:
// - its type (types 6, 9 and 10 also bump g_numSavedCapping);
// - the id of its optional material;
// - an optional CollisionBodyDef;
// - an optional list of SCollisionVertexIndex, with its count as a short.
// A reference to GS3DStuff::s_batchMesh is held for the whole call.
// Element operators are retail externals (see
// FileStreamCompositeOperators.cpp). SSegmentExt is a partial layout
// inferred from the serialized offsets. GCC swaps the first pair of the
// type test, so 9 comes first in the source; the body block is expected
// cold.

struct WriteFileStream;

template <typename T>
WriteFileStream& operator<<(WriteFileStream& stream, const T& value);

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    void grab() const { ++referenceCounter; }
    bool drop() const;
private:
    mutable int referenceCounter;   // +4
};

inline void intrusive_ptr_add_ref(const IReferenceCounted* object)
{
    object->grab();
}

inline void intrusive_ptr_release(const IReferenceCounted* object)
{
    object->drop();
}
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
private:
    T* px;
};
}

class CBatchMesh : public glitch::IReferenceCounted {
};

namespace GS3DStuff {
extern boost::intrusive_ptr<CBatchMesh> s_batchMesh;
}

extern int g_numSavedCapping;

struct SCollisionVertexIndex {
    unsigned short indices[4];
    bool flag;
};

struct CollisionBodyDef;

struct SSegmentMaterial {
    int unknown0;
    unsigned int id;   // +4
};

struct SSegmentExt {
    short type;                            // +0
    CollisionBodyDef* body;                // +4
    SCollisionVertexIndex* indicesBegin;   // +8
    SCollisionVertexIndex* indicesEnd;     // +12
    int unknown16;
    SSegmentMaterial* material;            // +20
};

template <>
WriteFileStream& operator<<(WriteFileStream& stream, const SSegmentExt& segment)
{
    boost::intrusive_ptr<CBatchMesh> mesh(GS3DStuff::s_batchMesh);
    unsigned short type = segment.type;
    if (segment.type == 9 || segment.type == 6 || segment.type == 10)
        ++g_numSavedCapping;
    stream << type;

    unsigned int materialId = 0;
    if (segment.material)
        materialId = segment.material->id;
    stream << materialId;

    bool hasBody = segment.body != 0;
    stream << hasBody;
    if (__builtin_expect(hasBody, 0))
        stream << *segment.body;

    bool hasIndices = segment.indicesBegin != segment.indicesEnd;
    stream << hasIndices;
    if (hasIndices) {
        unsigned short count = segment.indicesEnd - segment.indicesBegin;
        stream << count;
        for (unsigned int i = 0; i < count; ++i)
            stream << segment.indicesBegin[i];
    }
    return stream;
}
