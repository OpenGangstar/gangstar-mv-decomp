// CameraManager.cpp: one source for the retail translation unit CameraManager.cpp (STT_FILE
// #14490, retail path Game/Camera/CameraManager.cpp), verified in got-tools-v3.7 per-TU mode
// (miami_tu_v1). It merges the former per-function units CameraManagerQueries.cpp ...
// CameraManagerDtor.cpp and the pool units CameraManagerClean.cpp ... CameraManagerDebug.cpp
// on one class view. Functions appear in retail address order.
// CameraManager::update (formerly CameraManagerUpdate.cpp, profile miami_camera_manager_update_v1)
// and AnimatableType<vector3d<float> >::update (formerly AnimatableVectorUpdate.cpp; retail WEAK,
// emitted here for update) are absorbed.
//
// Reconstructed from Miami retail assembly. Names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984 (src/game/core/CameraManager.cpp) where an
// operation matches; the WCH MIT notice is retained at src/game/world/WCH-LICENSE.txt.
// Offsets are those of the retail loads and stores; no complete object size is claimed except
// the camera allocation sizes passed to operator new.

// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 vector3d.h: partial three-component value interface only.
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be clearly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
void operator delete(void*) throw();

extern "C" double sqrt(double value);
extern "C" double cos(double value);
extern "C" double sin(double value);
extern "C" int sprintf(char* buffer, const char* format, ...);

inline void* operator new(unsigned int size, const char* file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

// Altered partial vector interface: Miami namespace and consumed operations only.
namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(const T v) const { return vector3d(X * v, Y * v, Z * v); }
    vector3d& normalize();
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    T getDistanceFrom(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLength();
    }
    vector3d crossProduct(const vector3d& other) const
    {
        return vector3d(-other.Y * Z + other.Z * Y,
                        -other.Z * X + Z * other.X,
                        Y * -other.X + other.Y * X);
    }
    void rotateXYBy(double degrees, const vector3d& center = vector3d(0, 0, 0))
    {
        degrees *= 3.14159265358979323846 / 180.0;
        const T cs = (T)cos(degrees);
        const T sn = (T)sin(degrees);
        X -= center.X;
        Y -= center.Y;
        set((T)(X * cs - Y * sn), (T)(X * sn + Y * cs), Z);
        X += center.X;
        Y += center.Y;
    }
    vector3d& set(const T x, const T y, const T z) { X = x; Y = y; Z = z; return *this; }

    T X, Y, Z;
};

class quaternion {
public:
    quaternion() : X(0), Y(0), Z(0), W(1) {}
    quaternion& fromAngleAxis(float angle, const vector3d<float>& axis);
    vector3d<float> operator*(const vector3d<float>& vector) const;

    float X, Y, Z, W;
};
}  // namespace core

namespace video {
class IVideoDriver;
class SColor {
public:
    SColor(unsigned char r, unsigned char g, unsigned char b, unsigned char a)
    {
        color[0] = r;
        color[1] = g;
        color[2] = b;
        color[3] = a;
    }
    unsigned char color[4];
};
}  // namespace video
}  // namespace glitch

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

typedef glitch::core::vector3d<float> vector3df;

// Partial glitch camera scene node: the consumed slots at their retail offsets.
class ICameraSceneNode {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
    virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37(); virtual void v38(); virtual void v39();
    virtual const vector3df& getAbsolutePosition() const;   // +0xa0
    virtual void setPosition(const vector3df& position);    // +0xa4
    virtual void v42(); virtual void v43(); virtual void v44();
    virtual void v45();
    virtual void updateAbsolutePosition(bool);              // +0xb8
    virtual void v47(); virtual void v48();
    virtual void v49(); virtual void v50(); virtual void v51(); virtual void v52();
    virtual void v53(); virtual void v54(); virtual void v55(); virtual void v56();
    virtual void v57(); virtual void v58(); virtual void v59(); virtual void v60();
    virtual void v61(); virtual void v62(); virtual void v63(); virtual void v64();
    virtual void setTarget(const vector3df& target);        // +0x104
    virtual const vector3df& getTarget() const;             // +0x108
    virtual void v67(); virtual void v68();
    virtual void setUpVector(const vector3df& up);          // +0x114
    virtual void v70(); virtual void v71(); virtual void v72(); virtual void v73();
    virtual float getFOV() const;                           // +0x128
    virtual void v75();
    virtual void setNearValue(float value);                 // +0x130
    virtual void setFarValue(float value);                  // +0x134
    virtual void v78();
    virtual void setFOV(float fov);                         // +0x13c
};

