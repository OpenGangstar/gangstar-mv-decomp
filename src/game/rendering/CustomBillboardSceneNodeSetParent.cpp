// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/CustomBillboardSceneNode.cpp:64. See src/game/world/WCH-LICENSE.txt.

namespace glitch {
namespace scene {

class ISceneNode {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void setVisible(bool visible); // vtable +0x48
};

}
}

class CustomBillboardSceneNode : public glitch::scene::ISceneNode {
public:
    void setParent(glitch::scene::ISceneNode* parent);

private:
    void activateAnimation() { animationActive = true; }

    unsigned char unknown004[0x1b8 - 4];
    glitch::scene::ISceneNode* billboardParent; // +0x1b8
    bool animationActive;                       // +0x1bc
};

void CustomBillboardSceneNode::setParent(glitch::scene::ISceneNode* parent)
{
    if (parent) {
        if (billboardParent != parent) {
            billboardParent = parent;
            activateAnimation();
            setVisible(true);
        }
    } else {
        billboardParent = 0;
        setVisible(false);
    }
}
