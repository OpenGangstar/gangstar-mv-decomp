// Adapted from WCH 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/LevelObject.cpp:237-259 and LevelObject.h.
// MIT notice in WCH-LICENSE.txt. Miami-only partial layout, isolated verification.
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

class LevelObject;
class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    glitch::scene::ISceneNode* grab(int pool, LevelObject* owner, int id, void*** parameters);
};

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int id, void*** parameters);
    virtual void dropSceneNode();
    void Update(int);

private:
    static unsigned char s_nodePoolID[256];
    unsigned short flags;
    unsigned char beforeSceneNode[10];
    glitch::scene::ISceneNode* sceneNode;
    unsigned char beforeObjectType[16];
    unsigned char objectType;
};

glitch::scene::ISceneNode* LevelObject::grabSceneNode(int id, void*** parameters)
{
    if (s_nodePoolID[objectType] != 0xff && !sceneNode) {
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        sceneNode = manager->grab(s_nodePoolID[objectType], this, id, parameters);
        sceneNode->setPosition(glitch::core::vector3d<float>(0, 0, 0));
        sceneNode->updateAbsolutePosition(false);
        sceneNode->setVisible(true);
    }
    return sceneNode;
}

void LevelObject::Update(int)
{
    if (s_nodePoolID[objectType] == 0xff)
        return;
    if (sceneNode) {
        if (!(flags & 2))
            dropSceneNode();
    } else if (flags & 2) {
        grabSceneNode(0, 0);
    }
}
