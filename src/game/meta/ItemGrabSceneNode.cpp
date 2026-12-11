// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/meta/Item.cpp:417. MIT notice at src/game/world/WCH-LICENSE.txt.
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
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d operator+(const vector3d& other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }
};

typedef vector3d<float> SceneVector;
template<class T> class CMatrix4;
class quaternion;

}

namespace io {
class IAttributes;
class SAttributeReadWriteOptions;
}

namespace scene {
class ISceneNodeAnimator;
class ITriangleSelector;

// Miami primary dispatch through updateAbsolutePosition. Uncalled
// declarations model the observed slot order.
class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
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
    virtual const core::SceneVector& getScale() const;
    virtual void setScale(const core::SceneVector&);
    virtual const core::quaternion& getRotation() const;
    virtual void setRotation(const core::quaternion&);
    virtual const core::SceneVector& getPosition() const;
    virtual void setPosition(const core::SceneVector&);
    virtual void* getUserProperty() const;
    virtual const char* getUserPropertyStr() const;
    virtual ITriangleSelector* getTriangleSelector() const;
    virtual void setTriangleSelector(ITriangleSelector*);
    virtual void updateAbsolutePosition(bool);
};

}
}

class LevelObject;

// The pool hands back the scene interface used directly by Item in Miami.
class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    glitch::scene::ISceneNode* grab(int pool, LevelObject* owner, int id, void*** parameters);
};

// Partial game object views. The only base virtual used here is called
// by qualification. ISceneNode above carries the consumed dispatch slots.
class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    int GetMetatype();

protected:
    unsigned char beforeSceneNode[0xc];
    glitch::scene::ISceneNode* sceneNode;
    unsigned char afterSceneNode[0x18];
};

class Transformation : public LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);

protected:
    glitch::core::SceneVector localPosition;
    float localRotation[4];
    unsigned short materialID;
    unsigned short triangleID;
};

class Item : public Transformation {
public:
    virtual ~Item();
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);

private:
    enum { CallbackMetatype = 0x21 };

    void animate(bool start, bool loop, bool useCallback);

    glitch::scene::ISceneNode* billboard;  // +0x4c
    unsigned char beforeAttachedNode[0xc];
    glitch::scene::ISceneNode* attachedNode;  // +0x5c
    unsigned short unknown60;
    short billboardPool;  // +0x62
};

struct ItemSceneParameters {
    glitch::scene::ISceneNode* node;
    int pool;
};

glitch::scene::ISceneNode* Item::grabSceneNode(int, void***)
{
    void** parameters = 0;
    Transformation::grabSceneNode(2, &parameters);
    glitch::scene::ISceneNode* root = sceneNode;
    const ItemSceneParameters& values = *reinterpret_cast<ItemSceneParameters*>(parameters);
    billboardPool = values.pool;
    attachedNode = values.node;
    billboard = SceneNodeManager::getInstance()->grab(billboardPool, 0, 0, 0);
    const bool loop = attachedNode != 0;
    animate(true, loop, GetMetatype() == CallbackMetatype);
    if (attachedNode) {
        billboard->setScale(attachedNode->getScale());
        billboard->setPosition(root->getPosition() + attachedNode->getPosition());
        billboard->updateAbsolutePosition(false);
    }
    return root;
}
