// Character::correctCrash, Miami reconstruction from retail assembly.
// Reverses the crashed vehicle, steers it away from the crash point and
// clears the vehicle's crash-correction flag once it faces away from its
// target. Partial ABI views; virtual slots are placeholders by index.

extern "C" double sqrt(double);
extern "C" float acosf(float);

namespace glitch {
namespace core {

template<class T> inline const T& min_(const T& a, const T& b)
{
    return a < b ? a : b;
}

template<class T> inline const T& max_(const T& a, const T& b)
{
    return a < b ? b : a;
}

template<class T> inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}

template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    vector3d<T> operator-() const
    {
        return vector3d<T>(-X, -Y, -Z);
    }

    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }

    T getLengthSQ() const
    {
        return X * X + Y * Y + Z * Z;
    }

    T getLength() const
    {
        return (T)sqrt((double)(X * X + Y * Y + Z * Z));
    }

    T dotProduct(const vector3d<T>& other) const
    {
        return X * other.X + Y * other.Y + Z * other.Z;
    }

    void rotateXYBy(double degrees, const vector3d<T>& center);

    T X, Y, Z;
};

// GCC IPA-CP clone of rotateXYBy with the constant angle folded in.
void rotateXYByClone(vector3d<float>* self, const vector3d<float>& center)
    __asm__("_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_.clone.4");

}
}

typedef glitch::core::vector3d<float> vector3df;

class LevelObject {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual vector3df GetPosition() const;  // +92
    virtual void slot24(); virtual void slot25();
    virtual vector3df GetFront() const;     // +104
};

class Vehicle : public LevelObject {
public:
    virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31(); virtual void slot32(); virtual void slot33(); virtual void slot34();
    virtual void slot35(); virtual void slot36(); virtual void slot37(); virtual void slot38();
    virtual void slot39(); virtual void slot40(); virtual void slot41(); virtual void slot42();
    virtual void slot43(); virtual void slot44(); virtual void slot45(); virtual void slot46();
    virtual void slot47(); virtual void slot48(); virtual void slot49(); virtual void slot50();
    virtual void slot51(); virtual void slot52(); virtual void slot53(); virtual void slot54();
    virtual void slot55(); virtual void slot56(); virtual void slot57(); virtual void slot58();
    virtual void slot59(); virtual void slot60(); virtual void slot61(); virtual void slot62();
    virtual void slot63(); virtual void slot64(); virtual void slot65(); virtual void slot66();
    virtual void slot67();
    virtual void steer(int direction, float amount);   // +272

    void reverse(float speed);

    unsigned char unknown004[0x180 - 4];
    unsigned int flags;                     // +0x180
    unsigned char unknown184[0x198 - 0x184];
    vector3df front;                        // +0x198
};

class Character : public LevelObject {
public:
    void correctCrash();

    unsigned char unknown004[0x498 - 4];
    int crashSide;                          // +0x498
    unsigned char unknown49c[0x514 - 0x49c];
    vector3df crashPoint;                   // +0x514
    vector3df crashTarget;                  // +0x520
    unsigned char unknown52c[0x558 - 0x52c];
    Vehicle* vehicle;                       // +0x558
    unsigned char unknown55c[0x584 - 0x55c];
    unsigned int stateFlags;                // +0x584
};

void Character::correctCrash()
{
    vehicle->reverse((stateFlags & 4) ? 1.0f : 0.5f);

    vector3df position = vehicle->GetPosition();
    vector3df away = crashPoint - position;
    vector3df center;
    glitch::core::rotateXYByClone(&away, center);
    float side = away.dotProduct(vehicle->GetFront());

    vector3df toTarget = crashTarget - vehicle->GetPosition();
    float dot = toTarget.dotProduct(-vehicle->GetFront());
    double distanceSQ = toTarget.getLengthSQ();
    double distance = sqrt(distanceSQ);
    float cosine = dot / (-vehicle->GetFront().getLength() * (float)distance);
    float angle = acosf(glitch::core::clamp(cosine, -1.0f, 1.0f));
    if (distanceSQ < 0.1)
        angle = 0;

    bool reset;
    if (side > 0) {
        if (crashSide == 2) {
            crashSide = 1;
            reset = false;
        } else {
            reset = crashSide == 0;
        }
        vehicle->steer(0, 1.0f);
    } else {
        if (crashSide == 2) {
            crashSide = 0;
            reset = false;
        } else {
            reset = crashSide == 1;
        }
        vehicle->steer(1, 1.0f);
    }

    if (vehicle->front.dotProduct(GetFront()) < 0 || angle < 0.2f || reset)
        vehicle->flags &= ~0x80000u;
}
