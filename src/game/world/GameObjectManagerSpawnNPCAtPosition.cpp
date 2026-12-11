// Adapted from WCH GameObjectManager.cpp:86 at 69988911f45f44aa0abe5305ed57be7161e1d984.
// Reference notice: src/game/world/WCH-LICENSE.txt.
// Private first-object candidate. Class declarations expose only the consumed ABI.

// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 vector3d.h: three components and copy ABI only.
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
class quaternion;

template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
}

namespace scene {
class ISceneNode;
}
}

typedef glitch::core::vector3d<float> Vector3;

class PhysicAttributes {
public:
    void Init(unsigned short region, unsigned short surface, const Vector3& position);
};

class LevelObject {
public:
    static signed char s_type[256];

    unsigned char getObjectType() const { return objectType; }
    PhysicAttributes* getPhysicAttributes() const { return physicAttributes; }

    // Native slots are verified through SetPosition. Uncalled signatures are partial.
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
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
    virtual void setProperty(int, int);
    virtual Vector3 getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3& position);

private:
    unsigned char unknown4[20];
    PhysicAttributes* physicAttributes;
    unsigned char unknown28[8];
    unsigned char objectType;
};

class NPC : public LevelObject {};

class GameObjectManager {
public:
    NPC* spawnNPC(int metatype, int behavior, int chance);
    NPC* spawnNPC(int metatype, int behavior, Vector3 position,
                  unsigned short region, unsigned short surface);
    void AddGameObjectOfType(int type);
};

NPC* GameObjectManager::spawnNPC(int metatype, int behavior, Vector3 position,
                                 unsigned short region, unsigned short surface)
{
    NPC* npc = spawnNPC(metatype, behavior, -1);
    npc->OnSpawn();
    npc->SetPosition(position);
    npc->getPhysicAttributes()->Init(region, surface, npc->GetPosition());
    npc->SetPosition(position);
    AddGameObjectOfType(LevelObject::s_type[npc->getObjectType()]);
    return npc;
}
