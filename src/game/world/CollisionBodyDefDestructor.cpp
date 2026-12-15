// Reconstructed from Miami retail assembly.
// Miami CollisionBodyDef differs from the WCH class: it owns a GameAllocator
// vector of b2Body pointers at +0, a Box2DUserInfo at +28 and an object at
// +56 released through its first virtual slot. Names of the +56 type and
// slot are unknown.

void CustomFree(void* pointer, int hint);

class Box2DUserInfo {
public:
    ~Box2DUserInfo();
    static void Free(void* pointer);
};

struct b2Body {
    unsigned char unknown0[144];
    void* m_userData; // +144
};

class CollisionResource {
public:
    virtual void release(); // slot 0
};

// std::vector<b2Body*, GameAllocator<b2Body*> > storage view.
struct BodyVector {
    ~BodyVector()
    {
        if (first)
            CustomFree(first, 0);
    }
    unsigned int size() const { return last - first; }
    b2Body*& operator[](unsigned int index) { return first[index]; }
    b2Body** first; // +0
    b2Body** last;  // +4
    b2Body** limit; // +8
};

class CollisionBodyDef {
public:
    ~CollisionBodyDef();

private:
    BodyVector bodies;              // +0
    unsigned char unknown12[16];
    Box2DUserInfo* userInfo;        // +28
    unsigned char unknown32[24];
    CollisionResource* resource;    // +56
};

CollisionBodyDef::~CollisionBodyDef()
{
    if (userInfo) {
        userInfo->~Box2DUserInfo();
        userInfo = 0;
    }
    if (resource)
        resource->release();
    for (int i = 0; static_cast<unsigned int>(i) < bodies.size(); ++i) {
        if (bodies[i]) {
            Box2DUserInfo* info = static_cast<Box2DUserInfo*>(bodies[i]->m_userData);
            if (info) {
                info->~Box2DUserInfo();
                Box2DUserInfo::Free(info);
            }
            bodies[i]->m_userData = 0;
        }
    }
}
