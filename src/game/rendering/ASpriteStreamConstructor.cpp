// Adapted from WCH src/game/rendering/ASprite.cpp ASprite::ASprite(IFileStream*).
// ASprite stream constructors (C1, C2). The constructor:
// 1. saves the stream position;
// 2. rewinds;
// 3. reads the whole stream into a buffer from CustomAlloc (the retail
//    allocation records the original source path and line 347);
// 4. restores the position;
// 5. passes the buffer to _setPtr().
// IFileStream slot numbers come from the retail call offsets. The 64-bit
// size, seek and tell match the register pairs in retail. Slots that are
// not used here are placeholders.

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

class IFileStream {
public:
    virtual ~IFileStream();
    virtual unsigned long long size();
    virtual void slot3();
    virtual void slot4();
    virtual int read(void* buffer, unsigned long long count);
    virtual void slot6();
    virtual void seek(unsigned long long position);
    virtual unsigned long long tell();
};

namespace glitch { namespace video { class ITexture; } }

class ASprite {
public:
    ASprite(IFileStream* stream);
    virtual ~ASprite();
    void _setPtr(unsigned char* bytes);

    unsigned char* data;                   // +4
    bool ownsData;                         // +8
    glitch::video::ITexture* texture;      // +12
    unsigned char unknown16[16];
    bool unknown32;                        // +32
    bool unknown33;                        // +33
    int unknown36;                         // +36
    int unknown40;                         // +40
    int unknown44;                         // +44
    int unknown48;                         // +48
};

ASprite::ASprite(IFileStream* stream)
    : data(0), ownsData(true), texture(0), unknown32(false), unknown33(true),
      unknown36(0), unknown40(0), unknown44(-1), unknown48(-1)
{
    unsigned long long savedPosition = stream->tell();
    stream->seek(0);
    unsigned char* bytes = static_cast<unsigned char*>(CustomAlloc(
        static_cast<unsigned int>(stream->size()),
        "..\\..\\..\\project_vs2008/..\\sources\\Data\\ASprite\\ASprite.cpp", 347, 2));
    stream->read(bytes, stream->size());
    stream->seek(savedPosition);
    _setPtr(bytes);
}
