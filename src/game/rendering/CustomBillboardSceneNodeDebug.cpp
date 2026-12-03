// Adapted from WCH CustomBillboardSceneNode.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 vector3d, matrix and color interfaces.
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

extern "C" void* memcpy(void* destination, const void* source, unsigned int size);

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

};

template<class T> class CMatrix4 {
public:
    CMatrix4(const CMatrix4& source) : definitelyIdentityMatrix(false)
    {
        memcpy(this, &source, sizeof(elements) + sizeof(definitelyIdentityMatrix));
    }

    T& mutableElement(unsigned int index)
    {
        definitelyIdentityMatrix = false;
        return elements[index];
    }

private:
    T elements[16];
    bool definitelyIdentityMatrix;
};

class SceneName;
template<class T> class aabbox3d;
}

namespace io {
class IAttributes;
class SAttributeReadWriteOptions;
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

namespace scene {
// Primary address-point prefix through the consumed slot at +56.
// The unused name parameter is an opaque declaration of the string view.
class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void*);
    virtual unsigned int getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const core::SceneName&);
    virtual const core::aabbox3d<float>& getBoundingBox() const;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;

    core::vector3d<float> getAbsolutePosition() const;
};
}

namespace collada {
class CRootSceneNode : public scene::ISceneNode {};
}
}

class GS3DStuff {
public:
    static void draw3DLineBuffered(const glitch::core::vector3d<float>& origin,
                                   const glitch::core::vector3d<float>& endpoint,
                                   glitch::video::SColor color);
};

class CustomBillboardSceneNode : public glitch::collada::CRootSceneNode {
public:
    void debug(glitch::video::IVideoDriver* driver);
};

void CustomBillboardSceneNode::debug(glitch::video::IVideoDriver*)
{
    using glitch::core::CMatrix4;
    using glitch::core::vector3d;
    using glitch::video::SColor;

    const unsigned char* bytes = reinterpret_cast<const unsigned char*>(this);
    const glitch::scene::ISceneNode* billboardParent =
        *reinterpret_cast<glitch::scene::ISceneNode* const*>(bytes + 440);
    if (!billboardParent)
        return;

    CMatrix4<float> transform(getAbsoluteTransformation());
    const vector3d<float> x(transform.mutableElement(0), transform.mutableElement(1), transform.mutableElement(2));
    const vector3d<float> y(transform.mutableElement(4), transform.mutableElement(5), transform.mutableElement(6));
    const vector3d<float> z(transform.mutableElement(8), transform.mutableElement(9), transform.mutableElement(10));
    const vector3d<float> origin = getAbsolutePosition();

    const float xEndY = x.Y * 300.0f + origin.Y;
    const float xEndZ = x.Z * 300.0f + origin.Z;
    const float xEndX = x.X * 300.0f + origin.X;
    vector3d<float> endpoint(xEndX, xEndY, xEndZ);
    GS3DStuff::draw3DLineBuffered(origin, endpoint, SColor(255, 0, 0, 255));

    const float yEndY = y.Y * 300.0f + origin.Y;
    const float yEndZ = y.Z * 300.0f + origin.Z;
    const float yEndX = y.X * 300.0f + origin.X;
    endpoint = vector3d<float>(yEndX, yEndY, yEndZ);
    GS3DStuff::draw3DLineBuffered(origin, endpoint, SColor(255, 0, 255, 0));

    const float zEndY = z.Y * 300.0f + origin.Y;
    const float zEndZ = z.Z * 300.0f + origin.Z;
    const float zEndX = z.X * 300.0f + origin.X;
    endpoint = vector3d<float>(zEndX, zEndY, zEndZ);
    GS3DStuff::draw3DLineBuffered(origin, endpoint, SColor(255, 255, 0, 0));
}

