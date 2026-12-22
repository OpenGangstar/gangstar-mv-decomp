// Reconstructed from Miami retail assembly.
// Partial Miami ABI views: Data records hold counted arrays released with
// delete[].

namespace Data {
class Prop {
public:
    virtual ~Prop();
    void finalize();

private:
    int nameCount;   // +4
    char* name;      // +8
    int meshCount;   // +12
    char* mesh;      // +16
    int groupCount;  // +20
    char* group;     // +24
};

class MetroPath {
public:
    virtual ~MetroPath();
    void finalize();

private:
    int nameCount;     // +4
    char* name;        // +8
    int unknown12;
    int pointCount;    // +16
    float* points;     // +20
};

void Prop::finalize()
{
    if (name) {
        delete[] name;
        name = 0;
        nameCount = 0;
    }
    if (mesh) {
        delete[] mesh;
        mesh = 0;
        meshCount = 0;
    }
    if (group) {
        delete[] group;
        group = 0;
        groupCount = 0;
    }
}

void MetroPath::finalize()
{
    if (name) {
        delete[] name;
        name = 0;
        nameCount = 0;
    }
    if (points) {
        delete[] points;
        points = 0;
        pointCount = 0;
    }
}
} // namespace Data
