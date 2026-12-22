// DebugCamera::updateTouchInputs has the same body as
// FPSCamera::updateTouchInputs (see FPSCameraUpdateTouchInputs.cpp, built
// from nonmatching/core/FPSCameraTouchInputs.cpp). It runs over the
// DebugCamera fields at the same offsets (+48 point count, +52 pinch
// distance, +56/+60 previous point) and dispatches to DebugCamera::scroll
// and DebugCamera::zoom. List model as in that unit.
// WCH FPSCamera semantic lead (shared body); game MIT notice retained in src/game/world/WCH-LICENSE.txt.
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

// Altered partial vector interface: Miami namespace; only consumed operations retained.
namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X=other.X; Y=other.Y; Z=other.Z; return *this; }
    vector3d operator*(T scalar) const { return vector3d(X*scalar, Y*scalar, Z*scalar); }
    vector3d operator+(const vector3d& other) const { return vector3d(X+other.X, Y+other.Y, Z+other.Z); }
    vector3d operator-(const vector3d& other) const { return vector3d(X-other.X, Y-other.Y, Z-other.Z); }
    vector3d& normalize();
    void rotateXYBy(double, const vector3d&);
    T dotProduct(const vector3d& other) const { return X*other.X + Y*other.Y + Z*other.Z; }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
};
} }
namespace glitch { namespace core { class quaternion; } namespace scene { class ISceneNode; } namespace video { class IVideoDriver; } }
typedef glitch::core::vector3d<float> CameraVector;

class LevelObject;
// Actual Camera prefix:44 bytes; no complete DebugCamera extent is asserted.
class Camera {
public:
    virtual bool isOnWater() const;
    virtual void init(LevelObject*,int) = 0;
    virtual void update(float) = 0;
    virtual void enter();
    virtual void exit();
    virtual CameraVector getFacing() const;
    virtual void updateAngles(int,int);
    virtual void updatePosition(float,const CameraVector&,float,CameraVector&,CameraVector&,float,float);
    virtual void debug(glitch::video::IVideoDriver*) = 0;
    virtual void zoom(float);
    virtual void goToSide(bool);
protected:
    LevelObject* target;
    CameraVector position,lookAt;
    unsigned char state32,state33;
    unsigned int unknown36,unknown40;
};
/*
 *
 * Copyright (c) 1994
 * Hewlett-Packard Company
 *
 * Copyright (c) 1996,1997
 * Silicon Graphics Computer Systems, Inc.
 *
 * Copyright (c) 1997
 * Moscow Center for SPARC Technology
 *
 * Copyright (c) 1999
 * Boris Fomitchev
 *
 * This material is provided "as is", with absolutely no warranty expressed
 * or implied. Any use is at your own risk.
 *
 * Permission to use or copy this software for any purpose is hereby granted
 * without fee, provided the above notices are retained on all copies.
 * Permission to modify the code and to distribute modified code is granted,
 * provided the above notices are retained, and a notice that the code was
 * modified is included with the above copyright notice.
 *
 */


