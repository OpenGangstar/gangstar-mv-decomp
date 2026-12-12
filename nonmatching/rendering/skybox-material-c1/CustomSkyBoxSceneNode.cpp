// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/CustomSkyBoxSceneNode.cpp and .h.
// License retained in WCH-LICENSE.txt.

namespace glitch {
namespace core {
template<class T> class aabbox3d;
}
}

// Partial address model. The bounding box type follows WCH. The adjacent
// material addresses do not establish the type of either four-byte slot.
class CustomSkyBoxSceneNode {
public:
    int getType() const;
    const glitch::core::aabbox3d<float>& getBoundingBox() const;
    void* getMaterial(unsigned int index);
    unsigned int getMaterialCount() const;

private:
    unsigned char unknown[0x540];
    unsigned int boundingBoxStorage[6];
    unsigned int otherMaterialSlot;
    unsigned int firstMaterialSlot;
};

int __attribute__((weak)) CustomSkyBoxSceneNode::getType() const
{
    return 's' | ('k' << 8) | ('y' << 16) | ('_' << 24);
}

const glitch::core::aabbox3d<float>& CustomSkyBoxSceneNode::getBoundingBox() const
{
    return *reinterpret_cast<const glitch::core::aabbox3d<float>*>(boundingBoxStorage);
}

void* CustomSkyBoxSceneNode::getMaterial(unsigned int index)
{
    return index ? &otherMaterialSlot : &firstMaterialSlot;
}

unsigned int CustomSkyBoxSceneNode::getMaterialCount() const
{
    return 2;
}
