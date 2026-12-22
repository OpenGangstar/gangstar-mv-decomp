// Reconstructed from Miami retail assembly.
// Copies every spawn zone, or only the visible ones, into a caller-provided
// list. GCC specialised the list's push_back overflow path into an IPA clone
// (single element, at the end); it is declared under its retail name.

template <class T> class GameAllocator {};

class SpawnZone;

namespace std {
template <class T, class A> class vector;
}

typedef std::vector<SpawnZone*, GameAllocator<SpawnZone*> > SpawnZoneList;

void SpawnZoneListInsertOverflow(SpawnZoneList* list, SpawnZone** position, SpawnZone* const& value)
    __asm__("_ZNSt6vectorIP9SpawnZone13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.6");

namespace std {
template <class T, class A> class vector {
public:
    T* begin() { return start; }
    T* end() { return finish; }
    void push_back(const T& value)
    {
        if (finish == endOfStorage) {
            SpawnZoneListInsertOverflow(this, finish, value);
        } else {
            *finish = value;
            ++finish;
        }
    }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
} // namespace std

extern SpawnZoneList gSpawnZones;

class SpawnZone {
public:
    bool IsVisible() const;
    static void GetAllSpawnZones(SpawnZoneList& zones);
    static void GetVisibleSpawnZones(SpawnZoneList& zones);
};

void SpawnZone::GetAllSpawnZones(SpawnZoneList& zones)
{
    for (SpawnZone** it = gSpawnZones.begin(); it != gSpawnZones.end(); ++it)
        zones.push_back(*it);
}

void SpawnZone::GetVisibleSpawnZones(SpawnZoneList& zones)
{
    for (SpawnZone** it = gSpawnZones.begin(); it != gSpawnZones.end(); ++it) {
        if ((*it)->IsVisible())
            zones.push_back(*it);
    }
}
