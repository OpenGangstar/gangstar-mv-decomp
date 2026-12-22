// Reconstructed from Miami retail assembly.
// Pairs teleports whose names have the same length and differ only in the
// last two-character suffix (same prefix up to length - 3, different up to
// length - 2), storing the partner on the first one.

extern "C" unsigned int strlen(const char* text);
extern "C" int memcmp(const void* left, const void* right, unsigned int size);

template <class T> class GameAllocator {};

class Teleport;

namespace std {
template <class T, class A> class vector {
public:
    T* begin() { return start; }
    T* end() { return finish; }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
} // namespace std

extern std::vector<Teleport*, GameAllocator<Teleport*> > s_teleports;

class Teleport {
public:
    static void PairUpTeleports();

private:
    void* vtable;
    char unknown4[24];
    const char* name; // +28
    char unknown32[68];
    Teleport* partner; // +100
};

void Teleport::PairUpTeleports()
{
    for (Teleport** it = s_teleports.begin(); it != s_teleports.end(); ++it) {
        for (Teleport** other = s_teleports.begin(); other != s_teleports.end(); ++other) {
            Teleport* teleport = *it;
            Teleport* candidate = *other;
            const char* name = teleport->name;
            const char* otherName = candidate->name;
            int length = strlen(name);
            int otherLength = strlen(otherName);
            if (length == otherLength && memcmp(name, otherName, length - 3) == 0 &&
                memcmp(name, otherName, length - 2) != 0)
                teleport->partner = candidate;
        }
    }
}
