// Research reconstruction of Miami MetroManager::MetroPath::callibrate.
// vector3d and line3d follow WCH core/Vector3.h and core/line3d.h (altered
// Irrlicht 1.4.2 excerpts; Irrlicht zlib notice: Copyright (C) 2002-2008
// Nikolaus Gebhardt, provided 'as-is', altered versions marked as such,
// notice retained).
namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    bool operator==(const vector3d<T>& other) const
    {
        return X == other.X && Y == other.Y && Z == other.Z;
    }
    T X, Y, Z;
};
template<class T> class line3d {
public:
    line3d(const vector3d<T>& s, const vector3d<T>& e) : start(s), end(e) {}
    vector3d<T> start;
    vector3d<T> end;
};
}
}
typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::line3d<float> line3df;

namespace CollisionHelpers {
vector3df getClosestPoint(const line3df& line, const vector3df& point);
}

template<class T> class PathVector {
public:
    unsigned int size() const { return finish - start; }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};

class Path {
public:
    bool getWaypoint(int index, vector3df& out) const;
    unsigned int getWaypointCount() const { return waypoints.size(); }

private:
    unsigned char before68[0x68];
    PathVector<vector3df> waypoints;
};

class Metro {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual vector3df GetPosition() const;
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void setPosition(const vector3df& position);
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual bool isMoving();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void setTarget(vector3df target);
};

class MetroManager {
public:
    class MetroPath {
    public:
        void callibrate();
        void updateVelocity(const unsigned int& from, const unsigned int& to);

    private:
        Metro* metro;
        Path* path;
        unsigned int direction;
        unsigned char before3c[0x3c - 0x0c];
        unsigned int index;
    };
};

void MetroManager::MetroPath::callibrate()
{
    vector3df closest;
    vector3df start;
    vector3df end;
    vector3df last;
    vector3df first;
    path->getWaypoint(index, start);
    path->getWaypoint(index + direction, end);
    line3df segment(start, end);
    closest = CollisionHelpers::getClosestPoint(segment, metro->GetPosition());
    path->getWaypoint(0, first);
    path->getWaypoint(path->getWaypointCount() - 1, last);

    if (closest == end) {
        unsigned int next = index + direction;
        if ((path->getWaypointCount() - 1 == next && closest == last) || (next == 0 && closest == first)) {
            index = next;
            direction = -direction;
            metro->setPosition(end);
            path->getWaypoint(index + direction, end);
            metro->setTarget(end);
            if (metro->isMoving())
                updateVelocity(index, index + direction);
            return;
        }
    }
    if (closest == end) {
        unsigned int from = index + direction;
        index = from;
        unsigned int to = direction + from;
        path->getWaypoint(from, start);
        path->getWaypoint(to, end);
        metro->setPosition(start);
        metro->setTarget(end);
        if (metro->isMoving())
            updateVelocity(from, to);
    }
}
