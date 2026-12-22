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

// Miami AnimatableType<vector3d<float> >::update reconstruction.
// WCH reference: games/gangstar-wch/src/game/core/CameraManager.cpp
// (AnimatableType::Update). Miami adds mode 4, which repeats mode 1.
// MIT reference notice: src/game/world/WCH-LICENSE.txt.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(const T v) const { return vector3d(X * v, Y * v, Z * v); }
};
} }

template<class T>
class AnimatableType {
public:
    void update(float elapsed);

    T start;                                // +0
    T end;                                  // +12
    T current;                              // +24
    float progress;                         // +36
    int interpolationMode;                  // +40
    bool interpolate;                       // +44
    float duration;                         // +48
};

template<>
void AnimatableType<glitch::core::vector3d<float> >::update(float elapsed)
{
    switch (interpolationMode) {
    case 1:
    case 4:
        if (duration > 0.0f)
            progress += elapsed / duration;
        if (progress > 1.0f || duration == 0.0f)
            progress = 1.0f;
        break;
    case 2:
        if (duration > 0.0f)
            progress += elapsed / duration;
        if (progress > 1.0f || duration == 0.0f)
            progress = 0.0f;
        break;
    case 3:
        if (interpolate) {
            if (duration > 0.0f)
                progress += elapsed / duration;
            if (progress > 1.0f || duration == 0.0f) {
                interpolate = false;
                progress = 1.0f;
            }
        } else {
            if (duration > 0.0f)
                progress -= elapsed / duration;
            if (progress < 0.0f || duration == 0.0f) {
                interpolate = true;
                progress = 0.0f;
            }
        }
        break;
    default:
        return;
    }
    current = start + (end - start) * progress;
}
