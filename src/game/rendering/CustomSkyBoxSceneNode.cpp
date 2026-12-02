// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/CustomSkyBoxSceneNode.cpp.
// License retained in WCH-LICENSE.txt.

// Partial declaration for a layout-independent body. The reference declares
// a virtual int return; the full inheritance and enum identity remain unknown.
class CustomSkyBoxSceneNode {
public:
    int getType() const;
};

int __attribute__((weak)) CustomSkyBoxSceneNode::getType() const
{
    return 's' | ('k' << 8) | ('y' << 16) | ('_' << 24);
}
