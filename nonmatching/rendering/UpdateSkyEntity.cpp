// Reconstructed from Miami retail assembly.
// UpdateSkyEntity: place a sky entity 1000 units from the origin, in the
// direction of the anchor node's parent. The optional billboard scene node
// is reparented under the scene manager node at +0xe4 when needed and moved
// there. The optional MyBillboard keeps that direction as its offset, is
// placed relative to the +0xe4 node's absolute position, and is resized by
// the parent's scale X (vtable slot 36). Slot names are inferred from use.

namespace glitch {
namespace core {
template <typename T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T>& operator+=(const vector3d<T>& other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d<T>& operator*=(const T value)
    {
        X *= value;
        Y *= value;
        Z *= value;
        return *this;
    }
    vector3d<T>& normalize();
    T X;
    T Y;
    T Z;
};

template <typename T>
struct dimension2d {
    dimension2d(T width, T height) : Width(width), Height(height) {}
    T Width;
    T Height;
};
}

namespace scene {
class ISceneNode {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual void addChild(ISceneNode* child);                           // slot 23
    virtual void slot24(); virtual void slot25();
    virtual void remove();                                              // slot 26
    virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31(); virtual void slot32(); virtual void slot33(); virtual void slot34();
    virtual void slot35();
    virtual const core::vector3d<float>& getScale() const;              // slot 36
    virtual void slot37(); virtual void slot38(); virtual void slot39(); virtual void slot40();
    virtual void setPosition(const core::vector3d<float>& position);    // slot 41

    ISceneNode* getParent() const;
    core::vector3d<float> getAbsolutePosition() const;
};

class BillboardPrimaryBase {
public:
    virtual void primarySlot0();
    virtual void primarySlot1();
    virtual void setSize(const core::dimension2d<float>& size);         // slot 2
};

class CBillboardSceneNode : public BillboardPrimaryBase, public ISceneNode {
};

class CSceneManager {
public:
    ISceneNode* getSkyParent() const { return skyParent; }
private:
    unsigned char unknown0[0xe4];
    ISceneNode* skyParent;   // +0xe4
};
}
}

class MyBillboard : public glitch::scene::BillboardPrimaryBase, public glitch::scene::ISceneNode {
public:
    unsigned char unknown8[0x1e8 - 8];
    glitch::core::dimension2d<float> baseSize;   // +0x1e8
    glitch::core::vector3d<float> offset;        // +0x1f0
};

void UpdateSkyEntity(glitch::scene::CSceneManager* sceneManager, MyBillboard* billboard,
                     glitch::scene::ISceneNode* anchor,
                     glitch::scene::CBillboardSceneNode* billboardNode)
{
    if (!anchor || !anchor->getParent())
        return;

    glitch::core::vector3d<float> position = anchor->getParent()->getAbsolutePosition();
    const float scale = anchor->getParent()->getScale().X;
    position.normalize();
    position *= 1000.0f;

    glitch::scene::ISceneNode* skyParent = sceneManager->getSkyParent();
    if (billboardNode) {
        glitch::scene::ISceneNode* node = billboardNode;
        if (node->getParent() != skyParent) {
            node->remove();
            skyParent->addChild(node);
        }
        node->setPosition(position);
    }

    const glitch::core::vector3d<float> origin = sceneManager->getSkyParent()->getAbsolutePosition();
    if (billboard) {
        billboard->offset = position;
        position += origin;
        billboard->setPosition(position);
        billboard->setSize(glitch::core::dimension2d<float>(scale * billboard->baseSize.Width,
                                                             scale * billboard->baseSize.Height));
    }
}
