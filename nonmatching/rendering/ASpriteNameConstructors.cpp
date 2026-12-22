// Adapted from WCH ASprite.cpp at commit 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.
// Miami first tries the "_hi" variant of a .bsprite name, allocates the
// sprite data with CustomAlloc, and holds the texture in an intrusive_ptr.
// Uncalled virtuals are placeholders.

extern "C" char* strstr(const char* haystack, const char* needle);
extern "C" char* strncpy(char* destination, const char* source, unsigned int size);
extern "C" char* strcat(char* destination, const char* source);
extern "C" unsigned int strcspn(const char* string, const char* reject);

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    bool drop() const;

    int referenceCount;
};

namespace video {
class ITexture : public IReferenceCounted {
};
} // namespace video
} // namespace glitch

namespace boost {
template<class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            ++px->referenceCount;
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            ++px->referenceCount;
    }
    ~intrusive_ptr()
    {
        if (px)
            px->drop();
    }
    // Out of line in retail (weak copy at 0x363e24).
    intrusive_ptr& operator=(const intrusive_ptr& other);
    intrusive_ptr& operator=(T* p)
    {
        intrusive_ptr(p).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* temporary = px;
        px = other.px;
        other.px = temporary;
    }
    operator bool() const
    {
        return px != 0;
    }

    T* px;
};
} // namespace boost

namespace glitch {
namespace video {
class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char* name, const char* alias = 0);
    void removeTexture(boost::intrusive_ptr<ITexture>& texture);
};

class IVideoDriver {
public:
    unsigned char unknown0[224];
    CTextureManager* textureManager; // +224
};
} // namespace video
} // namespace glitch

class IFileStream : public glitch::IReferenceCounted {
public:
    virtual void slot2();
    virtual int read(void* buffer, int size); // +12
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual int size(); // +32
};

class IFileSystem {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual IFileStream* open(const char* name); // +12
};

class IrrlichtDevice {
public:
    unsigned char unknown0[16];
    glitch::video::IVideoDriver* videoDriver; // +16
    unsigned char unknown20[32];
    IFileSystem* fileSystem; // +52
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    IrrlichtDevice* device; // +0x179bc
};

class ASprite {
public:
    ASprite(const char* name);
    virtual ~ASprite();
    void _setPtr(unsigned char* bytes);

    unsigned char* data; // +4
    bool ownsData; // +8
    boost::intrusive_ptr<glitch::video::ITexture> texture; // +12
    unsigned char unknown16[16];
    bool unknown32;
    bool unknown33;
    int unknown36;
    int unknown40;
    int unknown44;
    int unknown48;
};

ASprite::ASprite(const char* name)
    : data(0), ownsData(true), texture(), unknown32(false), unknown33(true),
      unknown36(0), unknown40(0), unknown44(-1), unknown48(-1)
{
    char path[256];
    const char* suffix = strstr(name, ".bsprite");
    if (suffix) {
        const int length = suffix - name;
        strncpy(path, name, length);
        path[length] = 0;
        strcat(path, "_hi.bsprite");
    }

    Application* app = Application::GetInstance();
    IFileStream* stream = app->device->fileSystem->open(name);
    if (!stream->size())
        stream = Application::GetInstance()->device->fileSystem->open(path);

    char textureName[80];
    int terminator;
    int third;
    int second;
    int first;
    if (stream) {
        unsigned char* bytes = static_cast<unsigned char*>(CustomAlloc(
            stream->size(), "..\\..\\..\\project_vs2008/..\\sources\\Data\\ASprite\\ASprite.cpp", 274, 2));
        stream->read(bytes, stream->size());
        stream->drop();
        _setPtr(bytes);

        if (texture) {
            app->device->videoDriver->textureManager->removeTexture(texture);
            texture = 0;
        }

        const int length = strcspn(name + 1, ".");
        const int extension = length + 1;
        if (extension >= 0) {
            int i = 0;
            do {
                textureName[i] = name[i];
                ++i;
            } while (i != length + 2);
        }
        first = extension + 1;
        second = extension + 2;
        third = extension + 3;
        terminator = extension + 4;
        textureName[first] = 'b';
        textureName[second] = 'm';
        textureName[third] = 'p';
        textureName[terminator] = 0;
        boost::intrusive_ptr<glitch::video::ITexture> loaded =
            app->device->videoDriver->textureManager->getTexture(textureName);
        boost::intrusive_ptr<glitch::video::ITexture>(loaded).swap(texture);
    }
    if (!texture) {
        textureName[first] = 'p';
        textureName[second] = 'n';
        textureName[third] = 'g';
        textureName[terminator] = 0;
        texture = app->device->videoDriver->textureManager->getTexture(textureName);
        if (!texture) {
            textureName[first] = 't';
            textureName[second] = 'g';
            textureName[third] = 'a';
            textureName[terminator] = 0;
            texture = app->device->videoDriver->textureManager->getTexture(textureName);
            if (!texture) {
                textureName[first] = 'p';
                textureName[second] = 's';
                textureName[third] = 'd';
                textureName[terminator] = 0;
                texture = app->device->videoDriver->textureManager->getTexture(textureName);
            }
        }
    }
}
