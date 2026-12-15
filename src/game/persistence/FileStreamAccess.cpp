// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/FileStream.cpp:23. See src/game/world/WCH-LICENSE.txt.
// Miami replaces the WCH stdio handle with an embedded glf::FileStream and
// an optional glitch read-file override; method bodies follow WCH order.

namespace glf {
namespace ios {
enum seek { beg, cur, end };
}

class Stream {
public:
    bool IsOpened() const;
};

// Partial storage; the full object is 0x568 bytes (see FileStreamExists.cpp).
class FileStream : public Stream {
public:
    int GetSize() const;
    int Tell() const;
    void Seek(int offset, ios::seek origin);
    int Write(const void* source, unsigned int size);
    int Read(void* destination, unsigned int size);
    void Close();
private:
    unsigned int storage[0x568 / 4];
};
}

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};

namespace io {
// Partial read-file interface. Only Miami-observed vtable offsets are named.
class IReadFile : public IReferenceCounted {
public:
    virtual ~IReadFile();
    virtual void slot08();
    virtual int read(void* destination, unsigned int size); // +12
    virtual void slot10();
    virtual void slot14();
    virtual bool seek(long offset, bool relative); // +24
    virtual void slot1c();
    virtual long getSize() const; // +32
    virtual long getPos() const;  // +36
    virtual void slot28();
    virtual void slot2c();
    virtual void slot30();
    virtual void slot34();
    virtual void slot38();
    virtual bool isOpen() const; // +60
};
}
}

class FileStream {
public:
    virtual ~FileStream();
    virtual void Close(); // +8
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;

    bool IsValid() const;
    int Size();
    bool Open(const char* name, int flags);
    bool Create(const char* name);

private:
    bool isOpen;                         // +4
    glf::FileStream file;                // +8
    glitch::io::IReadFile* alternateFile; // +0x570
};

int FileStream::Size()
{
    if (alternateFile) return alternateFile->getSize();
    return file.GetSize();
}

bool FileStream::IsValid() const
{
    if (alternateFile) return alternateFile->isOpen();
    return file.IsOpened();
}

int FileStream::Tell() const
{
    if (alternateFile) return alternateFile->getPos();
    return file.Tell();
}

int FileStream::Write(const void* source, int size)
{
    if (alternateFile) return 0;
    return file.Write(source, size);
}

int FileStream::Read(void* destination, int size)
{
    if (alternateFile) return alternateFile->read(destination, size);
    return file.Read(destination, size);
}

void FileStream::Close()
{
    if (isOpen) {
        if (alternateFile) {
            alternateFile->drop();
            alternateFile = 0;
        }
    }
    file.Close();
    isOpen = false;
}

bool FileStream::Create(const char* name)
{
    if (!Open(name, 32)) return false;
    Close();
    return true;
}
