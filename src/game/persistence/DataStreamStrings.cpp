// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/DataStream.cpp:68. See src/game/world/WCH-LICENSE.txt.
// Partial interface view; Stream slots follow WCH Stream.h (Read +12,
// Peek +32) and DataStream stores its wrapped stream at +8.

class Stream {
public:
    virtual ~Stream();
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

protected:
    bool isOpen; // +4
};

class DataStream : public Stream {
public:
    virtual int Read(void* destination, int size);
    short ReadShort();
    int ReadInt();
    char* ReadUTF(char* text, int capacity);
    char* ReadString(char* text, int capacity);
    unsigned char Peek1();

private:
    Stream* stream; // +8
    bool swapBytes; // +12
};

char* DataStream::ReadUTF(char* text, int)
{
    int length = ReadShort();
    Read(text, length);
    text[length] = 0;
    return text;
}

char* DataStream::ReadString(char* text, int)
{
    int length = ReadInt();
    Read(text, length);
    text[length] = 0;
    return text;
}

unsigned char DataStream::Peek1()
{
    unsigned char value;
    stream->Peek(&value, 1);
    return value;
}
