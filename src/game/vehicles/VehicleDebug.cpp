// Adapted from WCH Vehicle.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 vector3d and color interfaces.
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

    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
}

namespace scene {
class ISceneNode;
}

namespace video {
class IVideoDriver;

class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : b(blue), g(green), r(red), a(alpha) {}

    unsigned char b, g, r, a;
};
}
}

typedef glitch::core::vector3d<float> SceneVector;
typedef char VerifyVehicleDebugValues[
    sizeof(SceneVector) == 12 && sizeof(glitch::video::SColor) == 4 ? 1 : -1];

// Observed primary dispatch prefix through GetPosition at byte offset 92.
class LevelObject {
public:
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
    virtual int getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual SceneVector GetPosition() const;
};

class GS3DStuff {
public:
    static void draw3DLineBuffered(const SceneVector& start, const SceneVector& end, glitch::video::SColor color);
};

class Vehicle : public LevelObject {
public:
    void debug(glitch::video::IVideoDriver* driver);
    void getCollisionRect(SceneVector* corners, float margin);
};

void Vehicle::debug(glitch::video::IVideoDriver*)
{
    using glitch::video::SColor;

    SceneVector corners[4];
    getCollisionRect(corners, 50.0f);
    corners[0].Z = GetPosition().Z + 50.0f;
    corners[1].Z = GetPosition().Z + 50.0f;
    corners[2].Z = GetPosition().Z + 50.0f;
    corners[3].Z = GetPosition().Z + 50.0f;

    GS3DStuff::draw3DLineBuffered(corners[0], corners[1], SColor(255, 255, 255, 255));
    GS3DStuff::draw3DLineBuffered(corners[1], corners[2], SColor(255, 255, 255, 255));
    GS3DStuff::draw3DLineBuffered(corners[2], corners[3], SColor(255, 255, 255, 255));
    GS3DStuff::draw3DLineBuffered(corners[3], corners[0], SColor(255, 255, 255, 255));
}