class ISceneManager {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
    virtual void v24(); virtual void v25(); virtual void v26();
    virtual void addCameraSceneNode(const char* name, void* parent);   // +0x6c

    void* rootNode;                     // +0x04
    unsigned char unknown8[0xdc];
    ICameraSceneNode* activeCamera;     // +0xe4
};

struct GlitchDevice {
    unsigned char unknown0[28];
    ISceneManager* sceneManager;        // +0x1c
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    GlitchDevice* device;               // +0x179bc
};

class GS3DStuff {
public:
    static void draw3DLineBuffered(const vector3df& start, const vector3df& end,
                                   glitch::video::SColor color);
};

class LevelObject {
public:
    virtual void l0();
    virtual void l1();
    virtual void l2();
    virtual void l3();
    virtual void l4();
    virtual void l5();
    virtual void l6();
    virtual void l7();
    virtual void l8();
    virtual void l9();
    virtual void l10();
    virtual void l11();
    virtual void l12();
    virtual void l13();
    virtual void l14();
    virtual void l15();
    virtual void l16();
    virtual void l17();
    virtual void l18();
    virtual void l19();
    virtual void l20();
    virtual void l21();
    virtual void l22();
    virtual vector3df getPosition() const;            // +0x5c
    virtual void l24();
    virtual void l25();
    virtual void l26();
    virtual void l27();
    virtual void l28();
    virtual void l29();
    virtual void l30();
    virtual void l31();
    virtual void l32();
    virtual void l33();
    virtual void l34();
    virtual void l35();
    virtual void l36();
    virtual void l37();
    virtual void l38();
    virtual void l39();
    virtual void l40();
    virtual void l41();
    virtual void l42();
    virtual void l43();
    virtual void l44();
    virtual void l45();
    virtual void l46();
    virtual void l47();
    virtual void l48();
    virtual void l49();
    virtual void l50();
    virtual void l51();
    virtual void l52();
    virtual void l53();
    virtual void l54();
    virtual void l55();
    virtual void l56();
    virtual void l57();
    virtual void l58();
    virtual void l59();
    virtual void l60();
    virtual void l61();
    virtual void l62();
    virtual void l63();
    virtual void l64();
    virtual void l65();
    virtual void l66();
    virtual void l67();
    virtual void l68();
    virtual void l69();
    virtual void l70();
    virtual void l71();
    virtual void l72();
    virtual void l73();
    virtual void setFacing(const vector3df& facing);  // +0x128

    unsigned char unknown4[32];
    unsigned char typeIndex;            // +0x24
    static signed char s_type[];
};

class Character : public LevelObject {
public:
    bool isInAVehicle() const;
};

enum {
    LEVEL_OBJECT_TYPE_CHARACTER = 11
};

class IMeshNode {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17();
    virtual void setVisible(bool visible);   // +0x48
};

class PlayerBase {
public:
    virtual void base00();
};

class IPositioned {
public:
    virtual void p0(); virtual void p1(); virtual void p2(); virtual void p3();
    virtual void p4(); virtual void p5(); virtual void p6(); virtual void p7();
    virtual void p8(); virtual void p9(); virtual void p10(); virtual void p11();
    virtual void p12(); virtual void p13(); virtual void p14(); virtual void p15();
    virtual void p16(); virtual void p17(); virtual void p18(); virtual void p19();
    virtual void p20(); virtual void p21(); virtual void p22();
    virtual vector3df getPosition() const;   // +0x5c
    unsigned char unknown4[12];
};

class Player : public PlayerBase, public IPositioned {
public:
    IMeshNode* mesh;                    // +0x14
    static Player* s_player;
};

class Explosion {
public:
    static vector3df updateShakeFx(int milliseconds);
};

class HudScreen {
public:
    void resetTouch();

