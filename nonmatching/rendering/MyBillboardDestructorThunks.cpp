// Reconstructed from Miami retail assembly.
// MyBillboard's _ZTv0_n24_/_ZTv0_n12_ virtual-base destructor thunks for
// the complete-object (D1) and deleting (D0) destructors. Each thunk
// adjusts `this` by the vcall offset and calls the global D1 or D0.
// Only the four thunks are credited. Retail's D1 and D0 call GCC's
// CBillboardSceneNode D2 clone (.clone.4, VTT argument
// const-propagated), which this model cannot reproduce, so the D1 and D0
// built here are uncredited extras. The shape follows
// SunMoonBillboardSetup: CBillboardSceneNode with IBillboardSceneNode at
// +0 and ISceneNode at +4, IAttributeExchangingObject and
// IReferenceCounted as virtual bases. An undefined override keeps
// MyBillboard's vtable out of this object. Names are placeholders.

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete() {}
    int referenceCount;
};

namespace io {
class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes();
    virtual void deserializeAttributes();
    virtual ~IAttributeExchangingObject() {}
};
}

namespace scene {
class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual ~ISceneNode();
    unsigned char unknown4[0x12c - 4];
};

class IBillboardBase {
public:
    virtual void b0();
};

class IBillboardSceneNode : public IBillboardBase, public ISceneNode {
};

class CBillboardSceneNode : public IBillboardSceneNode {
public:
    virtual void c0();
    // Inline here so the uncredited D1/D2 call only ISceneNode's D2, a
    // retail global, instead of a CBillboardSceneNode D2.
    virtual ~CBillboardSceneNode() {}
    unsigned char unknown130[0x1e8 - 0x130];
};
}
}

class MyBillboard : public glitch::scene::CBillboardSceneNode {
public:
    virtual void c0();   // key function placeholder, defined elsewhere
    virtual ~MyBillboard();

    float billboardSize[2];   // +0x1e8
    float offset[3];          // +0x1f0
};

// Weak like retail's inline destructor, but out of line so that GCC gives
// each thunk its own section.
__attribute__((weak)) MyBillboard::~MyBillboard()
{
}
