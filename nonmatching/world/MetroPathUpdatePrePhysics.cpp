// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: MetroManager::MetroPath keeps its Metro (+0),
// Path (+4), step (+8) and current waypoint (+60). Metro vtable slot 23
// (+92) is GetPosition and slot 31 (+124) a running predicate.

namespace glitch {
namespace core {
template<class T> struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    bool operator!=(const vector3d<T>& other) const
    {
        return X != other.X || Y != other.Y || Z != other.Z;
    }
    T X, Y, Z;
};
template<class T> struct line3d {
    line3d(const vector3d<T>& start, const vector3d<T>& end) : start(start), end(end) {}
    vector3d<T> start;
    vector3d<T> end;
};
} // namespace core
} // namespace glitch

namespace CollisionHelpers {
glitch::core::vector3d<float> getClosestPoint(const glitch::core::line3d<float>& line,
                                              const glitch::core::vector3d<float>& point);
} // namespace CollisionHelpers

class Path {
public:
    void getWaypoint(int index, glitch::core::vector3d<float>& waypoint) const;
};

class Metro {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual glitch::core::vector3d<float> GetPosition() const; // +92
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual bool isRunning(); // +124
};

class MetroManager {
public:
    class MetroPath {
    public:
        void updatePrePhysics();
        void updateVelocity(const unsigned int& current, const unsigned int& next);
        void callibrate();

    private:
        Metro* metro;      // +0
        Path* path;        // +4
        unsigned int step; // +8
        unsigned char unknown12[48];
        unsigned int current; // +60
    };
};

void MetroManager::MetroPath::updatePrePhysics()
{
    if (metro && metro->isRunning()) {
        glitch::core::vector3d<float> from;
        glitch::core::vector3d<float> to;
        unsigned int index = current;
        unsigned int next = current + step;
        path->getWaypoint(index, from);
        path->getWaypoint(next, to);
        if (CollisionHelpers::getClosestPoint(glitch::core::line3d<float>(from, to),
                                              metro->GetPosition()) != to) {
        } else {
            callibrate();
        }
        updateVelocity(index, next);
    }
}
