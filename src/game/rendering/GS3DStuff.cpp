// Adapted from OpenGangstar/gangstar-wch-decomp, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/GS3DStuff.cpp.
namespace glitch {
namespace scene {
class ISceneNode;
}
}

// Partial declaration for this layout-independent static function.
class GS3DStuff {
public:
    static glitch::scene::ISceneNode* OptimizeHierarchy(glitch::scene::ISceneNode*);
};

glitch::scene::ISceneNode* GS3DStuff::OptimizeHierarchy(glitch::scene::ISceneNode*)
{
    return 0;
}
