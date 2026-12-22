// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/core/CameraManager.cpp (CameraManager::enterMode). See
// src/game/world/WCH-LICENSE.txt. Reconstructed from Miami retail assembly.
//
// CameraManager::enterMode switches to camera mode 0..5. Miami resets the HUD
// screen's touch state first and no longer stores the target. It saves the
// old camera's position and look-at and leaves the old camera (slot 4).
// The new camera is initialised with the target and flags. With an old
// camera and a non-negative transition time, both transitions blend from
// the old view to the new one (and byte 37 is set). Otherwise the scene
// camera node snaps to the new view, both transitions start and end
// there, and the new camera's slot 3 runs. The transition layout follows
// CameraManagerGoBehind.cpp. Slot and field names are placeholders.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X=other.X; Y=other.Y; Z=other.Z; return *this; }
};
} }
typedef glitch::core::vector3d<float> CameraVector;

class LevelObject;

class Camera {
public:
    virtual void c0();
    virtual void init(LevelObject* target, int flags);   // slot 1
    virtual void c2();
    virtual void enter();                                // slot 3
    virtual void exit();                                 // slot 4
    const CameraVector& getPosition() const;
    const CameraVector& getLookAt() const;
};

class CameraNode {
public:
    virtual void n0();
    virtual void n1();
    virtual void n2();
    virtual void n3();
    virtual void n4();
    virtual void n5();
    virtual void n6();
    virtual void n7();
    virtual void n8();
    virtual void n9();
    virtual void n10();
    virtual void n11();
    virtual void n12();
    virtual void n13();
    virtual void n14();
    virtual void n15();
    virtual void n16();
    virtual void n17();
    virtual void n18();
    virtual void n19();
    virtual void n20();
    virtual void n21();
    virtual void n22();
    virtual void n23();
    virtual void n24();
    virtual void n25();
    virtual void n26();
    virtual void n27();
    virtual void n28();
    virtual void n29();
    virtual void n30();
    virtual void n31();
    virtual void n32();
    virtual void n33();
    virtual void n34();
    virtual void n35();
    virtual void n36();
    virtual void n37();
    virtual void n38();
    virtual void n39();
    virtual void n40();
    virtual void setPosition(const CameraVector& position);   // slot 41
    virtual void n42();
    virtual void n43();
    virtual void n44();
    virtual void n45();
    virtual void n46();
    virtual void n47();
    virtual void n48();
    virtual void n49();
    virtual void n50();
    virtual void n51();
    virtual void n52();
    virtual void n53();
    virtual void n54();
    virtual void n55();
    virtual void n56();
    virtual void n57();
    virtual void n58();
    virtual void n59();
    virtual void n60();
    virtual void n61();
    virtual void n62();
    virtual void n63();
    virtual void n64();
    virtual void setTarget(const CameraVector& target);       // slot 65
};

class HudScreen {
public:
    void resetTouch();
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    unsigned char unknown0[0x90];
    HudScreen* screen;   // +0x90
};

template<class T> class AnimatableType {
public:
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
    T start;
    T end;
    T current;
    float progress;
    int interpolationMode;
    bool interpolate;
    float duration;
};

class CameraManager {
public:
    void enterMode(int newMode, LevelObject* target, float transition, int flags);
private:
    CameraNode* cameraNode;     // +0
    int mode;                   // +4
    Camera* currentCamera;      // +8
    Camera* camera12;           // mode 0
    Camera* camera16;           // mode 1
    Camera* camera20;           // mode 2
    Camera* camera24;           // mode 4
    Camera* camera28;           // mode 5
    Camera* camera32;           // mode 3
    bool unknown36;
    bool blending;              // +37
    unsigned char unknown38;
    unsigned char unknown39;
    AnimatableType<CameraVector> positionTransition;   // +40
    AnimatableType<CameraVector> targetTransition;     // +92
};

void CameraManager::enterMode(int newMode, LevelObject* target, float transition, int flags)
{
    CHudManager::s_hudManager->screen->resetTouch();
    unknown36 = false;
    mode = newMode;

    CameraVector position(0.0f, 0.0f, 0.0f);
    CameraVector lookAt(0.0f, 0.0f, 0.0f);
    bool hadCamera = false;
    if (currentCamera) {
        position = currentCamera->getPosition();
        lookAt = currentCamera->getLookAt();
        currentCamera->exit();
        hadCamera = true;
    }
    switch (mode) {
    case 0: currentCamera = camera12; break;
    case 1: currentCamera = camera16; break;
    case 2: currentCamera = camera20; break;
    case 3: currentCamera = camera32; break;
    case 4: currentCamera = camera24; break;
    case 5: currentCamera = camera28; break;
    }
    currentCamera->init(target, flags);
    if (!hadCamera || !(transition >= 0.0f)) {
        cameraNode->setPosition(currentCamera->getPosition());
        cameraNode->setTarget(currentCamera->getLookAt());
        const CameraVector newPosition = currentCamera->getPosition();
        positionTransition.begin(newPosition, currentCamera->getPosition(), transition);
        const CameraVector newLookAt = currentCamera->getLookAt();
        targetTransition.begin(newLookAt, currentCamera->getLookAt(), transition);
        currentCamera->enter();
    } else {
        positionTransition.begin(position, currentCamera->getPosition(), transition);
        targetTransition.begin(lookAt, currentCamera->getLookAt(), transition);
        blending = true;
    }
}
