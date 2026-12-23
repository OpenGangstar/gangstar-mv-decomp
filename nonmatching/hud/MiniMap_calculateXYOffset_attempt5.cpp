// Miami offset projection adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/hud/MiniMap.cpp
// and MiniMap.h. See WCH-LICENSE.txt. Isolated access and dispatch views.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht geometry interfaces for the observed Miami ABI.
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

extern "C" double sqrt(double);
extern "C" double cos(double);
extern "C" double sin(double);
extern "C" float sqrtf(float);
extern "C" float acosf(float);

namespace glitch {
namespace scene { class ISceneNode; }
namespace core {
template<class T> struct position2d {
    T X, Y;
    position2d(T x, T y) : X(x), Y(y) {}
    position2d(const position2d& other) : X(other.X), Y(other.Y) {}
};

template<class T> struct rect {
    position2d<T> UpperLeftCorner, LowerRightCorner;
};

template<class T> struct vector2d {
    T X, Y;
    vector2d(T x, T y) : X(x), Y(y) {}
    void rotateBy(double degrees, const vector2d& center);
};

template<class T> struct vector3d {
    T X, Y, Z;
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& normalize();
    vector3d& set(const T x, const T y, const T z) { X = x; Y = y; Z = z; return *this; }
    __attribute__((noinline)) void rotateXYBy(double degrees, const vector3d& center)
    {
        degrees *= 3.14159265358979323846 / 180.0;
        const T cs = static_cast<T>(cos(degrees));
        const T sn = static_cast<T>(sin(degrees));
        X -= center.X;
        Y -= center.Y;
        set(static_cast<T>(X * cs - Y * sn), static_cast<T>(X * sn + Y * cs), Z);
        X += center.X;
        Y += center.Y;
    }
    T dotProduct(const vector3d& other) const
    {
        return X * other.X + Y * other.Y + Z * other.Z;
    }
    T getLength() const
    {
        return static_cast<T>(sqrt(static_cast<double>(X * X + Y * Y + Z * Z)));
    }
};
}
}

namespace glitch {
namespace core {
template<class T> inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template<class T> inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
template<class T> inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}
}
}

typedef glitch::core::vector3d<float> Vector3;
typedef glitch::core::vector2d<float> Vector2;
typedef glitch::core::position2d<int> Point;
typedef glitch::core::rect<int> ClipRect;

// Prefix through GetPosition, as in Miami CharacterTurnToward.cpp.
// Unused signatures are provisional. No instances or vtables are defined.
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
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector3 GetPosition() const;
};

class CameraManager {
public:
    static CameraManager* getInstance();
    const Vector3& getLookAt() const;
    const Vector3& getPosition() const;
};

class Map {
public:
    static Map* getInstance();
    unsigned char unknown0[68];
    float pixelsPerUnit;
};

// Byte-aligned prefixes reflect the pairwise loads from sprite data.
struct __attribute__((packed)) SpriteFrame {
    unsigned char unknown0[20];
    short firstModule;
};
struct __attribute__((packed)) SpriteFrameModule {
    unsigned short module;
    short x, y;
};
struct __attribute__((packed)) SpriteModule {
    unsigned char unknown0[6];
    short width, height;
};
class ASprite {
public:
    const SpriteFrame* GetFrame(int) const;
    const SpriteFrameModule* GetFModule(int) const;
    const SpriteModule* GetModule(int) const;
};

class MiniMap {
    unsigned char unknown0[44];
    ASprite* sprite;
    int frame;
    unsigned char unknown52[48];
    LevelObject* followedObject;
    int inset;
    float scale;

    Point _calculateXYOffset(const Vector3&, const ClipRect&, bool, bool) const;
};

