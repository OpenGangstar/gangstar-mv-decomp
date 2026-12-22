// Reconstructed from Miami retail assembly (MetroManager::MetroPath::updateVelocity).
// No WCH counterpart exists for this body.
// Partial Miami ABI view; offsets follow the retail loads and stores.

namespace glitch { namespace core {
template<class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T X;
    T Y;
    T Z;
};
} }

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x_, float y_) : x(x_), y(y_) {}
    float Normalize();
    void operator*=(float a)
    {
        x *= a;
        y *= a;
    }
    float x;
    float y;
};

struct b2Body {
    unsigned char unknown0[0x40];
    b2Vec2 m_linearVelocity;   // +0x40
    float m_angularVelocity;   // +0x48
};

class MetroCar {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual glitch::core::vector3d<float> getPosition() const; // +0x5c
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual b2Body* getBody() const;                           // +0x7c
};

class Path {
public:
    void getWaypoint(int index, glitch::core::vector3d<float>& out) const;
};

struct StopList {
    unsigned int* start;
    unsigned int* finish;
    unsigned int size() const { return finish - start; }
    const unsigned int& operator[](unsigned int n) const { return *(start + n); }
};

class MetroManager {
public:
    class MetroPath {
    public:
        void updateVelocity(const unsigned int& from, const unsigned int& to);

        MetroCar* car;             // +0x0
        Path* path;                // +0x4
        unsigned char unknown8[0xc - 0x8];
        float speed;               // +0xc
        unsigned char unknown10[0x28 - 0x10];
        StopList stops;            // +0x28
        unsigned char unknown30[0x34 - 0x30];
        int stopDuration;          // +0x34
        int stopCounter;           // +0x38
    };
};

void MetroManager::MetroPath::updateVelocity(const unsigned int& from, const unsigned int& to)
{
    glitch::core::vector3d<float> fromPoint(0.0f, 0.0f, 0.0f);
    glitch::core::vector3d<float> toPoint(0.0f, 0.0f, 0.0f);
    path->getWaypoint(from, fromPoint);
    path->getWaypoint(to, toPoint);
    b2Vec2 direction(toPoint.X - fromPoint.X, toPoint.Y - fromPoint.Y);
    direction.Normalize();

    float velocity = speed;
    bool nearStop = false;
    glitch::core::vector3d<float> stopPoint;
    for (unsigned int i = 0; i < stops.size(); ++i) {
        if (stops[i] == to) {
            stopPoint = toPoint;
            nearStop = true;
            break;
        }
        if (stops[i] == from) {
            stopPoint = fromPoint;
            nearStop = true;
            break;
        }
    }

    if (nearStop) {
        const glitch::core::vector3d<float> position = car->getPosition();
        const float distance = (stopPoint - position).getLengthSQ() / 4000000.0f;
        float factor;
        if (distance > 1.0f) {
            factor = 1.0f;
        } else if (distance < 0.1f) {
            factor = stopCounter < (stopDuration >> 2) ? 0.0f : 0.5f;
            ++stopCounter;
        } else {
            factor = distance;
        }
        velocity *= factor;
    } else {
        stopCounter = 0;
    }

    direction *= velocity * 0.01f;
    car->getBody()->m_linearVelocity = direction;
    car->getBody()->m_angularVelocity = 0.0f;
}
