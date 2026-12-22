// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: current zone +0, ambient zone +4 and the STLport
// zone vector (GameAllocator) at +20.

namespace std {
struct __true_type {};

template<class T, class A> class vector {
public:
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int n) { return start[n]; }

    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            _M_insert_overflow(finish, value, __true_type(), 1, true);
        }
    }

    void clear()
    {
        if (start != finish)
            finish = start;
    }

    void resize(unsigned int count, const T& value = T());
    void _M_insert_overflow(T* position, const T& value, const __true_type&,
                            unsigned int count, bool atEnd);

    T* start;
    T* finish;
    T* endOfStorage;
};
} // namespace std

template<class T> class GameAllocator {};

class EnvZone {
public:
    void Activate(int fadeTime, bool restart);
    void Deactivate(int fadeTime);
};

class EnvZoneMgr {
public:
    void Reset();
    void Add(EnvZone* zone);
    void Remove(EnvZone* zone);
    void StartAmbientSound();
    void StopAmbientSounds();

private:
    EnvZone* currentZone; // +0
    EnvZone* ambientZone; // +4
    unsigned char unknown8[12];
    std::vector<EnvZone*, GameAllocator<EnvZone*> > zones; // +20
};

void EnvZoneMgr::Reset()
{
    ambientZone = 0;
    currentZone = 0;
    zones.clear();
}

void EnvZoneMgr::Add(EnvZone* zone)
{
    zones.push_back(zone);
}

void EnvZoneMgr::Remove(EnvZone* zone)
{
    unsigned int count = zones.size();
    for (unsigned int i = 0; i < count; ++i) {
        if (zones[i] == zone) {
            zones[i] = zones[count - 1];
            zones.resize(count - 1);
            return;
        }
    }
}

void EnvZoneMgr::StartAmbientSound()
{
    if (ambientZone)
        ambientZone->Activate(4000, false);
}

void EnvZoneMgr::StopAmbientSounds()
{
    if (currentZone)
        currentZone->Deactivate(0);
    if (ambientZone)
        ambientZone->Deactivate(0);
}
