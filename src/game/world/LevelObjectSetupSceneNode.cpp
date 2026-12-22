// Reconstructed from Miami retail assembly.
// The default setup returns the unmanaged-node release callback.

namespace glitch {
namespace scene {
class ISceneNode;
} // namespace scene
} // namespace glitch

typedef void (*SceneNodeCallback)(int, glitch::scene::ISceneNode*, int, void**);

void LevelObjectUnsetupSceneNode(int id, glitch::scene::ISceneNode* node, int count,
                                 void** parameters);

class LevelObject {
public:
    SceneNodeCallback setupSceneNode(int id, glitch::scene::ISceneNode* node, int count,
                                     void** parameters);
};

SceneNodeCallback LevelObject::setupSceneNode(int id, glitch::scene::ISceneNode* node,
                                              int count, void** parameters)
{
    return LevelObjectUnsetupSceneNode;
}
