// Reconstructed from Miami retail assembly.
// The batch mesh is held by an intrusive pointer for the duration of the hit.

namespace glitch {
class IReferenceCounted {
public:
    void grab() const { ++ReferenceCounter; }
    bool drop() const;

private:
    void* vtable;
    mutable int ReferenceCounter; // +4
};
} // namespace glitch

struct SSegmentExt {
    void Hit();
};

class BatchMesh : public glitch::IReferenceCounted {
public:
    char* segments; // +8
    char unknown12[100];
    int segmentStride; // +112
};

template <class T> class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr& other) : p(other.p)
    {
        if (p)
            p->grab();
    }
    ~intrusive_ptr()
    {
        if (p)
            p->drop();
    }
    T* operator->() const { return p; }

private:
    T* p;
};

class GS3DStuff {
public:
    static intrusive_ptr<BatchMesh> s_batchMesh;
};

class DestructibleInfo {
public:
    void Hit();

private:
    char unknown0[40];
    int segmentIndex; // +40
};

void DestructibleInfo::Hit()
{
    intrusive_ptr<BatchMesh> mesh = GS3DStuff::s_batchMesh;
    (*reinterpret_cast<SSegmentExt**>(mesh->segments + mesh->segmentStride * segmentIndex + 44))
        ->Hit();
}
