// Reconstructed from Miami retail assembly.
// MyBillboard::setPositionHack: refresh the followed node's absolute
// transform, place the billboard at that absolute position plus the stored
// offset, then refresh the billboard itself. Both virtual calls go through
// the ISceneNode subobject at +4. Vtable slot 41 (+0xa4) takes the new
// position; slot 46 (+0xb8) takes a bool (passed true); slot names are
// inferred from use.

namespace glitch {
namespace core {
template <typename T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    T X;
    T Y;
    T Z;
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
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40();
    virtual void setPosition(const core::vector3d<float>& position);   // slot 41
    virtual void slot42(); virtual void slot43(); virtual void slot44(); virtual void slot45();
    virtual void updateAbsolutePosition(bool recursive);               // slot 46

    core::vector3d<float> getAbsolutePosition() const;
};
}
}

class BillboardPrimaryBase {
public:
    virtual void primarySlot0();
};

struct BillboardFollowTarget {
    unsigned char unknown0[0xe4];
    glitch::scene::ISceneNode* node;   // +0xe4
};

class MyBillboard : public BillboardPrimaryBase, public glitch::scene::ISceneNode {
public:
    void setPositionHack();

    unsigned char unknown8[0x114 - 8];
    BillboardFollowTarget* target;               // +0x114
    unsigned char unknown118[0x1f0 - 0x118];
    glitch::core::vector3d<float> offset;        // +0x1f0
};

void MyBillboard::setPositionHack()
{
    target->node->updateAbsolutePosition(true);
    const glitch::core::vector3d<float> absolute = target->node->getAbsolutePosition();
    const glitch::core::vector3d<float> position = absolute + offset;
    setPosition(position);
    updateAbsolutePosition(true);
}
