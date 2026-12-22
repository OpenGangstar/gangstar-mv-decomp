// Reconstructed from Miami retail assembly.
// Preferences::Exist (a member; this is unused) reports whether a file of
// the given name opens for reading (FileStream flags 129).
// FileStream as in FileStreamExists.cpp: 0x574 bytes, open flag at +4.
// The object holds a char path buffer, so -fstack-protector (retail's
// flag for this file) guards the frame.
struct NativeFileStorage {
    unsigned int streamState[0x20 / 4];
    char path[0x400];
    unsigned int pathFlags;
    unsigned int implementationState[(0x564 - 0x424) / 4];
    void* implementation;
};

class FileStream {
public:
    FileStream(const char* name, int flags);
    virtual ~FileStream();
    bool IsOpen() const { return isOpen; }

private:
    bool isOpen;   // +4
    unsigned char streamPadding[3];
    NativeFileStorage file;
    void* alternateFile;
};

typedef char FileStreamSize[sizeof(FileStream) == 0x574 ? 1 : -1];

class Preferences {
public:
    bool Exist(const char* name);
};

bool Preferences::Exist(const char* name)
{
    FileStream file(name, 129);
    return file.IsOpen();
}
