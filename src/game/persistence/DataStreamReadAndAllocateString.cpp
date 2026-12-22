// Reconstructed from Miami retail assembly.
// DataStream::ReadAndAllocateString reads a length and that many bytes into
// a new terminated buffer. An empty string returns the shared gEmptyChar
// buffer instead of allocating. Allocations are tagged with the function
// name, line 183 and memory hint 2.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

extern char gEmptyChar[];

class DataStream {
public:
    virtual ~DataStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    int ReadInt();
    char* ReadAndAllocateString();
};

char* DataStream::ReadAndAllocateString()
{
    int length = ReadInt();
    char* text;
    if (length == 0)
        text = gEmptyChar;
    else
        text = static_cast<char*>(CustomAlloc(length + 1, "ReadAndAllocateString", 183, 2));
    Read(text, length);
    text[length] = 0;
    return text;
}
