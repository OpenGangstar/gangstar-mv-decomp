// Reconstructed from Miami retail assembly.
// Clears the hit mark on this segment and its batch-mesh twin; at night
// (day state 5) the owner is reactivated.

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

struct SegmentOwner {
    int unknown0;
    int segmentIndex; // +4
    char unknown8[24];
    bool active; // +32
};

struct SSegmentExt {
    void Restore();

    unsigned short unknown0;
    unsigned short flags; // +2
    char unknown4[16];
    SegmentOwner* owner; // +20
};

class DayTime {
public:
    static DayTime s_dayTime;

    char unknown0[36];
    int state; // +36
};

void SSegmentExt::Restore()
{
    flags &= ~16;
    int state = DayTime::s_dayTime.state;
    if (owner) {
        intrusive_ptr<BatchMesh> mesh = GS3DStuff::s_batchMesh;
        SSegmentExt* twin = *reinterpret_cast<SSegmentExt**>(
            mesh->segments + mesh->segmentStride * owner->segmentIndex + 44);
        twin->flags &= ~16;
        if (state == 5)
            owner->active = true;
    }
}
