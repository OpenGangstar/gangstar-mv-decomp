// SCustomBatchCompileCallback::CreateStaticBodies (0x295130), near miss.
// Relative to src/game/rendering/GS3DStuff.cpp at commit 51696fd1. The first part lists the
// class-view additions, each near the line named above it; the function follows. This is a
// reference, not a compilable unit.

// near line 48: void appDebugLog(const char* tag, const char* message);
double sin(double);
double cos(double);

// near line 97: };
template <class T, class U>
inline intrusive_ptr<T> static_pointer_cast(const intrusive_ptr<U>& pointer)
{
    return intrusive_ptr<T>(static_cast<T*>(pointer.get()));
}

// near line 145: vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

// near line 161: vector3d<T>& normalize();
    T getLength() const;

// near line 172: };
const float DEGTORAD = 0.017453292519943295f;
template <class T>
class CMatrix4 {
public:
    vector3d<T> getRotationDegrees() const;
    void rotateVect(vector3d<T>& out, const vector3d<T>& in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10];
    }
    T M[16];
};
class quaternion {
public:
    quaternion(float x, float y, float z) { set(x, y, z); }
    // Irrlicht's Euler conversion.
    void set(float x, float y, float z)
    {
        double angle;

        angle = x * 0.5;
        const double sr = sin(angle);
        const double cr = cos(angle);

        angle = y * 0.5;
        const double sp = sin(angle);
        const double cp = cos(angle);

        angle = z * 0.5;
        const double sy = sin(angle);
        const double cy = cos(angle);

        const double cpcy = cp * cy;
        const double spcy = sp * cy;
        const double cpsy = cp * sy;
        const double spsy = sp * sy;

        X = static_cast<float>(sr * cpcy - cr * spsy);
        Y = static_cast<float>(cr * spcy + sr * cpsy);
        Z = static_cast<float>(cr * cpsy - sr * spcy);
        W = static_cast<float>(cr * cpcy + sr * spsy);

        normalize();
    }
    quaternion& normalize();
    vector3d<float> operator*(const vector3d<float>& v) const;
    float X, Y, Z, W;
};

// near line 268: virtual void slot10(); virtual void slot11();
// replaces: virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
// replaces: virtual void slot16(); virtual void slot17();
    virtual void slot12();
    virtual const core::aabbox3d<float>& getTransformedBoundingBox() const;   // slot 13 (+52)
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;   // slot 14 (+56)
    virtual void slot15(); virtual void slot16(); virtual void slot17();

// near line 281: virtual void slot39();
// replaces: virtual const core::vector3d<float>& getAbsolutePosition() const;  // slot 40 (+160)
    virtual const core::vector3d<float>& getPosition() const;  // slot 40 (+160)

// near line 289: virtual void setAutomaticCulling(int state);          // slot 53 (+212)
    core::vector3d<float> getAbsolutePosition() const;

// near line 324: }  // namespace collada
namespace video {
class IBuffer : public IReferenceCounted {
public:
    unsigned char unknown8[4];
    unsigned char* data;              // +0x0c
};
struct SVertexStream {
    IBuffer* buffer;                  // +0
    unsigned int offset;              // +4
    unsigned char unknown8[6];
    unsigned short stride;            // +0x0e
};
class CVertexStreams {
public:
    unsigned int getVertexCount() const { return vertexCount; }
    mutable int ReferenceCounter;     // +0
    unsigned int unknown4;
    unsigned int vertexCount;         // +8
    unsigned int unknownC;
    SVertexStream* streamsEnd;        // +0x10; the streams follow, the position stream first
    const SVertexStream* getPositionStream() const
    {
        return reinterpret_cast<const SVertexStream*>(this + 1);
    }
};
inline void intrusive_ptr_add_ref(const CVertexStreams* streams) { ++streams->ReferenceCounter; }
void intrusive_ptr_release(const CVertexStreams* streams);
}  // namespace video
}  // namespace glitch

// Out of line in retail: called, never inlined.
namespace boost {
template <> intrusive_ptr<const glitch::video::CVertexStreams>::~intrusive_ptr();
}  // namespace boost

namespace glitch {
class IMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<const video::CVertexStreams> getVertexStreams() const { return vertexStreams; }
    unsigned int getVertexCount() const { return getVertexStreams()->getVertexCount(); }
    boost::intrusive_ptr<const video::CVertexStreams> vertexStreams;   // +8
};
class CMeshBuffer : public IMeshBuffer {
public:
    video::IBuffer* indexBuffer;      // +0x0c
    unsigned int indexOffset;         // +0x10
};

// near line 329: virtual unsigned int getMeshBufferCount() const = 0;
// replaces: virtual void* getMeshBuffer(unsigned int index) const = 0;
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(unsigned int index) const = 0;

// near line 349: virtual unsigned int getMeshBufferCount() const;
// replaces: virtual void* getMeshBuffer(unsigned int index) const;
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(unsigned int index) const;

// near line 1234: 
// Reproduces the retail clone of std::vector<b2Body*, GameAllocator<b2Body*> >::vector(0):
// clear the list, then point it at a zero-byte allocation.
struct BodyVector;
static __attribute__((noinline)) BodyVector* constructEmptyBodyVector(BodyVector* vector);

    BodyVector() { constructEmptyBodyVector(this); }

