// Adapted from WCH BufferStream.cpp, BufferStream.h and Stream.h at
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// The WCH MIT notice is retained in src/game/rendering/WCH-LICENSE.txt.

extern "C" void* memcpy(void*, const void*, __SIZE_TYPE__);
void* CustomAlloc(unsigned int size, const char* source, int line, int category);

class Stream {
public:
    virtual ~Stream();
    virtual void Close();
    virtual int Read(void* destination, int count) = 0;
    virtual int Write(const void* source, int count) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int count);
    virtual int Peek(void* destination, int count);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int count);
    virtual int Write(const void* source, int count);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream& source, int count);
    int ReadString(char** destination);

private:
    char localBuffer[1024];
    int mode;
    char* data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

int BufferStream::ReadString(char** destination)
{
    const int length = reinterpret_cast<const signed char*>(data)[position];
    const int count = length + 1;
    *destination = static_cast<char*>(CustomAlloc(
        count, "..\\..\\..\\project_vs2008/..\\sources\\IO\\DataStream\\BufferStream.cpp", 158, 2));
    memcpy(*destination, data + position + 1, length);
    (*destination)[length] = '\0';
    position += count;
    return count;
}
