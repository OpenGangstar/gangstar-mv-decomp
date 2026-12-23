// Reconstructed from Miami retail assembly (CameraManager.cpp).
// Free-look update: turns the look axis a quarter turn in the ground
// plane and feeds it to the active camera's position update. The camera
// target is then re-oriented when the active camera is the player camera.

extern "C" double sqrt(double value);
extern "C" int sprintf(char* buffer, const char* format, ...);

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator-(const vector3d& o) const { return vector3d(X - o.X, Y - o.Y, Z - o.Z); }
    vector3d& normalize();
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    T getDistanceFrom(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLength();
    }
    vector3d crossProduct(const vector3d& p) const
    {
        return vector3d(Y * p.Z - Z * p.Y, Z * p.X - X * p.Z, X * p.Y - Y * p.X);
    }
    void rotateXYBy(double degrees, const vector3d& center = vector3d())
    {
        degrees *= 3.1415926535897932384626433832795 / 180.0;
        T cs = (T)__builtin_cos(degrees);
        T sn = (T)__builtin_sin(degrees);
        X -= center.X;
        Y -= center.Y;
        T x = X * cs - Y * sn;
        T y = X * sn + Y * cs;
        X = x;
        Y = y;
        X += center.X;
        Y += center.Y;
    }

    T X;
    T Y;
    T Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class Character {
public:
    virtual void v000();
    virtual void v004();
    virtual void v008();
    virtual void v00c();
    virtual void v010();
    virtual void v014();
    virtual void v018();
    virtual void v01c();
    virtual void v020();
    virtual void v024();
    virtual void v028();
    virtual void v02c();
    virtual void v030();
    virtual void v034();
    virtual void v038();
    virtual void v03c();
    virtual void v040();
    virtual void v044();
    virtual void v048();
    virtual void v04c();
    virtual void v050();
    virtual void v054();
    virtual void v058();
    virtual vector3df getPosition() const;          // +0x5c
    virtual void v060();
    virtual void v064();
    virtual void v068();
    virtual void v06c();
    virtual void v070();
    virtual void v074();
    virtual void v078();
    virtual void v07c();
    virtual void v080();
    virtual void v084();
    virtual void v088();
    virtual void v08c();
    virtual void v090();
    virtual void v094();
    virtual void v098();
    virtual void v09c();
    virtual void v0a0();
    virtual void v0a4();
    virtual void v0a8();
    virtual void v0ac();
    virtual void v0b0();
    virtual void v0b4();
    virtual void v0b8();
    virtual void v0bc();
    virtual void v0c0();
    virtual void v0c4();
    virtual void v0c8();
    virtual void v0cc();
    virtual void v0d0();
    virtual void v0d4();
    virtual void v0d8();
    virtual void v0dc();
    virtual void v0e0();
    virtual void v0e4();
    virtual void v0e8();
    virtual void v0ec();
    virtual void v0f0();
    virtual void v0f4();
    virtual void v0f8();
    virtual void v0fc();
    virtual void v100();
    virtual void v104();
    virtual void v108();
    virtual void v10c();
    virtual void v110();
    virtual void v114();
    virtual void v118();
    virtual void v11c();
    virtual void v120();
    virtual void v124();
    virtual void setFacing(const vector3df& facing);  // +0x128
};

class Camera {
public:
    virtual bool isOnWater() const;
    virtual void init(Character*, int) = 0;
    virtual void update(float) = 0;
    virtual void enter();
    virtual void exit();
    virtual vector3df getFacing() const;
    virtual void updateAngles(int, int);
    virtual void updatePosition(float, const vector3df&, float, vector3df&, vector3df&, float, float);

    const vector3df& getPosition() const;
    const vector3df& getLookAt() const;

    Character* target;
};

class CHudManager {
public:
    unsigned char unknown0[144];
    unsigned char* controls;    // +0x90

    static CHudManager* s_hudManager;
};

class CameraManager {
public:
    void updateFreeLook(int deltaTime);

    unsigned char unknown0[8];
    Camera* current;            // +0x08
    Camera* playerCamera;       // +0x0c
    unsigned char unknown10[16];
    Camera* debugCamera;        // +0x20
    bool freeLook;              // +0x24
};

void CameraManager::updateFreeLook(int deltaTime)
{
    if (current != debugCamera) {
        CHudManager* hud = CHudManager::s_hudManager;
        if (hud->controls[90] || freeLook) {
            vector3df up(0.0f, 0.0f, 1.0f);
            vector3df axis = current->getLookAt() - current->getPosition();
            char* text = new char[100];
            sprintf(text, "vaxis.x--%d::vaxis.y--%d::vaxis.z--%d", axis.X, axis.Y, axis.Z);
            delete text;
            axis.Z = 0.0f;
            axis.normalize();
            axis.rotateXYBy(90.0);
            axis.normalize();

            vector3df targetPosition(0.0f, 0.0f, 0.0f);
            if (current->target)
                targetPosition = current->target->getPosition();

            float speed;
            if (hud->controls[90] || !freeLook)
                speed = (float)deltaTime * 0.001f;
            else
                speed = 0.0f;
            current->updatePosition(speed, targetPosition,
                                    current->getPosition().getDistanceFrom(targetPosition),
                                    up, axis, 80.0f, 45.0f);

            if (current == playerCamera) {
                Character* target = current->target;
                if (target)
                    target->setFacing(up.crossProduct(current->getFacing()));
            }
            freeLook = false;
        }
    }
}