    unsigned char unknown0[90];
    bool freeLookPressed;               // +0x5a
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    unsigned char unknown0[0x90];
    HudScreen* screen;                  // +0x90
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void setListenerPos(const vector3df& position, const vector3df& direction, const vector3df& up);
};

class Camera {
public:
    virtual bool isOnWater() const;
    virtual void init(LevelObject*, int) = 0;
    virtual void update(float) = 0;
    virtual void enter();
    virtual void exit();
    virtual vector3df getFacing() const;
    virtual void updateAngles(int, int);
    virtual void updatePosition(float, const vector3df&, float, vector3df&, vector3df&, float, float);
    virtual void debug(glitch::video::IVideoDriver*) = 0;
    virtual void zoom(float amount);    // +0x24
    virtual void goToSide(bool left);   // +0x28

    static void clean();
    const vector3df& getPosition() const;
    const vector3df& getLookAt() const;
    float getHeight(vector3df pos) const;

    LevelObject* target;    // +0x04
    vector3df position;     // +0x08
    vector3df lookAt;       // +0x14
    bool entered;           // +0x20
};

// Allocation sizes from the constructor: Follow 60, Vehicle 92, Flying 132, FPS and Debug 72.
class FollowCamera : public Camera {
public:
    virtual void init(LevelObject*, int);
    virtual void update(float);
    virtual void debug(glitch::video::IVideoDriver*);
    FollowCamera(Character* target);
    ~FollowCamera();
    void goBehind(LevelObject* object);
    unsigned char unknown36[24];
};

class VehicleCamera : public Camera {
public:
    virtual void init(LevelObject*, int);
    virtual void update(float);
    virtual void debug(glitch::video::IVideoDriver*);
    VehicleCamera(LevelObject* target);
    ~VehicleCamera();
    unsigned char unknown36[56];
};

class FlyingCamera : public Camera {
public:
    virtual void init(LevelObject*, int);
    virtual void update(float);
    virtual void debug(glitch::video::IVideoDriver*);
    FlyingCamera(LevelObject* target);
    ~FlyingCamera();
    unsigned char unknown36[96];
};

class FPSCamera : public Camera {
public:
    virtual void init(LevelObject*, int);
    virtual void update(float);
    virtual void debug(glitch::video::IVideoDriver*);
    FPSCamera();
    ~FPSCamera();
    unsigned char unknown36[36];
};

class DebugCamera : public Camera {
public:
    virtual void init(LevelObject*, int);
    virtual void update(float);
    virtual void debug(glitch::video::IVideoDriver*);
    DebugCamera();
    ~DebugCamera();
    unsigned char unknown36[36];
};

template <class T>
class AnimatableType {
public:
    void update(float elapsed);   // retail WEAK: implicit instantiation, emitted for update(int)
    void begin(const T& from, T to, float time)
    {
        start = from;
        current = from;
        end = to;
        progress = 0.0f;
        interpolationMode = 1;
        duration = time;
        interpolate = true;
    }

    T start;                                // +0
    T end;                                  // +12
    T current;                              // +24
    float progress;                         // +36
    int interpolationMode;                  // +40
    bool interpolate;                       // +44
    float duration;                         // +48
};

// Miami AnimatableType<T>::update. WCH reference: games/gangstar-wch/src/game/core/CameraManager.cpp
// (AnimatableType::Update). Miami adds mode 4, which repeats mode 1.
template <class T>
void AnimatableType<T>::update(float elapsed)
{
    switch (interpolationMode) {
    case 1:
    case 4:
        if (duration > 0.0f)
            progress += elapsed / duration;
        if (progress > 1.0f || duration == 0.0f)
            progress = 1.0f;
        break;
    case 2:
        if (duration > 0.0f)
            progress += elapsed / duration;
        if (progress > 1.0f || duration == 0.0f)
            progress = 0.0f;
        break;
    case 3:
        if (interpolate) {
            if (duration > 0.0f)
                progress += elapsed / duration;
            if (progress > 1.0f || duration == 0.0f) {
                interpolate = false;
                progress = 1.0f;
            }
        } else {
            if (duration > 0.0f)
                progress -= elapsed / duration;
            if (progress < 0.0f || duration == 0.0f) {
                interpolate = true;
                progress = 0.0f;
            }
        }
        break;
    default:
        return;
    }
    current = start + (end - start) * progress;
}