Point MiniMap::_calculateXYOffset(const Vector3& position, const ClipRect& clip,
                                  bool north, bool special) const
{
    const float ratio = Map::getInstance()->pixelsPerUnit / scale;
    Point result(0, 0);
    const SpriteFrame* spriteFrame = sprite->GetFrame(frame);
    const SpriteFrameModule* frameModule = sprite->GetFModule(spriteFrame->firstModule);
    const SpriteModule* module = sprite->GetModule(frameModule->module);
    const int originX = frameModule->x;
    const int originY = frameModule->y;
    const int width = module->width;
    const int height = module->height;

    Vector3 direction = CameraManager::getInstance()->getLookAt();
    const Vector3 cameraPosition = CameraManager::getInstance()->getPosition();
    direction.X -= cameraPosition.X;
    direction.Y -= cameraPosition.Y;
    direction.Z = 0;
    direction.normalize();

    const float pi = 3.14159265f;
    const float halfPi = 1.57079633f;
    const float quarterPi = 0.785398163f;
    const float threeQuarterPi = 2.35619449f;
    float angle;
    if (!north) {
        const float dx = position.X - followedObject->GetPosition().X;
        const float dy = position.Y - followedObject->GetPosition().Y;
        const Vector3 offset(dx, dy, 0);
        const float length = offset.getLength();
        if (length == 0) {
            result.X = (width >> 1) + originX;
            result.Y = (height >> 1) + originY;
            return result;
        }
        angle = acosf(glitch::core::clamp(offset.dotProduct(direction) /
                                  (direction.getLength() * offset.getLength()), -1.0f, 1.0f));
        Vector3 rotated = direction;
        rotated.rotateXYBy(90.0, Vector3(0, 0, 0));
        if (offset.dotProduct(rotated) > 0)
            angle = -angle;

        const float distance = ratio * length;
        float half = (clip.LowerRightCorner.X - clip.UpperLeftCorner.X) * 0.5f;
        float radiusSquared = half * half;
        half = (clip.LowerRightCorner.Y - clip.UpperLeftCorner.Y) * 0.5f;
        half *= half;
        radiusSquared += half;
        const float radius = static_cast<float>(static_cast<int>(sqrtf(radiusSquared)));
        if (distance < radius) {
            Vector2 point(0, distance);
            point.rotateBy((angle + pi) * (180.0f / pi), Vector2(0, 0));
            result.X = width / 2 + static_cast<int>(point.X);
            result.Y = height / 2 + static_cast<int>(point.Y);
            if (result.X > inset && result.X < width - inset &&
                result.Y > inset && result.Y < height - inset) {
                result.X += originX;
                result.Y += originY;
                return result;
            }
        }
        if (special) {
            result.X = -1;
            result.Y = -1;
            return result;
        }
    } else {
        angle = acosf(glitch::core::clamp(direction.dotProduct(position) /
                                  (direction.getLength() * position.getLength()), -1.0f, 1.0f));
        if (direction.X > 0)
            angle = -angle;
    }

    if (angle == 0) {
        result.X = width / 2;
        result.Y = inset;
    } else if (angle == quarterPi) {
        result.X = width - inset;
        result.Y = inset;
    } else if (angle == halfPi) {
        result.X = width - inset;
        result.Y = height / 2;
    } else if (angle == threeQuarterPi) {
        result.X = width - inset;
        result.Y = height - inset;
    } else if (angle == pi || angle == -pi) {
        result.X = width / 2;
        result.Y = height - inset;
    } else if (angle == -threeQuarterPi) {
        result.X = inset;
        result.Y = height - inset;
    } else if (angle == -halfPi) {
        result.X = inset;
        result.Y = height / 2;
    } else if (angle == -quarterPi) {
        result.X = inset;
        result.Y = inset;
    } else if (angle > -quarterPi && angle < quarterPi) {
        result.X = static_cast<int>((width - inset * 2) * ((angle + quarterPi) / halfPi) + inset);
        result.Y = inset;
    } else if (angle > quarterPi && angle < threeQuarterPi) {
        result.X = width - inset;
        result.Y = static_cast<int>((height - inset * 2) * ((angle - quarterPi) / halfPi) + inset);
    } else if (angle > threeQuarterPi || angle < -threeQuarterPi) {
        if (angle < 0) {
            angle = -angle;
            angle -= threeQuarterPi;
        } else {
            angle = -(angle - pi - quarterPi);
        }
        result.X = static_cast<int>((width - inset * 2) * (angle / halfPi) + inset);
        result.Y = height - inset;
    } else {
        result.X = inset;
        angle = -angle;
        result.Y = static_cast<int>((height - inset * 2) * ((angle - quarterPi) / halfPi) + inset);
    }
    result.X += originX;
    result.Y += originY;
    return result;
}
