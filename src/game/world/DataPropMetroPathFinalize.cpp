// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Data records hold counted arrays released with
// delete[]. Data::Prop::finalize moved to the ScriptManager.cpp TU unit.

namespace Data {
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
