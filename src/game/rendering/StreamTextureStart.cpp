// Reconstructed from Miami retail assembly.
// CStreamTexture::Start: open the texture file (the night name when the
// night variant is active), grow the shared file buffer when needed, and
// compute how many bytes the stream will produce. Compressed formats
// produce a header (52 bytes for PVRTC, 12 for ATC) plus the 11 mip levels
// of a 1024x1024 texture; otherwise the file is read as is. Then it starts
// an asynchronous read of the whole file into the shared buffer. Member
// names are inferred from use.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

// The retail allocations record the original source path.
#define STREAM_TEXTURE_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CStreamTexture.cpp"

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

struct ShortString {
    const char* c_str() const { return endOfStorage == staticBuffer + 16 ? staticBuffer : start; }
    union {
        char* start;
        char staticBuffer[16];
    };
    char* finish;
    char* endOfStorage;
};

namespace glitch {
namespace io {
class IReadFile;
typedef void (*ReadCallback)(int, int, IReadFile*, void*);

class IReadFile {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void readAsync(void* buffer, unsigned int size, ReadCallback callback,
                           void* userData);   // slot 4
    virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual unsigned int getSize();           // slot 8
    virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual bool isOpen();                    // slot 15
};

class CGlfReadFile : public IReadFile {
public:
    CGlfReadFile(const char* fileName);
    unsigned char storage[44 - 4];
};
}

namespace video {
enum E_PIXEL_FORMAT { EPF_UNKNOWN = 0x7fffffff };
namespace pixel_format {
unsigned int computeMipmapSizeInBytes(E_PIXEL_FORMAT format, unsigned int width,
                                      unsigned int height, unsigned char level, bool cube);
}
}
}

void ReadAsyncCallback(int status, int size, glitch::io::IReadFile* file, void* userData);

extern unsigned char* s_fileBuffer;
extern unsigned int s_fileBufferSize;
extern bool gUsePvrtc;
extern bool gUseAtc;
extern bool gTextureStreamBusy;

class CStreamTexture {
public:
    bool Start();

    glitch::io::IReadFile* file;                     // +0
    ShortString names[2];                            // +4 (day), +0x1c (night)
    unsigned char unknown34[0x38 - 0x34];
    unsigned int streamSize;                         // +0x38
    unsigned char unknown3c[0x60 - 0x3c];
    bool night;                                      // +0x60
    unsigned char unknown61[0x64 - 0x61];
    glitch::video::E_PIXEL_FORMAT format;            // +0x64
    unsigned char unknown68[0x74 - 0x68];
    int readPosition;                                // +0x74
};

bool CStreamTexture::Start()
{
    const char* path = (night ? names[1] : names[0]).c_str();
    file = new (STREAM_TEXTURE_SOURCE, 114, 1) glitch::io::CGlfReadFile(path);
    if (!file->isOpen())
        return false;

    const unsigned int size = file->getSize();
    if (!s_fileBuffer || size > s_fileBufferSize) {
        delete[] s_fileBuffer;
        s_fileBuffer = 0;
        s_fileBuffer = static_cast<unsigned char*>(CustomAlloc(size, STREAM_TEXTURE_SOURCE, 127, 2));
        s_fileBufferSize = size;
    }

    if (gUsePvrtc) {
        streamSize = 52;
        for (int level = 0; level < 11; ++level) {
            const unsigned int levelSize = glitch::video::pixel_format::computeMipmapSizeInBytes(
                format, 1024, 1024, level, false);
            streamSize += levelSize;
        }
    } else if (gUseAtc) {
        streamSize = 12;
        for (int level = 0; level < 11; ++level) {
            const unsigned int levelSize = glitch::video::pixel_format::computeMipmapSizeInBytes(
                format, 1024, 1024, level, false);
            streamSize += levelSize;
        }
    } else {
        streamSize = size;
    }

    gTextureStreamBusy = true;
    file->readAsync(s_fileBuffer, size, ReadAsyncCallback, file);
    readPosition = 0;
    return true;
}
