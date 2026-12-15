// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp:59. See src/game/world/WCH-LICENSE.txt.
// Miami routes the menu file callbacks through glitch::io::IReadFile
// instead of stdio. Seek and close report -1 when positioned at the end.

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
};
}
}

int fs_close_func(void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    long position = file->getPos();
    long size = file->getSize();
    file->drop();
    return position == size ? -1 : 0;
}

int fs_get_eof_func(void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    return file->getPos() == file->getSize();
}

int fs_seek_to_end_func(void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    file->seek(file->getSize(), false);
    return -1;
}

int fs_seek_func(int offset, void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    file->seek(offset, false);
    return file->getPos() == file->getSize() ? -1 : 0;
}

int fs_read_func(void* destination, int length, void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    return file->read(destination, length);
}
