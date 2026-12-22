// Reconstructed from Miami retail assembly.

template <class T> class GameAllocator {};

namespace std {
template <class T, class Alloc> class vector {
public:
    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int index) { return _M_start[index]; }

    void clear()
    {
        if (size() != 0 && _M_start != _M_finish)
            _M_finish = _M_start;
    }

private:
    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};
}

class SpawnZone {
public:
    static void GetVisibleSpawnZones(std::vector<SpawnZone*, GameAllocator<SpawnZone*> >& zones);
    void Update(int dt);
};

extern std::vector<SpawnZone*, GameAllocator<SpawnZone*> > gVisibleSpawnZones;

class GS3DStuff {
public:
    void updateVisibility(unsigned int dt);
};

void GS3DStuff::updateVisibility(unsigned int dt)
{
    gVisibleSpawnZones.clear();
    SpawnZone::GetVisibleSpawnZones(gVisibleSpawnZones);
    for (unsigned int i = 0; i < gVisibleSpawnZones.size(); ++i)
        gVisibleSpawnZones[i]->Update(dt);
}
