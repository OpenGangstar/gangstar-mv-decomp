// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/AmbulanceSideMission.cpp:112. DeliverySideMission's clean
// and dropOff are in DeliverySideMission.cpp.
// See src/game/world/WCH-LICENSE.txt. TaxiSideMission::clean and the extra
// Miami field clears are reconstructed from Miami retail assembly.
// Partial Miami ABI views only.

namespace std {
template<class T> class allocator {};

template<class T, class A = allocator<T> > class vector {
    T* start;
    T* finish;
    T* endOfStorage;
};
}

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
} }

class Checkpoint;

class SideMission {
public:
    static void removeCheckpoint(Checkpoint*& checkpoint);
    static void disableCheckpoints(std::vector<Checkpoint*>& checkpoints);

protected:
    unsigned char unknown0[0x20];
};

class AmbulanceSideMission : public SideMission {
public:
    void clean();

private:
    Checkpoint* checkpoint;                       // +32
    std::vector<Checkpoint*> dropOffCheckpoints;  // +36
    int unknown48;                                // +48
};

class TaxiSideMission : public SideMission {
public:
    void clean();

private:
    Checkpoint* checkpoint; // +32
    int unknown36;          // +36
};

void AmbulanceSideMission::clean()
{
    removeCheckpoint(checkpoint);
    disableCheckpoints(dropOffCheckpoints);
    unknown48 = 0;
}

void TaxiSideMission::clean()
{
    removeCheckpoint(checkpoint);
    unknown36 = 0;
}
