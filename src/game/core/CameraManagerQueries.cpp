// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    T X, Y, Z;
};
}
}
typedef glitch::core::vector3d<float> vector3df;

class LevelObject;

// Partial Camera layout from Miami accessors.
class Camera {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8();
    virtual void zoom(float amount);            // 0x24
    void setPosition(const vector3df& value);
    void setLookAt(const vector3df& value);
    const vector3df& getPosition() const;
    const vector3df& getLookAt() const;

    LevelObject* target;    // +0x04
    vector3df position;     // +0x08
    vector3df lookAt;       // +0x14
    bool entered;           // +0x20
};

// Partial glitch camera scene node vtable.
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
    virtual const vector3df& getAbsolutePosition() const;   // 0xa0
    virtual void v41(); virtual void v42(); virtual void v43(); virtual void v44();
    virtual void v45(); virtual void v46(); virtual void v47(); virtual void v48();
    virtual void v49(); virtual void v50(); virtual void v51(); virtual void v52();
    virtual void v53(); virtual void v54(); virtual void v55(); virtual void v56();
    virtual void v57(); virtual void v58(); virtual void v59(); virtual void v60();
    virtual void v61(); virtual void v62(); virtual void v63(); virtual void v64();
    virtual void v65(); virtual void v66(); virtual void v67(); virtual void v68();
    virtual void v69(); virtual void v70(); virtual void v71(); virtual void v72();
    virtual void v73();
    virtual float getFOV() const;                           // 0x128
    virtual void v75(); virtual void v76(); virtual void v77(); virtual void v78();
    virtual void setFOV(float fov);                         // 0x13c
};

class CameraManager {
public:
    const vector3df& getPosition() const;
    const vector3df& getLookAt() const;
    void setTarget(LevelObject* target);
    LevelObject* getTarget() const;
    void zoom(float amount);
    bool hasEntered() const;
    void setFOV(float degrees);
    float getFOV() const;

    ICameraSceneNode* sceneCamera;  // +0x00
    int unknown4;
    Camera* currentCamera;          // +0x08
};


void CameraManager::setTarget(LevelObject* target)
{
    if (currentCamera)
        currentCamera->target = target;
}

LevelObject* CameraManager::getTarget() const
{
    return currentCamera ? currentCamera->target : 0;
}

void CameraManager::zoom(float amount)
{
    if (currentCamera)
        currentCamera->zoom(amount);
}

bool CameraManager::hasEntered() const
{
    return currentCamera->entered;
}
