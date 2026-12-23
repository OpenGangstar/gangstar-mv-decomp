// Reconstructed from Miami retail assembly.
// Retail builds the b2Body vector through GCC's local IPA clone of the
// STLport sized constructor (size argument folded away), then clears the
// remaining fields. Only the complete-object constructor exists in retail;
// the unit discards the base-object copy.

struct b2Body;

struct BodyVector;

void ConstructEmptyBodyVector(BodyVector* vector)
    __asm__("_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EEC1Ej.clone.11");

struct BodyVector {
    BodyVector()
    {
        ConstructEmptyBodyVector(this);
    }

    b2Body** first; // +0
    b2Body** last;  // +4
    b2Body** limit; // +8
};

class Box2DUserInfo;
class CollisionResource;

class CollisionBodyDef {
public:
    CollisionBodyDef();

private:
    BodyVector bodies;           // +0
    float unknown12;
    float unknown16;
    float unknown20;
    float unknown24;
    Box2DUserInfo* userInfo;     // +28
    float unknown32;
    float unknown36;
    float unknown40;
    float unknown44;
    float unknown48;
    bool enabled;                // +52
    bool unknown53;
    bool unknown54;
    bool unknown55;
    CollisionResource* resource; // +56
};

__attribute__((weak)) CollisionBodyDef::CollisionBodyDef()
{
    unknown16 = 0.0f;
    unknown20 = 0.0f;
    unknown12 = 0.0f;
    unknown24 = 0.0f;
    unknown32 = 0.0f;
    unknown36 = 0.0f;
    unknown40 = 0.0f;
    unknown44 = 0.0f;
    unknown48 = 0.0f;
    enabled = true;
    unknown53 = false;
    unknown54 = false;
    userInfo = 0;
    unknown55 = false;
    resource = 0;
}