// near line 1248: 
static BodyVector* constructEmptyBodyVector(BodyVector* vector)
{
    vector->first = 0;
    vector->last = 0;
    vector->limit = 0;
    b2Body** storage = static_cast<b2Body**>(CustomAlloc(0));
    vector->first = storage;
    vector->last = storage;
    vector->limit = storage;
    return vector;
}


// near line 1251: struct CollisionBodyDef {
    CollisionBodyDef() : shape(0) {}

// near line 2519: using namespace glitch;
// replaces: core::vector3d<float> position = skyNode->getAbsolutePosition();
    core::vector3d<float> position = skyNode->getPosition();

// --------------------------------------------------------------------------

CollisionBodyDef* CreateStaticBodies(glitch::scene::ISceneNode* node, void* data);

// Builds the body definition of a collision helper node: a four-vertex plane whose name
// marks it as a circle, or whose corners become a box polygon. Returns 0 for any other mesh.
// The functions that hold strings stand before loadPerformanceProfile, because GCC emits
// them, and so the string pool, in reverse source order.
CollisionBodyDef* SCustomBatchCompileCallback::CreateStaticBodies(glitch::scene::ISceneNode* node,
                                                                  void* data)
{
    using namespace glitch;
    node->updateAbsolutePosition(false);
    node->setVisible(false);
    CollisionBodyDef* body = 0;
    // A signed count: the loops below compare it with an unsigned index.
    const int count = reinterpret_cast<collada::CMeshSceneNode*>(node)
                          ->getMesh()->getMeshBuffer(0)->getVertexCount();
    if (count == 4) {
        core::vector3d<float> position = node->getAbsolutePosition();
        core::vector3d<float> rotation = node->getAbsoluteTransformation().getRotationDegrees();
        const float x = position.X / 100.0f;
        const float y = position.Y / 100.0f;
        const float angle = rotation.Z * core::DEGTORAD;

        node->updateAbsolutePosition(false);
        boost::intrusive_ptr<scene::IMesh> mesh =
            reinterpret_cast<collada::CMeshSceneNode*>(node)->getMesh();
        boost::intrusive_ptr<scene::CMeshBuffer> buffer =
            boost::static_pointer_cast<scene::CMeshBuffer>(mesh->getMeshBuffer(0));
        const unsigned short* indices = reinterpret_cast<const unsigned short*>(
            buffer->indexBuffer->data + buffer->indexOffset);
        const video::SVertexStream* stream = buffer->vertexStreams->getPositionStream();
        const unsigned char* positions = stream->buffer->data + stream->offset;

        core::vector3d<float> corner;
        core::vector3d<float> corners[4];

        const core::aabbox3d<float>& box = node->getTransformedBoundingBox();
        const float bottom = box.MinEdge.Z;
        const float top = box.MaxEdge.Z;
        Box2DUserInfo* info = new (Box2DUserInfo::Alloc())
            Box2DUserInfo(0, bottom, top, 0.0f, 0.0f, false, data, 0.0f, 0.0f);
        body = new (gs3dStuffSource, 4431, 0) CollisionBodyDef();
        body->bodyDef.angle = angle;
        body->bodyDef.position.y = y;
        body->bodyDef.position.x = x;
        body->bodyDef.userData = info;

        // Attempt 4 had the two strstr calls joined by || in the condition.
        const char* circleName = strstr(node->getName(), "Circle");
        if (!circleName)
            circleName = strstr(node->getName(), "circle");
        if (circleName) {
            b2CircleDef* circle = new (gs3dStuffSource, 4439, 1) b2CircleDef();
            core::vector3d<float> rim(*reinterpret_cast<const core::vector3d<float>*>(positions));
            rim.Z = 0.0f;
            circle->radius = rim.getLength() / 100.0f;
            body->shape = circle;
        } else {
            b2PolygonDef* polygon = new (gs3dStuffSource, 4443, 1) b2PolygonDef();
            for (unsigned int i = 0; i < static_cast<unsigned int>(count); ++i)
                node->getAbsoluteTransformation().rotateVect(
                    corners[i], *reinterpret_cast<const core::vector3d<float>*>(
                                    positions + (i % count) * stream->stride));
            core::quaternion turn(0.0f, 0.0f, rotation.Z * core::DEGTORAD);
            const bool swapped = indices[3] != 0 && indices[4] != 0 && indices[5] != 0;
            if (!swapped) {
                for (unsigned int i = 0; i < static_cast<unsigned int>(count); ++i) {
                    corner = corners[i % count];
                    polygon->vertices[i].x = (turn * corner).X / 100.0f;
                    polygon->vertices[i].y = (turn * corner).Y / 100.0f;
                }
            } else {
                // The last two corners come in the opposite order.
                for (unsigned int i = 0; i < static_cast<unsigned int>(count); ++i) {
                    if (i % count == 2)
                        corner = corners[3];
                    else if (i % count == 3)
                        corner = corners[2];
                    else
                        corner = corners[i % count];
                    polygon->vertices[i].x = (turn * corner).X / 100.0f;
                    polygon->vertices[i].y = (turn * corner).Y / 100.0f;
                }
            }
            polygon->vertexCount = count;
            polygon->density = 1.0f;
            polygon->restitution = 0.0f;
            polygon->filter.categoryBits = 0x0001;
            polygon->filter.maskBits = 0xFFFF;
            body->shape = polygon;
        }
    }
    return body;
}
