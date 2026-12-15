// Reconstructed from Miami retail assembly.
// IFileStreamGlf adapts a glitch::io::IReadFile (+4) to the 64-bit
// IStreamBase-style interface; results are sign-extended to 64 bits.
// Methods are modelled non-virtually; the vtable is outside this unit.

namespace glitch { namespace io {
class IReadFile {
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
};
} }

class IFileStream {
public:
    virtual ~IFileStream(); // deleting destructor at +4
};

class IFileStreamGlf {
public:
    long long size() const;
    bool canRead() const;
    long long read(unsigned char* destination, unsigned long long size);
    long long write(const unsigned char* source, unsigned long long size);
    bool seek(unsigned long long position);
    long long tell() const;

private:
    const void* vtable;              // +0
    glitch::io::IReadFile* file;     // +4
};

class FileSystemGlf {
public:
    void closeFile(IFileStream*& stream);
};

long long IFileStreamGlf::size() const
{
    return file->getSize();
}

bool IFileStreamGlf::canRead() const
{
    return true;
}

long long IFileStreamGlf::read(unsigned char* destination, unsigned long long size)
{
    return file->read(destination, size);
}

long long IFileStreamGlf::write(const unsigned char*, unsigned long long)
{
    return 0;
}

bool IFileStreamGlf::seek(unsigned long long position)
{
    return file->seek(position, false);
}

long long IFileStreamGlf::tell() const
{
    return file->getPos();
}

void FileSystemGlf::closeFile(IFileStream*& stream)
{
    delete stream;
    stream = 0;
}