class CameraManager {
public:
    CameraManager(float nearValue, float farValue, float fov, LevelObject* target);
    ~CameraManager();

    static CameraManager* getInstance();
    static void clean();

    void setTarget(LevelObject* target);
    LevelObject* getTarget() const;
    void enterMode(int newMode, LevelObject* target, float transition, int flags);
    void setFOV(float degrees);
    float getFOV() const;
    void zoom(float amount);
    bool isActiveCamera(int type) const;
    bool hasEntered() const;
    void startPositionTransition(vector3df position, float duration);
    void startLookAtTransition(vector3df lookAt, float duration);
    void debug(glitch::video::IVideoDriver* driver);
    const vector3df& getPosition() const;
    void goToSide(bool left);
    const vector3df& getLookAt() const;
    void goBehind(LevelObject* object);
    void updateUpVector(float angle);
    void updateFreeLook(int milliseconds);
    void update(int milliseconds);

    static CameraManager* s_instance;

private:
    template <typename T> friend struct FreeLookOptions;

    ICameraSceneNode* sceneCamera;      // +0x00
    int unknown4;                       // +0x04
    Camera* currentCamera;              // +0x08
    FollowCamera* followCamera;         // +0x0c
    VehicleCamera* vehicleCamera;       // +0x10
    FlyingCamera* flyingCamera;         // +0x14
    FPSCamera* fpsCamera;               // +0x18
    DebugCamera* debugCamera;           // +0x1c
    Camera* camera3;                    // +0x20
    bool freeLook;                      // +0x24
    bool behind;                        // +0x25: set by goBehind, cleared by goToSide
    bool unknown26;                     // +0x26
    AnimatableType<vector3df> positionTransition;   // +0x28
    AnimatableType<vector3df> lookAtTransition;     // +0x5c
};

