// Reconstructed from Miami retail assembly (Structs::CarRental::Read).
// Name follows gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984.

class DataStream {
public:
    char* ReadAndAllocateString();
    int ReadInt();
};

namespace Structs {
struct CarRental {
    char* name;     // +0x00
    int fields[3];  // +0x04
    void Read(DataStream& stream);
};
}

void Structs::CarRental::Read(DataStream& stream)
{
    name = stream.ReadAndAllocateString();
    fields[0] = stream.ReadInt();
    fields[1] = stream.ReadInt();
    fields[2] = stream.ReadInt();
}
