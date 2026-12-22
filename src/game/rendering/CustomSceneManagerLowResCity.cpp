// Reconstructed from Miami retail assembly.
// CCustomSceneManager::getLowResCitySceneManager lazily creates the 704-byte
// low-resolution city scene manager, sharing this manager's driver, file
// system, cursor control, mesh cache and GUI environment.

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

inline void* operator new(unsigned int size, const char* source, int line, int category)
{
    return CustomAlloc(size, source, line, category);
}

namespace boost {
template<class T>
class intrusive_ptr {
private:
    T* px;
};
}

namespace glitch {
namespace video { class IVideoDriver; }
namespace io { class IFileSystem; }
namespace gui { class ICursorControl; class IGUIEnvironment; }
namespace scene { class IMeshCache; }
}

static const char customSceneManagerSource[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CCustomSceneManager.cpp";

class CLowResCitySceneManager {
public:
    CLowResCitySceneManager(glitch::video::IVideoDriver* driver,
                            const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                            glitch::gui::ICursorControl* cursorControl,
                            glitch::scene::IMeshCache* meshCache,
                            glitch::gui::IGUIEnvironment* guiEnvironment);

private:
    unsigned char storage[704];
};

class CCustomSceneManager {
public:
    CLowResCitySceneManager* getLowResCitySceneManager();

private:
    unsigned char unknown0[20];
    glitch::video::IVideoDriver* Driver;                       // +20
    unsigned char unknown24[8];
    boost::intrusive_ptr<glitch::io::IFileSystem> FileSystem;  // +32
    glitch::gui::IGUIEnvironment* GUIEnvironment;              // +36
    glitch::gui::ICursorControl* CursorControl;                // +40
    unsigned char unknown44[324];
    glitch::scene::IMeshCache* MeshCache;                      // +368
    unsigned char unknown372[280];
    CLowResCitySceneManager* m_lowResCity;                     // +652
};

CLowResCitySceneManager* CCustomSceneManager::getLowResCitySceneManager()
{
    if (!m_lowResCity)
        m_lowResCity = new (customSceneManagerSource, 337, 1)
            CLowResCitySceneManager(Driver, FileSystem, CursorControl, MeshCache, GUIEnvironment);
    return m_lowResCity;
}
