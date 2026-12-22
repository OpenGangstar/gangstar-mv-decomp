// Reconstructed from Miami retail assembly.
// Data::Prop releases its three counted string arrays. Retail binds the
// destructors and the vtable WEAK (inline in the header) and has no
// base-object destructor; the deleting destructor calls the complete one.

class IStreamBase;

namespace Data {
class Prop {
public:
    virtual ~Prop() __attribute__((used));
    virtual void finalize();
    virtual void read(IStreamBase* stream);

private:
    int nameCount;  // +4
    char* name;     // +8
    int meshCount;  // +12
    char* mesh;     // +16
    int groupCount; // +20
    char* group;    // +24
};

inline Prop::~Prop()
{
    delete[] name;
    delete[] mesh;
    delete[] group;
}
} // namespace Data