// Modified restricted STLport ABI/RAII list view. Only observed stateless allocator,
// sentinel/node and consumed operations are represented; no full STLport claim.
void* CustomAlloc(unsigned);
void CustomFree(void*,int);
inline void* operator new(unsigned,void* address) { return address; }
template<class T> class GameAllocator {
public:
    template<class U> struct rebind { typedef GameAllocator<U> other; };
    T* allocate(unsigned count) { return static_cast<T*>(CustomAlloc(count*sizeof(T))); }
    void deallocate(T* value,unsigned) { CustomFree(value,0); }
};
namespace std {
struct ListNodeBase { ListNodeBase* next; ListNodeBase* previous; };
template<class T,class Allocator> class list {
    typedef ListNodeBase NodeBase;
    struct Node : NodeBase { T value; };
    NodeBase sentinel;
    void empty_initialize() { sentinel.next=&sentinel; sentinel.previous=&sentinel; }
    typedef typename Allocator::template rebind<Node>::other NodeAllocator;
public:
    class const_iterator {
        NodeBase* node;
    public:
        explicit const_iterator(NodeBase* n) : node(n) {}
        const T& operator*() const { return static_cast<Node*>(node)->value; }
        const_iterator& operator++() { node=node->next; return *this; }
        bool operator!=(const_iterator other) const { return node!=other.node; }
    };
    list() { empty_initialize(); }
    list(const list& other) {
        empty_initialize();
        for (const_iterator i=other.begin();i!=other.end();++i) push_back(*i);
    }
    ~list() { clear(); }
    void clear() {
        Node* current=static_cast<Node*>(sentinel.next);
        while(current!=&sentinel) {
            Node* temporary=current;
            current=static_cast<Node*>(current->next);
            temporary->value.~T();
            NodeAllocator().deallocate(temporary,1);
        }
        empty_initialize();
    }
    const_iterator begin() const { return const_iterator(sentinel.next); }
    const_iterator end() const { return const_iterator(const_cast<NodeBase*>(&sentinel)); }
    unsigned size() const {
        unsigned count=0;
        NodeBase* node=sentinel.next;
        while (node!=&sentinel) { node=node->next; ++count; }
        return count;
    }
    T& front() { return static_cast<Node*>(sentinel.next)->value; }
    T& back() { return static_cast<Node*>(sentinel.previous)->value; }
    void push_back(const T& value) {
        Node* node=NodeAllocator().allocate(1);
        new (&node->value) T(value);
        node->next=&sentinel;
        NodeBase* previous=sentinel.previous;
        node->previous=previous;
        previous->next=node;
        sentinel.previous=node;
    }
private:
    list& operator=(const list&);
};
}
template<class T> class Point2D {
public:
    virtual ~Point2D();
    T x,y;
};
// Only observed return/cursor ABI; unused virtual signatures are provisional.
namespace glitch { namespace core { template<class T> class rect; } }
template<class T> struct Rct;
typedef std::list<long,GameAllocator<long> > TouchIDList;
class TouchScreenBase {
public:
    virtual ~TouchScreenBase();
    virtual void update(double);
    virtual short getLeftBound() const;
    virtual short getRightBound() const;
    virtual short getTopBound() const;
    virtual short getBottomBound() const;
    virtual Rct<short> getDimension() const;
    virtual void getDimension(Rct<short>&) const;
    virtual void touchBegan(const Point2D<short>&,long);
    virtual void touchMoved(const Point2D<short>&,long);
    virtual void touchEnded(const Point2D<short>&,long);
    virtual void touchCancelled(const Point2D<short>&,long);
    virtual bool isRegionPressed(const glitch::core::rect<float>&) const;
    virtual long getTouchIDInitiatedInRegion(const glitch::core::rect<float>&) const;
    virtual long getTouchIDInRegion(const glitch::core::rect<float>&) const;
    virtual Point2D<short>* getTouchPoint(long);
    virtual Point2D<short>* getFirstTouchPoint(long);
    virtual int getNumPoints(long) const;
    virtual Point2D<short> getTouchDisplacement(long) const;
    virtual int getSwipeDirection(long) const;
    virtual TouchIDList getTouchIDList() const;
    static TouchScreenBase* s_touchScreenBase;
};
class MenuManager {
public:
    static MenuManager* getInstance();
    bool consumedCursors() const;
};
extern "C" float sqrtf(float);
typedef std::list<Point2D<short>*,GameAllocator<Point2D<short>*> > DebugPointList;
class DebugCamera : public Camera {
public:
    void updateTouchInputs();
    void scroll(const DebugPointList&);
    void zoom(const DebugPointList&);
private:
    float unknown44; //44
    int pointCount,pointDistance,previousX,previousY; //48,52,56,60
};
void DebugCamera::updateTouchInputs()
{
    if (MenuManager::getInstance()->consumedCursors())
        return;
    TouchScreenBase* touch=TouchScreenBase::s_touchScreenBase;
    const TouchIDList ids=touch->getTouchIDList();
    DebugPointList points;
    for (TouchIDList::const_iterator i=ids.begin();i!=ids.end();++i) {
        touch->getFirstTouchPoint(*i);
        points.push_back(touch->getTouchPoint(*i));
    }
    if (static_cast<int>(points.size())!=pointCount) {
        pointCount=points.size();
        if (pointCount==1) {
            Point2D<short>* point=points.front();
            int x=point->x;
            int y=point->y;
            previousX=x;
            previousY=y;
        } else if (pointCount==2) {
            Point2D<short>* first=points.front();
            Point2D<short>* last=points.back();
            float y=first->y-last->y;
            float x=first->x-last->x;
            pointDistance=static_cast<int>(sqrtf(x*x+y*y));
        }
    } else {
        if (pointCount==1) scroll(points);
        else if (pointCount==2) zoom(points);
    }
}
