// Reconstructed from Miami retail assembly.
//
// Constructors only. The CLightFactory key function is defined elsewhere, so
// the vtable and the header-inline destructors stay external.

namespace glitch {
namespace scene { class ISceneNode; }
namespace collada {
class CColladaDatabase;
class CColladaFactory {
public:
    CColladaFactory() {}
    virtual ~CColladaFactory();
    virtual glitch::scene::ISceneNode* createScene(const CColladaDatabase& database);
};
}
}

void operator delete(void*) throw();

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    CLightFactory(bool morph);
    virtual ~CLightFactory() {}
    virtual glitch::scene::ISceneNode* createScene(const glitch::collada::CColladaDatabase& database);

private:
    bool m_morph; // +4
};

CLightFactory::CLightFactory(bool morph)
    : m_morph(morph)
{
}
