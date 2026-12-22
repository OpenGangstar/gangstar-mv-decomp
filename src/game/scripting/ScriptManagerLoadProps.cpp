// Miami ScriptManager::loadProps reconstruction (retail assembly).

class IStreamBase;

class StreamReader {
public:
    template<class T> static void readAs(IStreamBase* stream, T* value);
};

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new[](unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

template<class T> inline void FromLittleEndian(T& value)
{
    int probe = 1;
    if (*reinterpret_cast<unsigned char*>(&probe) == 0) {
        unsigned char* first = reinterpret_cast<unsigned char*>(&value);
        unsigned char* last = first + sizeof(T) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

template<class T> inline void ReadField(IStreamBase* stream, T& value)
{
    StreamReader::readAs(stream, &value);
    FromLittleEndian(value);
}

class FileSystemBase {
public:
    static FileSystemBase* s_fileSystemBase;

    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void close(IStreamBase*& stream);           // +20
    virtual void unknownSlot6();
    virtual IStreamBase* open(const char* filename);    // +28
};

namespace glitch {
namespace video {
class IVideoDriver;
}
namespace scene {
class ISceneNode;
}
namespace collada {
class CColladaFactory;
class CColladaDatabase {
public:
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file,
                                             CColladaFactory* factory);
};
}
}

class CLightFactory {
public:
    static glitch::collada::CColladaFactory* getInstance();
};

class IDevice {
public:
    unsigned char unknown00[16];
    glitch::video::IVideoDriver* driver;    // +16
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179bc];
    IDevice* device;                        // +0x179bc
};

namespace Data {

class Prop {
public:
    Prop() : name(0), file(0), parent(0) {}
    virtual ~Prop();
    void read(IStreamBase* stream);

    int unknown04;
    const char* name;                       // +8
    int nameLength;
    const char* file;                       // +16
    int fileLength;
    const char* parent;                     // +24
};

}

class Prop {
public:
    Prop() : node(0), name(0), parent(0) {}
    Prop(glitch::scene::ISceneNode* node, const char* name, const char* parent);
    ~Prop() {}
    Prop& operator=(const Prop& other);

    glitch::scene::ISceneNode* node;
    const char* name;
    const char* parent;
};

static const char propsFile[] = "./Props.pyarray";
static const char scriptManagerFile[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\ScriptManager.cpp";

class ScriptManager {
public:
    void loadProps();

private:
    unsigned char unknown000[804];
    Prop* props;                            // +804
};

void ScriptManager::loadProps()
{
    glitch::video::IVideoDriver* driver = Application::GetInstance()->device->driver;
    Data::Prop data;
    IStreamBase* stream = FileSystemBase::s_fileSystemBase->open(propsFile);
    int count;
    ReadField(stream, count);
    props = new (scriptManagerFile, 575, 2) Prop[count];
    for (int i = 0; i < count; ++i) {
        data.read(stream);
        glitch::scene::ISceneNode* node = glitch::collada::CColladaDatabase::constructScene(
            driver, data.file, CLightFactory::getInstance());
        props[i] = Prop(node, data.name, data.parent);
    }
    FileSystemBase::s_fileSystemBase->close(stream);
}
