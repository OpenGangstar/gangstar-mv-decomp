// Character::startTurn(float), Miami partial storage and primary-dispatch research.
// Algorithm lead: matched WCH Character.cpp835 at69988911f45f44aa0abe5305ed57be7161e1d984.
// MIT reference notice: src/game/world/WCH-LICENSE.txt.
// Observed isolated ABI views; complete class/SDK hierarchy and ODR compatibility unproved.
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


namespace glitch { namespace core {
// Altered excerpt: only the observed three-float snapshot and length-squared operation.
template<class T> class vector3d {
public:
    T X,Y,Z;
    vector3d(const vector3d& other) : X(other.X),Y(other.Y),Z(other.Z) {}
    T getLengthSQ() const { return X*X + Y*Y + Z*Z; }
};
} }
class Character;
class AnimationManager { public: class Clip; };
// Name-only incomplete callback parameter view; selected code only passes null.
typedef bool (*AnimationCallback)(Character*,AnimationManager::Clip);
struct CharacterPrimaryDispatch {
    // Actual preceding primary-table storage words; their interfaces remain unknown.
    unsigned int unconsumedWords[98];
    // Observed slot392 protocol. Native scalar return is ignored, its type provisional.
    unsigned int (*setAnimation2)(Character*,int,float,bool,int,int,AnimationCallback);
};
class Character {
public:
    void startTurn(float speed);
private:
    const CharacterPrimaryDispatch* primary; // actual primary table pointer0
    unsigned char unobserved4[1616];
    glitch::core::vector3d<float> turnDirection; // observed1620/1624/1628
    float turnSpeed; // observed1632
    bool turning; // observed byte1636; complete state/enum identity unproved
};

void Character::startTurn(float speed)
{
    const glitch::core::vector3d<float> direction = turnDirection;
    if (direction.getLengthSQ() > 0.0f) {
        turnSpeed = speed;
        turning = true;
        // Miami observed animation arguments; meanings of141/6/125 remain provisional.
        primary->setAnimation2(this,141,1.0f,false,6,125,0);
    }
}
