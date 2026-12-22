// Reconstructed from Miami retail assembly.
// CLightFactory::createMorph (CGameFactory.cpp) builds a 68-byte
// CCarMorphingMesh through the tagged allocator and returns it in an
// intrusive_ptr.

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

inline void* operator new(unsigned int size, const char* source, int line, int category)
{
    return CustomAlloc(size, source, line, category);
}

namespace glitch {
class IReferenceCounted {
public:
    void grab() const { ++ReferenceCounter; }
    bool drop() const;

private:
    void* vtable;
    mutable int ReferenceCounter;
};

namespace video { class IVideoDriver; }
namespace collada {
class CColladaDatabase;
struct SController;
class CRootSceneNode;
}
}

namespace boost {
template<class T>
class intrusive_ptr {
public:
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            px->grab();
    }
    intrusive_ptr(const intrusive_ptr& other);
    ~intrusive_ptr();

private:
    T* px;
};
}

static const char gameFactorySource[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Utils\\CGameFactory.cpp";

class CCarMorphingMesh : public glitch::IReferenceCounted {
public:
    CCarMorphingMesh(const glitch::collada::CColladaDatabase& database,
                     glitch::video::IVideoDriver* driver,
                     glitch::collada::SController& controller,
                     glitch::collada::CRootSceneNode* root);

private:
    unsigned char storage[60];
};

class CLightFactory {
public:
    boost::intrusive_ptr<CCarMorphingMesh> createMorph(const glitch::collada::CColladaDatabase& database,
                                                       glitch::video::IVideoDriver* driver,
                                                       glitch::collada::SController* controller,
                                                       glitch::collada::CRootSceneNode* root);
};

boost::intrusive_ptr<CCarMorphingMesh> CLightFactory::createMorph(
    const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
    glitch::collada::SController* controller, glitch::collada::CRootSceneNode* root)
{
    return new (gameFactorySource, 256, 1) CCarMorphingMesh(database, driver, *controller, root);
}
