// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/CustomSkyBoxSceneNode.cpp and .h.
// MIT notice retained in WCH-LICENSE.txt.

namespace glitch {
namespace core {
template<class T> class aabbox3d;
}
}

// Isolated partial layout. The reference type follows WCH. Miami establishes
// the bounding-box address but leaves the actual storage type uncertain.
class CustomSkyBoxSceneNode {
public:
    const glitch::core::aabbox3d<float>& getBoundingBox() const;
    unsigned int getMaterialCount() const;

private:
    unsigned char unknown[0x540];
    unsigned int boundingBoxStorage[6];
};

const glitch::core::aabbox3d<float>& CustomSkyBoxSceneNode::getBoundingBox() const
{
    return *reinterpret_cast<const glitch::core::aabbox3d<float>*>(boundingBoxStorage);
}

unsigned int CustomSkyBoxSceneNode::getMaterialCount() const
{
    return 2;
}
