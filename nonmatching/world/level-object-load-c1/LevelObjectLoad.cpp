// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/LevelObject.cpp:332 and LevelObject.h. MIT notice in WCH-LICENSE.txt.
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


namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
};
template<class T> class CMatrix4;
class quaternion;
}
namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
}
namespace scene {
class ISceneNodeAnimator;
class ITriangleSelector;

// Primary dispatch prefix follows CameraManagerUpdate.cpp. Unused signatures provisional.
class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*,io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*,io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned);
    virtual void onUpdateTime(unsigned);
    virtual void render(void*);
    virtual unsigned getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool);
    virtual int getID() const;
    virtual void setID(int);
    virtual const char* getUID() const;
    virtual unsigned getScopeID() const;
    virtual void addChild(ISceneNode*);
    virtual bool removeChild(ISceneNode*);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(ISceneNodeAnimator*);
    virtual void removeAnimator(ISceneNodeAnimator*);
    virtual void removeAnimators();
    virtual void addBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimators();
    virtual void* getMaterial(unsigned) const;
    virtual unsigned getMaterialCount() const;
    virtual void notifyMaterialChanged();
    virtual const core::vector3d<float>& getScale() const;
    virtual void setScale(const core::vector3d<float>&);
    virtual const core::quaternion& getRotation() const;
    virtual void setRotation(const core::quaternion&);
    virtual const core::vector3d<float>& getPosition() const;
    virtual void setPosition(const core::vector3d<float>&);
    virtual void* getUserProperty() const;
    virtual const char* getUserPropertyStr() const;
    virtual ITriangleSelector* getTriangleSelector() const;
    virtual void setTriangleSelector(ITriangleSelector*);
    virtual void updateAbsolutePosition(bool);
};
}
}

class DataStream;

namespace Structs {
struct SVector3 {
    int X, Y, Z;
    void Read(DataStream&);
};
struct GameObjectHeader {
    int type;
    char* name;
};
struct GameObjectBasic : GameObjectHeader {
    int flags;
    int list;
    int unknown16;
    int highlight;
    char* sceneName;
    char* nodeName;
    int poolSize;
    SVector3 position;
    SVector3 rotation;
    int unknown60;
    void Read(DataStream&) __attribute__((weak));
};
typedef char BasicExtent[sizeof(GameObjectBasic) == 64 ? 1 : -1];
}

typedef glitch::core::vector3d<float> Vector;
typedef glitch::scene::ISceneNode SceneNode;

namespace glitch {
namespace video { class IVideoDriver; }
namespace collada {
class CColladaFactory;
class CColladaDatabase {
public:
    static SceneNode* constructNode(video::IVideoDriver*, const char*, const char*, CColladaFactory*);
    static SceneNode* constructScene(video::IVideoDriver*, const char*, CColladaFactory*);
};
}
}
typedef glitch::collada::CColladaFactory Factory;

// Partial pointer paths only. No assumptions about independent construction.
struct SceneManagerView {
    unsigned char unknown0[4];
    SceneNode* root;
};
struct DeviceView {
    unsigned char unknown0[16];
    glitch::video::IVideoDriver* driver;
    unsigned char unknown20[8];
    SceneManagerView* sceneManager;
};
class Application {
public:
    static Application* GetInstance();
    DeviceView* device() const { return devicePointer; }
private:
    unsigned char unknown0[0x179bc];
    DeviceView* devicePointer;
};

class CLightFactory {
public:
    static CLightFactory* getInstance();
    unsigned char unknown0[5];
    bool specialScene;
};
class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    int findOrCreatePool(const char*, int, Factory*);
};
class GameObjectList;
class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    GameObjectList* getObjectList(int);
};

Factory* GetFactoryFromName(const char*);
int GetMetatype(int);
SceneNode* grabAllInOne(const char*);
extern "C" char* strstr(const char*, const char*);

// Prefix through the observed transform slots. Uncalled signatures provisional.
class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int,void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int,glitch::scene::ISceneNode*,int,void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int,int);
    virtual int getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vector GetRight() const;
    virtual Vector GetFront() const;
    virtual void SetPosition(const Vector&);
    virtual void SetRotation(const Vector&);
    void Load(const Structs::GameObjectBasic&, Factory*);

private:
    void setFrameActions(int);
    void setMapIcon(int);
    int getFrameActions() const;
    int GetMetatype();
    static signed char s_type[256];
    static unsigned char s_nodePoolMinimumSize[256];
    static unsigned char s_nodePoolID[256];

    unsigned short flags;
    unsigned char unknown6[10];
    SceneNode* sceneNode;
    unsigned char unknown20[8];
    char* name;
    GameObjectList* objectList;
    unsigned char objectType;
};

void LevelObject::Load(const Structs::GameObjectBasic& data, Factory*)
{
    name = data.name;
    setFrameActions(data.list);
    setMapIcon(data.highlight);
    flags = data.flags;
    objectType = GetMetatype();
    Factory* factory = GetFactoryFromName(data.sceneName);
    if (factory == static_cast<void*>(CLightFactory::getInstance())) {
        CLightFactory::getInstance()->specialScene = false;
        const char* prefixes[] = { "car_", "boat_", "bike_", "heli_", "char_main_" };
        for (int i = 0; i < 5; ++i) {
            const char* scene = data.sceneName;
            const char* match = strstr(scene, prefixes[i]);
            if (match && (match == scene || match[-1] == '/'))
                CLightFactory::getInstance()->specialScene = true;
        }
    }

    if (s_type[objectType] == -1) {
        s_type[objectType] = data.type;
        if (::GetMetatype(objectType) == objectType)
            s_nodePoolMinimumSize[objectType] = data.poolSize;
        else
            s_nodePoolMinimumSize[objectType] = 0;
    }

    if (data.sceneName[0]) {
        if (data.nodeName[0]) {
            sceneNode = glitch::collada::CColladaDatabase::constructNode(
                Application::GetInstance()->device()->driver, data.sceneName, data.nodeName, factory);
        } else if (flags & 0x400) {
            SceneNodeManager* manager = SceneNodeManager::getInstance();
            const unsigned char type = objectType;
            s_nodePoolID[type] = manager->findOrCreatePool(data.sceneName, s_nodePoolMinimumSize[type], factory);
        } else {
            sceneNode = grabAllInOne(data.sceneName);
            if (!sceneNode)
                sceneNode = glitch::collada::CColladaDatabase::constructScene(
                    Application::GetInstance()->device()->driver, data.sceneName, factory);
        }
    }

    delete[] data.nodeName;
    SetPosition(Vector(data.position.X, data.position.Y, data.position.Z));
    SetRotation(Vector(data.rotation.X, data.rotation.Y, data.rotation.Z));
    if (sceneNode) {
        sceneNode->setScale(Vector(1, 1, 1));
        sceneNode->setVisible((flags & 3) == 3);
        sceneNode->updateAbsolutePosition(false);
        Application::GetInstance()->device()->sceneManager->root->addChild(sceneNode);
    }
    objectList = GameObjectManager::s_gom->getObjectList(getFrameActions());
    setSpawnType(s_type[objectType]);
    delete[] data.sceneName;
    if (factory == static_cast<void*>(CLightFactory::getInstance()))
        CLightFactory::getInstance()->specialScene = false;
}