static const char cameraManagerFile[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\Camera\\CameraManager.cpp";
static const char cameraNodeName[] = "camera";

static const float PI = 3.14159265359f;
static const float DEGTORAD = PI / 180.0f;
static const float RADTODEG = 180.0f / PI;

static inline float toSeconds(int milliseconds)
{
    return milliseconds * 0.001f;
}

static inline bool IsLongPlayerTransition(LevelObject* player, const vector3df& from,
                                          const vector3df& to)
{
    float dx = from.X - to.X;
    float dy = from.Y - to.Y;
    return dx * dx + dy * dy > 3000.0f && player
        && LevelObject::s_type[player->typeIndex] == LEVEL_OBJECT_TYPE_CHARACTER
        && !static_cast<Character*>(player)->isInAVehicle();
}

void CameraManager::setTarget(LevelObject* target)
{
    if (currentCamera)
        currentCamera->target = target;
}

LevelObject* CameraManager::getTarget() const
{
    return currentCamera ? currentCamera->target : 0;
}

void CameraManager::setFOV(float degrees)
{
    sceneCamera->setFOV(degrees * DEGTORAD);
}

float CameraManager::getFOV() const
{
    return sceneCamera->getFOV() * RADTODEG;
}

void CameraManager::zoom(float amount)
{
    if (currentCamera)
        currentCamera->zoom(amount);
}

bool CameraManager::isActiveCamera(int type) const
{
    switch (type) {
    case 0:
        return currentCamera == followCamera;
    case 4:
        return currentCamera == fpsCamera;
    case 5:
        return currentCamera == debugCamera;
    case 1:
        return currentCamera == vehicleCamera;
    case 2:
        return currentCamera == flyingCamera;
    case 3:
        return currentCamera == camera3;
    }
    return false;
}

bool CameraManager::hasEntered() const
{
    return currentCamera->entered;
}

void CameraManager::startPositionTransition(vector3df target, float duration)
{
    vector3df current = sceneCamera->getAbsolutePosition();
    LevelObject* player = currentCamera->target;
    float time = 0.0f;
    if (IsLongPlayerTransition(player, current, target))
        time = duration;
    vector3df destination = target;
    positionTransition.start = current;
    positionTransition.current = current;
    positionTransition.end = destination;
    positionTransition.progress = 0.0f;
    positionTransition.interpolationMode = 4;
    positionTransition.duration = time;
    positionTransition.interpolate = true;
}

void CameraManager::startLookAtTransition(vector3df target, float duration)
{
    vector3df current = sceneCamera->getTarget();
    LevelObject* player = currentCamera->target;
    float time = 0.0f;
    if (IsLongPlayerTransition(player, current, target))
        time = duration;
    vector3df destination = target;
    lookAtTransition.start = current;
    lookAtTransition.current = current;
    lookAtTransition.end = destination;
    lookAtTransition.progress = 0.0f;
    lookAtTransition.interpolationMode = 4;
    lookAtTransition.duration = time;
    lookAtTransition.interpolate = true;
}

// Debug overlay: hides the player's mesh and draws the camera heading (green) and an up
// marker (red) above the player.
void CameraManager::debug(glitch::video::IVideoDriver* driver)
{
    Player::s_player->mesh->setVisible(false);
    vector3df playerPosition = Player::s_player->getPosition();
    sceneCamera->getAbsolutePosition();
    vector3df heading = sceneCamera->getTarget() - sceneCamera->getAbsolutePosition();
    heading.Z = 0.0f;
    heading.normalize();
    vector3df start(playerPosition.X, playerPosition.Y, playerPosition.Z + 200.0f);
    GS3DStuff::draw3DLineBuffered(start, start + heading * 100.0f,
                                  glitch::video::SColor(0, 255, 0, 255));
    GS3DStuff::draw3DLineBuffered(start, start + vector3df(0.0f, 0.0f, 100.0f),
                                  glitch::video::SColor(255, 0, 0, 255));
}

const vector3df& CameraManager::getPosition() const
{
    if (currentCamera)
        return currentCamera->getPosition();
    return sceneCamera->getAbsolutePosition();
}

void CameraManager::goToSide(bool left)
{
    const vector3df position = currentCamera->getPosition();
    const vector3df lookAt = currentCamera->getLookAt();
    currentCamera->goToSide(left);
    positionTransition.begin(position, currentCamera->getPosition(), 0.3f);
    lookAtTransition.begin(lookAt, currentCamera->getLookAt(), 0.3f);
    behind = false;
    currentCamera->enter();
}

const vector3df& CameraManager::getLookAt() const
{
    return currentCamera->getLookAt();
}

void CameraManager::goBehind(LevelObject* object)
{
    const vector3df position = followCamera->getPosition();
    const vector3df lookAt = followCamera->getLookAt();
    followCamera->goBehind(object);
    positionTransition.begin(position, followCamera->getPosition(), 0.3f);
    lookAtTransition.begin(lookAt, followCamera->getLookAt(), 0.3f);
    behind = true;
}

// Switches to camera mode 0..5 and initialises the new camera. With an old camera and a
// non-negative transition time the view blends from the old camera to the new one; otherwise the
// scene camera snaps to the new view.
void CameraManager::enterMode(int newMode, LevelObject* target, float transition, int flags)
{
    CHudManager::s_hudManager->screen->resetTouch();
    freeLook = false;
    unknown4 = newMode;

    vector3df position(0.0f, 0.0f, 0.0f);
    vector3df lookAt(0.0f, 0.0f, 0.0f);
    bool hadCamera = false;
    if (currentCamera) {
        position = currentCamera->getPosition();
        lookAt = currentCamera->getLookAt();
        currentCamera->exit();
        hadCamera = true;
    }
    switch (unknown4) {
    case 0: currentCamera = followCamera; break;
    case 1: currentCamera = vehicleCamera; break;
    case 2: currentCamera = flyingCamera; break;
    case 3: currentCamera = camera3; break;
    case 4: currentCamera = fpsCamera; break;
    case 5: currentCamera = debugCamera; break;
    }
    currentCamera->init(target, flags);
    if (hadCamera && transition >= 0.0f) {
        positionTransition.begin(position, currentCamera->getPosition(), transition);
        lookAtTransition.begin(lookAt, currentCamera->getLookAt(), transition);
        behind = true;
    } else {
        sceneCamera->setPosition(currentCamera->getPosition());
        sceneCamera->setTarget(currentCamera->getLookAt());
        const vector3df newPosition = currentCamera->getPosition();
        positionTransition.begin(newPosition, currentCamera->getPosition(), transition);
        const vector3df newLookAt = currentCamera->getLookAt();
        lookAtTransition.begin(newLookAt, currentCamera->getLookAt(), transition);
        currentCamera->enter();
    }
}

void CameraManager::updateUpVector(float angle)
{
    const vector3df& lookAt = getLookAt();
    vector3df direction = lookAt - getPosition();
    direction.normalize();
    glitch::core::quaternion rotation;
    rotation.fromAngleAxis(angle, direction);
    sceneCamera->setUpVector(rotation * vector3df(0.0f, 0.0f, 1.0f));
}

// Miami's CameraManager owns its five camera objects and deletes them in slot order. The
// camera destructors are called directly (no virtual delete).
CameraManager::~CameraManager()
{
    delete followCamera;
    delete vehicleCamera;
    delete flyingCamera;
    delete fpsCamera;
    delete debugCamera;
}

// Creates the five gameplay cameras and the glitch camera scene node they drive. The
// transition fields are stored in the retail order.
CameraManager::CameraManager(float nearValue, float farValue, float fov, LevelObject* target)
{
    unknown4 = 0;
    followCamera = new (cameraManagerFile, 47) FollowCamera(static_cast<Character*>(target));
    vehicleCamera = new (cameraManagerFile, 48) VehicleCamera(target);
    flyingCamera = new (cameraManagerFile, 49) FlyingCamera(target);
    fpsCamera = new (cameraManagerFile, 50) FPSCamera();
    debugCamera = new (cameraManagerFile, 51) DebugCamera();
    freeLook = false;
    behind = false;
    unknown26 = false;
    positionTransition.interpolate = true;
    lookAtTransition.interpolationMode = 0;
    camera3 = 0;
    positionTransition.start.X = 0.0f;
    positionTransition.start.Y = 0.0f;
    positionTransition.start.Z = 0.0f;
    positionTransition.end.X = 0.0f;
    positionTransition.end.Y = 0.0f;
    positionTransition.end.Z = 0.0f;
    positionTransition.current.X = 0.0f;
    positionTransition.current.Y = 0.0f;
    positionTransition.current.Z = 0.0f;
    positionTransition.interpolationMode = 0;
    lookAtTransition.start.X = 0.0f;
    lookAtTransition.start.Y = 0.0f;
    lookAtTransition.start.Z = 0.0f;
    lookAtTransition.end.X = 0.0f;
    lookAtTransition.end.Y = 0.0f;
    lookAtTransition.end.Z = 0.0f;
    lookAtTransition.current.X = 0.0f;
    lookAtTransition.current.Y = 0.0f;
    lookAtTransition.current.Z = 0.0f;
    lookAtTransition.interpolate = true;
    ISceneManager* smgr = Application::GetInstance()->device->sceneManager;
    smgr->addCameraSceneNode(cameraNodeName, smgr->rootNode);
    sceneCamera = smgr->activeCamera;
    sceneCamera->setNearValue(nearValue);
    sceneCamera->setFarValue(farValue);
    sceneCamera->setFOV(fov);
    sceneCamera->setUpVector(vector3df(0.0f, 0.0f, 1.0f));
    currentCamera = 0;
}

// Lazily creates the camera manager: near plane 50, far plane 8000, a 50 degree field of view
// in radians, no target.
CameraManager* CameraManager::getInstance()
{
    if (!s_instance)
        s_instance = new (cameraManagerFile, 29) CameraManager(50.0f, 8000.0f, 0.87266463f, 0);
    return s_instance;
}

// Destroys the camera manager singleton, then the shared camera state.
void CameraManager::clean()
{
    if (s_instance) {
        delete s_instance;
        s_instance = 0;
        Camera::clean();
    }
}

// Inferred: nothing in retail shows these helpers. They reproduce the branch estimates behind
// retail's block order and registers in updateFreeLook. GCC inlines them late, because they are
// called through function pointers and declared extern, and they leave no code of their own. See
// docs/matches/CameraManager-updateFreeLook-research.md.
static inline bool isOptionSet(bool (*option)())
{
    return option();
}

template <typename T>
struct FreeLookOptions {
    static bool useLookAxis() { return true; }
    static bool isActive(const Camera* current, const Camera* camera) { return current == camera; }

    // The look axis, turned a quarter turn in the ground plane.
    static void getLookAxis(const CameraManager* manager, vector3df& up, vector3df& axis)
    {
        if (!isOptionSet(useLookAxis))
            return;
        up.set(0.0f, 0.0f, 1.0f);
        axis = manager->currentCamera->getLookAt() - manager->currentCamera->getPosition();
        char* text = new char[100];
        sprintf(text, "vaxis.x--%d::vaxis.y--%d::vaxis.z--%d", axis.X, axis.Y, axis.Z);
        delete text;
        axis.Z = 0.0f;
        axis.normalize();
        axis.rotateXYBy(90.0);
        axis.normalize();
    }
};
extern template struct FreeLookOptions<int>;

static inline bool testCamera(bool (*test)(const Camera*, const Camera*), const Camera* current,
                              const Camera* camera)
{
    return test(current, camera);
}

static inline void findLookAxis(void (*find)(const CameraManager*, vector3df&, vector3df&),
                                const CameraManager* manager, vector3df& up, vector3df& axis)
{
    find(manager, up, axis);
}

// Free look: turns the look axis a quarter turn in the ground plane and feeds it to the active
// camera. With the follow camera, the target also turns to face sideways.
void CameraManager::updateFreeLook(int milliseconds)
{
    if (testCamera(FreeLookOptions<int>::isActive, currentCamera, camera3))
        return;
    CHudManager* hud = CHudManager::s_hudManager;
    if (hud->screen->freeLookPressed || freeLook) {
        vector3df up;
        vector3df axis;
        findLookAxis(FreeLookOptions<int>::getLookAxis, this, up, axis);

        vector3df targetPosition(0.0f, 0.0f, 0.0f);
        if (currentCamera->target)
            targetPosition = currentCamera->target->getPosition();
        currentCamera->updatePosition(
            hud->screen->freeLookPressed || !freeLook ? toSeconds(milliseconds) : 0.0f, targetPosition,
            currentCamera->getPosition().getDistanceFrom(targetPosition), up, axis, 80.0f, 45.0f);

        if (currentCamera == followCamera) {
            LevelObject* target = currentCamera->target;
            if (target)
                target->setFacing(vector3df(0.0f, 0.0f, 1.0f).crossProduct(currentCamera->getFacing()));
        }
        freeLook = false;
    }
}

void CameraManager::update(int milliseconds)
{
    if (!currentCamera)
        return;
    const float elapsed = toSeconds(milliseconds);
    currentCamera->update(elapsed);
    if (behind && positionTransition.interpolationMode == 1
        && positionTransition.progress >= 1.0f
        && lookAtTransition.interpolationMode == 1
        && lookAtTransition.progress >= 1.0f) {
        currentCamera->enter();
        behind = false;
    }
    updateFreeLook(milliseconds);
    if (!behind) {
        startPositionTransition(currentCamera->getPosition(), 0.1f);
        startLookAtTransition(currentCamera->getLookAt(), 0.1f);
    }
    positionTransition.update(elapsed);
    lookAtTransition.update(elapsed);
    const vector3df shake = Explosion::updateShakeFx(milliseconds);
    const float height = currentCamera->getHeight(currentCamera->getPosition());
    vector3df position = positionTransition.current + shake;
    if (currentCamera->isOnWater() && position.Z < 25.0f) {
        position.Z = 25.0f;
    } else if (static_cast<unsigned int>(unknown4) <= 1 && height > position.Z - 50.0f) {
        position.Z = height + 50.0f;
    }
    sceneCamera->setPosition(position);
    sceneCamera->setTarget(lookAtTransition.current + shake);
    sceneCamera->updateAbsolutePosition(false);
    const vector3df& nodeTarget = sceneCamera->getTarget();
    const vector3df& nodePosition = sceneCamera->getAbsolutePosition();
    vector3df direction(nodeTarget.X - nodePosition.X, nodeTarget.Y - nodePosition.Y, 0.0f);
    direction.normalize();
    if (unknown26) {
        SoundManager* const sound = SoundManager::getInstance();
        sound->setListenerPos(Player::s_player->getPosition(), direction, vector3df(0.0f, 0.0f, 1.0f));
    }
}

CameraManager* CameraManager::s_instance;
