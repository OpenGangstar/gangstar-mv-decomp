// Reconstructed from Miami retail assembly (emitted from GS3DStuff.cpp).
// operator>>(ReadFileStream&, SSegmentExt&) is the reader for
// FileStreamSegmentExtWrite. It reads, in order:
// - the type (types 6, 9 and 10 bump g_numLoadedCapping);
// - the material id, into the material pointer slot;
// - an optional CollisionBodyDef, constructed in its pool;
// - an optional list of SCollisionVertexIndex, with its count as a short.
// A reference to GS3DStuff::s_batchMesh is held for the whole call.
// SCollisionVertexIndex has a user-declared empty destructor. That makes it
// non-POD, so copies move only its 9 data bytes. The STLport push_back and
// its overflow path (move, construct, destroy the old range, deallocate)
// are inline. Element operators are retail externals. Layouts are partial.

struct ReadFileStream;
template <typename T>
ReadFileStream& operator>>(ReadFileStream& stream, T& value);

void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int hint);

inline void* operator new(__SIZE_TYPE__, void* place) { return place; }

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

extern int g_numLoadedCapping;

struct SCollisionVertexIndex {
    SCollisionVertexIndex() : flag(false)
    {
        indices[0] = 0;
        indices[1] = 0;
        indices[2] = 0;
        indices[3] = 0;
    }
    ~SCollisionVertexIndex() {}
    unsigned short indices[4];   // +0
    bool flag;                   // +8
};

struct CollisionBodyVector;
void CollisionBodyVector_construct(CollisionBodyVector* vector)
    __asm__("_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EEC1Ej.clone.11");

struct CollisionBodyVector {
    CollisionBodyVector() { CollisionBodyVector_construct(this); }
    void* start;
    void* finish;
    void* endOfStorage;
};

struct b2Vec2 {
    float x;
    float y;
    void SetZero()
    {
        x = 0.0f;
        y = 0.0f;
    }
    void Set(float newX, float newY)
    {
        x = newX;
        y = newY;
    }
};

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
};

struct b2BodyDef {
    b2BodyDef()
    {
        massData.center.SetZero();
        massData.mass = 0.0f;
        massData.I = 0.0f;
        userData = 0;
        position.Set(0.0f, 0.0f);
        angle = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        isSleeping = false;
        fixedRotation = false;
        isBullet = false;
    }
    b2MassData massData;    // +0
    void* userData;         // +16
    b2Vec2 position;        // +20
    float angle;            // +28
    float linearDamping;    // +32
    float angularDamping;   // +36
    bool allowSleep;        // +40
    bool isSleeping;
    bool fixedRotation;
    bool isBullet;
};

struct b2ShapeDef;

struct CollisionBodyDef {
    static CollisionBodyDef* Alloc();
    CollisionBodyDef() : shape(0) {}
    CollisionBodyVector bodies;   // +0
    b2BodyDef bodyDef;            // +12
    b2ShapeDef* shape;            // +56
};

// STLport vector<SCollisionVertexIndex> with the GameAllocator.
struct VertexIndexVector {
    SCollisionVertexIndex* start;
    SCollisionVertexIndex* finish;
    SCollisionVertexIndex* endOfStorage;

    static const unsigned int& maximum(const unsigned int& left, const unsigned int& right)
    {
        return left < right ? right : left;
    }
    void insertOverflow(SCollisionVertexIndex* position, const SCollisionVertexIndex& value)
    {
        const unsigned int oldSize = finish - start;
        const unsigned int length = oldSize + maximum(oldSize, 1u);
        SCollisionVertexIndex* newStart = static_cast<SCollisionVertexIndex*>(
            CustomAlloc(length * sizeof(SCollisionVertexIndex)));
        SCollisionVertexIndex* newFinish = newStart;
        const SCollisionVertexIndex* source = start;
        for (int count = position - start; count > 0; --count) {
            new (newFinish) SCollisionVertexIndex(*source);
            ++source;
            ++newFinish;
        }
        new (newFinish) SCollisionVertexIndex(value);
        ++newFinish;
        for (SCollisionVertexIndex* p = finish; p != start;) {
            --p;
            p->~SCollisionVertexIndex();
        }
        CustomFree(start, 0);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }
    void push_back(const SCollisionVertexIndex& value)
    {
        if (finish != endOfStorage) {
            new (finish) SCollisionVertexIndex(value);
            ++finish;
        } else {
            insertOverflow(finish, value);
        }
    }
};

struct SSegmentExt {
    unsigned short type;          // +0
    unsigned short flags;         // +2
    CollisionBodyDef* body;       // +4
    VertexIndexVector indices;    // +8
    unsigned int materialId;      // +20: the material pointer slot before resolution
};

template <>
ReadFileStream& operator>>(ReadFileStream& stream, SSegmentExt& segment)
{
    boost::intrusive_ptr<CBatchMesh> mesh(GS3DStuff::s_batchMesh);
    unsigned short type = 0;
    stream >> type;
    if (type == 6 || type == 9 || type == 10)
        ++g_numLoadedCapping;
    stream >> segment.materialId;
    segment.type = type;
    segment.flags = 0;
    bool hasBody;
    stream >> hasBody;
    if (hasBody) {
        CollisionBodyDef* body = new (CollisionBodyDef::Alloc()) CollisionBodyDef();
        segment.body = body;
        stream >> *body;
    }
    bool hasIndices;
    stream >> hasIndices;
    if (hasIndices) {
        unsigned short count;
        stream >> count;
        for (unsigned int i = 0; i < count; ++i) {
            SCollisionVertexIndex index;
            stream >> index;
            segment.indices.push_back(index);
        }
    }
    return stream;
}
