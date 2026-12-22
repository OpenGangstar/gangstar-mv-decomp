// Reconstructed from Miami retail assembly.
// CCustomIrrFactor::createSceneManager is an inline member of
// CCustomIrrFactory.h (retail binds it WEAK): it allocates a 684-byte
// CCustomSceneManager through the tagged allocator, without a mesh cache.

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

inline void* operator new(unsigned int size, const char* source, int line, int category)
{
    return CustomAlloc(size, source, line, category);
}

namespace boost {
template<class T> class intrusive_ptr;
}

namespace glitch {
namespace video { class IVideoDriver; }
namespace io { class IFileSystem; }
namespace gui { class ICursorControl; class IGUIEnvironment; }
namespace scene { class IMeshCache; }
}

static const char customIrrFactoryHeader[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\/CCustomIrrFactory.h";

class CCustomSceneManager {
public:
    CCustomSceneManager(glitch::video::IVideoDriver* driver,
                        const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                        glitch::gui::ICursorControl* cursorControl,
                        glitch::scene::IMeshCache* meshCache,
                        glitch::gui::IGUIEnvironment* guiEnvironment);

private:
    unsigned char storage[684];
};

class CCustomIrrFactor {
public:
    CCustomSceneManager* createSceneManager(glitch::video::IVideoDriver* driver,
                                            const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                                            glitch::gui::ICursorControl* cursorControl,
                                            glitch::gui::IGUIEnvironment* guiEnvironment);
};

__attribute__((weak)) CCustomSceneManager* CCustomIrrFactor::createSceneManager(
    glitch::video::IVideoDriver* driver,
    const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
    glitch::gui::ICursorControl* cursorControl,
    glitch::gui::IGUIEnvironment* guiEnvironment)
{
    return new (customIrrFactoryHeader, 18, 1)
        CCustomSceneManager(driver, fileSystem, cursorControl, 0, guiEnvironment);
}
