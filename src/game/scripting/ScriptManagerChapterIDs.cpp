// Miami ScriptManager::loadChapterStartupScriptIDs reconstruction. Stream
// declarations adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984.
// References: src/game/world/{GameObjectManager.cpp,GameObjectManager.h,ResStream.h}
// and src/game/persistence/{BufferStream.h,DataStream.h,Stream.h}.
// The WCH license is retained in src/game/rendering/WCH-LICENSE.txt.

// Local declarations for the stream interfaces and two stack objects used here.
class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream& source, int size);

private:
    char localBuffer[1024];
    int mode;
    char* data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char* filename, int mode);
    virtual ~ResStream();

private:
    bool unknown1053;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream& stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    int ReadInt();
    int Peek4();

private:
    Stream* stream;
    bool swapBytes;
};


void* CustomAlloc(unsigned int size, const char* file, int line, int type);

class ScriptManager {
public:
    void loadChapterStartupScriptIDs();

private:
    unsigned char unknown000[0x3b0];
    int chapterStartupCount;                // +0x3b0
    int* chapterStartupIDs;                 // +0x3b4
};

static const char chapterStartupFile[] = "./ScriptChapterStartup.array";
static const char scriptManagerFile[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\ScriptManager.cpp";

void ScriptManager::loadChapterStartupScriptIDs()
{
    ResStream buffer(chapterStartupFile, 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    chapterStartupCount = stream.ReadInt();
    chapterStartupIDs = (int*)CustomAlloc(chapterStartupCount * sizeof(int),
        scriptManagerFile, 1835, 2);
    for (int i = 0; i < chapterStartupCount; ++i)
        chapterStartupIDs[i] = stream.ReadInt();
    stream.Close();
}
