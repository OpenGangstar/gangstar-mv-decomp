// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/TargetMarker.cpp:84. See src/game/world/WCH-LICENSE.txt.
// Provenance: Codex pool C2 source hud_next_63/targetmarker-c2/TargetMarkerDraw.cpp
// (sha256 f512c349...). This is attempt A5 (see TargetMarkerDraw.md): bool flag
// with early return, flag-first setTranslation, sequential identity stores,
// x2/y2 declaration order and direct setTranslation(sum) arguments.
// Nonmatching: equal size, 28 non-relocation byte differences.

// Miami draw hypothesis adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/hud/TargetMarker.cpp
// and TargetMarker.h. See WCH-LICENSE.txt. Isolated partial class views.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 matrix4.h and vector3d.h for Miami.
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

extern "C" void* memset(void*, int, unsigned int);

namespace glitch {
namespace core {
template<class T> struct vector3d {
    T X, Y, Z;

    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    vector3d operator+(const vector3d& other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }
};

template<class T> class CMatrix4 {
    T M[16];
    mutable bool definitelyIdentityMatrix;

public:
    // Only the default identity construction is used by draw.
    CMatrix4() : definitelyIdentityMatrix(false)
    {
        memset(M, 0, sizeof M);
        M[0] = T(1);
        M[5] = T(1);
        M[10] = T(1);
        M[15] = T(1);
        definitelyIdentityMatrix = true;
    }

    CMatrix4& setRotationRadians(const vector3d<T>& rotation);

    void rotateVect(vector3d<T>& value) const
    {
        const vector3d<T> tmp = value;
        value.X = tmp.X * M[0] + tmp.Y * M[4] + tmp.Z * M[8];
        value.Y = tmp.X * M[1] + tmp.Y * M[5] + tmp.Z * M[9];
        value.Z = tmp.X * M[2] + tmp.Y * M[6] + tmp.Z * M[10];
    }

    void setTranslation(const vector3d<T>& value)
    {
        definitelyIdentityMatrix = false;
        M[12] = value.X;
        M[13] = value.Y;
        M[14] = value.Z;
    }
};
}
}

typedef glitch::core::vector3d<float> Vector3;
typedef glitch::core::CMatrix4<float> Matrix4;

class Application {
public:
    static Application* GetInstance();
};

// Table strides and byte-aligned fields observed through ASprite accessors.
struct __attribute__((packed)) SpriteFrame {
    unsigned char unknown0[20];
    short firstModule;
    unsigned char unknown22[6];
};

struct __attribute__((packed)) SpriteFrameModule {
    unsigned short module;
    unsigned char unknown2[6];
};

struct __attribute__((packed)) SpriteModule {
    unsigned char unknown0[6];
    short width, height;
};

class ASprite {
public:
    static Matrix4 s_global_transform;
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteFrameModule* GetFModule(int index) const;
    const SpriteModule* GetModule(int module) const;
    void PaintFrame(int frame, int x, int y, int flags) const;
};

class TargetMarker {
    ASprite* sprite;
    int markerFrame;
    int targetFrame;
    float depth;
    bool enabled;
    int offsetX, offsetY;

public:
    void draw() const;
};

void TargetMarker::draw() const
{
    if (!enabled)
        return;

    Application::GetInstance();

    const SpriteFrame* targetSpriteFrame = sprite->GetFrame(targetFrame);
    const SpriteFrameModule* targetFrameModule = sprite->GetFModule(targetSpriteFrame->firstModule);
    const SpriteModule* targetModule = sprite->GetModule(targetFrameModule->module);
    int x = offsetX;
    int y = offsetY;
    Matrix4 transform;
    transform.setRotationRadians(Vector3(0, 0, depth));
    Vector3 translation(-x, -y, 0);
    transform.rotateVect(translation);
    transform.setTranslation(translation + Vector3(x, y, 0));
    // The 68-byte matrix has 65 bytes of members including its flag.
    ASprite::s_global_transform = transform;
    sprite->PaintFrame(targetFrame, offsetX + 2 - (targetModule->width >> 1),
                       offsetY + 2 - (targetModule->height >> 1), 0);

    const SpriteFrame* markerSpriteFrame = sprite->GetFrame(markerFrame);
    const SpriteFrameModule* markerFrameModule = sprite->GetFModule(markerSpriteFrame->firstModule);
    const SpriteModule* markerModule = sprite->GetModule(markerFrameModule->module);
    int x2;
    int y2;
    x2 = offsetX;
    y2 = offsetY;
    Matrix4 transform2;
    transform2.setRotationRadians(Vector3(0, 0, depth));
    Vector3 translation2(-x2, -y2, 0);
    transform2.rotateVect(translation2);
    transform2.setTranslation(translation2 + Vector3(x2, y2, 0));
    ASprite::s_global_transform = transform2;
    sprite->PaintFrame(markerFrame, offsetX - (markerModule->width >> 1),
                       offsetY - (markerModule->height >> 1), 0);

    ASprite::s_global_transform = Matrix4();
}
