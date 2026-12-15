// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp:71. See src/game/world/WCH-LICENSE.txt.
// Miami routes menu file callbacks through glitch::io::IReadFile; the
// write callback is a stub.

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

int fs_write_func(const void*, int, void*)
{
    return 0;
}

int fs_tell_func(const void* handle)
{
    return static_cast<const glitch::io::IReadFile*>(handle)->getPos();
}
