// Research reconstruction of Trail's vector-reference Update overload from pinned
// WCH Trail.cpp. MIT notice retained at src/game/world/WCH-LICENSE.txt.
// Independent Miami prefix/stride/flag proof; distinct from no-argument Update.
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
template<class T> class vector3d {
public:
    T X,Y,Z;
    vector3d() : X(0),Y(0),Z(0) {}
    vector3d(T x,T y,T z) : X(x),Y(y),Z(z) {}
    vector3d(const vector3d& other) : X(other.X),Y(other.Y),Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X=other.X;Y=other.Y;Z=other.Z;return *this; }
    T getLengthSQ() const { return X*X+Y*Y+Z*Z; }
};
} }
typedef glitch::core::vector3d<float> TrailVector;
struct TrailPoint {
    TrailVector left,right;
    int remainingLife;
};
// Only the actual consumed storage prefix; no whole Trail extent is claimed.
class Trail {
public:
    virtual ~Trail();
    bool Update(TrailVector&,TrailVector&,bool);
    void AddPoint(TrailVector&,TrailVector&,bool);
private:
    void BuildPoint(int,bool);
    int trailLifetime;
    float segmentWidth;
    int trailMode,trailPointCount,segmentCount,triangleCount,vertexCount,indexCount;
    TrailPoint* points;
    int unknown40,activePointCount;
    TrailVector lastAddedPoint;
    float trailScaleSquared;
    unsigned char color[4];
    bool unknown68;
};
bool Trail::Update(TrailVector& left,TrailVector& right,bool force)
{
    if (activePointCount>1) {
        const TrailVector delta(left.X-lastAddedPoint.X,left.Y-lastAddedPoint.Y,0.0f);
        if (force || delta.getLengthSQ()>trailScaleSquared) {
            if (unknown68) {
                AddPoint(lastAddedPoint,right,true);
                AddPoint(left,right,true);
                AddPoint(left,right,false);
                unknown68=false;
                return true;
            }
        } else {
            points[0].remainingLife=trailLifetime;
            points[0].left=left;
            points[0].right=right;
            BuildPoint(0,false);
            return false;
        }
    }
    AddPoint(left,right,false);
    return true;
}
