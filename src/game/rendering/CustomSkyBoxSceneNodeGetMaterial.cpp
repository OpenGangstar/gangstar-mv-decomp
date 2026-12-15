// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/CustomSkyBoxSceneNode.cpp:99. See src/game/world/WCH-LICENSE.txt.
// Miami keeps two material handles. Index 0 selects the second one (+0x55c);
// any other index selects the first (+0x558). Handle type is opaque here.

namespace glitch {
namespace video {
struct MaterialHandle { void* material; };
}
}

class CustomSkyBoxSceneNode {
public:
    glitch::video::MaterialHandle& getMaterial(unsigned int index);

private:
    unsigned char unknown000[0x558];
    glitch::video::MaterialHandle sideMaterial;  // +0x558
    glitch::video::MaterialHandle firstMaterial; // +0x55c
};

glitch::video::MaterialHandle& CustomSkyBoxSceneNode::getMaterial(unsigned int index)
{
    if (index == 0)
        return firstMaterial;
    return sideMaterial;
}
