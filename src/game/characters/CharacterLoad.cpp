// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only: the vector stands in for the engine's
// std::vector with a GlitchFree-backed allocator.

void GlitchFree(void* pointer);

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
namespace core {
template<class T, memory::E_MEMORY_HINT Hint = memory::EMH_DEFAULT> class SAllocator {
};
}
namespace collada { class CColladaFactory; }
}

namespace std {
template<class T, class Allocator> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            GlitchFree(start);
    }

    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

namespace glitch {
namespace scene {
enum E_SCENE_NODE_TYPE { ESNT_DAE_SKIN = 0x73656164 };

class ISceneNode;
struct ISceneNodeDispatch {
    void* unknown0[53];
    void (*setAnimationFlags)(ISceneNode*, int); // +212
};

class ISceneNode {
public:
    void getSceneNodesFromType(E_SCENE_NODE_TYPE type,
        std::vector<ISceneNode*, core::SAllocator<ISceneNode*> >& nodes);

    const ISceneNodeDispatch* dispatch;
};
}
}

namespace Structs { struct GameObjectBasic; }

class LevelObject {
public:
    void Load(const Structs::GameObjectBasic& basic, glitch::collada::CColladaFactory* factory);

protected:
    const void* dispatch;
    unsigned char unknown4[0x10 - 0x4];
    glitch::scene::ISceneNode* sceneNode; // +16
};

class Character : public LevelObject {
public:
    void Load(const Structs::GameObjectBasic& basic, glitch::collada::CColladaFactory* factory);
};

void Character::Load(const Structs::GameObjectBasic& basic, glitch::collada::CColladaFactory* factory)
{
    LevelObject::Load(basic, factory);
    if (sceneNode) {
        std::vector<glitch::scene::ISceneNode*, glitch::core::SAllocator<glitch::scene::ISceneNode*> > nodes;
        sceneNode->getSceneNodesFromType(glitch::scene::ESNT_DAE_SKIN, nodes);
        for (int i = 0; i < nodes.size(); ++i)
            nodes[i]->dispatch->setAnimationFlags(nodes[i], 150);
    }
}
