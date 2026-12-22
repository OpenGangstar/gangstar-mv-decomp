// Reconstructed from Miami retail assembly.
// CGameBillboardFactory::createScene allocates a CustomBillboardSceneNode
// (472 bytes) through the tagged allocator of CustomBillboardSceneNode.h.
// Retail binds it WEAK (inline header member).

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

inline void* operator new(unsigned int size, const char* source, int line, int category)
{
    return CustomAlloc(size, source, line, category);
}

namespace glitch {
namespace collada {
class CColladaDatabase;
struct SNode;
}
}

static const char customBillboardSceneNodeHeader[] =
    "..\\..\\..\\project_vs2008/..\\sources/Game/GLitchExtensions/CustomBillboardSceneNode.h";

class CustomBillboardSceneNode {
public:
    CustomBillboardSceneNode(const glitch::collada::CColladaDatabase& database,
                             glitch::collada::SNode* node);

private:
    unsigned char storage[472];
};

class CGameBillboardFactory {
public:
    CustomBillboardSceneNode* createScene(const glitch::collada::CColladaDatabase& database);
};

__attribute__((weak)) CustomBillboardSceneNode* CGameBillboardFactory::createScene(const glitch::collada::CColladaDatabase& database)
{
    return new (customBillboardSceneNodeHeader, 48, 1) CustomBillboardSceneNode(database, 0);
}
