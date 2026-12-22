// Reconstructed from Miami retail assembly.
// CustomBillboardSceneNode constructors (C1, C2). The glitch chain is
// ISceneNode (IAttributeExchangingObject as a nearly empty virtual primary
// base, IReferenceCounted at +0x1d0 virtually), then CEmptySceneNode,
// collada::CSceneNode, collada::CRootSceneNode, then this class. Retail VTT
// sizes (5, 8, 11, 14 and 17 entries) and 300-byte vtables at every level
// fix the shape. The constructor clears two flags (+0x1bc, +0x1bd) and four
// words (+0x1c0..+0x1cc), stores the collada node (+0x150) and detaches
// itself with setParent(0), which is called directly inside the
// constructor. The inline IReferenceCounted constructor emits the weak
// IReferenceCounted vtable and functions here. Slot and member names are
// placeholders.

namespace glitch {
struct SReferenceCount {
    SReferenceCount() : referenceCount(1) {}
    int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete() {}
};

namespace io {
class IAttributes;
class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes* out) const {}
    virtual void deserializeAttributes(IAttributes* in) {}
    virtual ~IAttributeExchangingObject() {}
};
}

namespace scene {
class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual void setParent(ISceneNode* parent);
    virtual void s1();
    virtual void s2();
    virtual void s3();
    virtual void s4();
    virtual void s5();
    virtual void s6();
    virtual void s7();
    virtual void s8();
    virtual void s9();
    virtual void s10();
    virtual void s11();
    virtual void s12();
    virtual void s13();
    virtual void s14();
    virtual void s15();
    virtual void s16();
    virtual void s17();
    virtual void s18();
    virtual void s19();
    virtual void s20();
    virtual void s21();
    virtual void s22();
    virtual void s23();
    virtual void s24();
    virtual void s25();
    virtual void s26();
    virtual void s27();
    virtual void s28();
    virtual void s29();
    virtual void s30();
    virtual void s31();
    virtual void s32();
    virtual void s33();
    virtual void s34();
    virtual void s35();
    virtual void s36();
    virtual void s37();
    virtual void s38();
    virtual void s39();
    virtual void s40();
    virtual void s41();
    virtual void s42();
    virtual void s43();
    virtual void s44();
    virtual void s45();
    virtual void s46();
    virtual void s47();
    virtual void s48();
    virtual void s49();
    virtual void s50();
    virtual void s51();
    virtual void s52();
    virtual void s53();
    virtual void s54();
    virtual void s55();
    virtual void s56();
};

class CEmptySceneNode : public ISceneNode {
};
}

namespace collada {
class CColladaDatabase;
struct SNode;

class CSceneNode : public scene::CEmptySceneNode {
public:
    unsigned char unknown4[0x150 - 4];
    SNode* node;   // +0x150
    unsigned char unknown154[0x1bc - 0x154];
};

class CRootSceneNode : public CSceneNode {
public:
    CRootSceneNode(const CColladaDatabase& database);
};
}
}

class CustomBillboardSceneNode : public glitch::collada::CRootSceneNode {
public:
    CustomBillboardSceneNode(const glitch::collada::CColladaDatabase& database, glitch::collada::SNode* node);
    virtual void setParent(glitch::scene::ISceneNode* parent);

    bool visible;        // +0x1bc
    bool attached;       // +0x1bd
    void* sunNode;       // +0x1c0
    void* moonNode;      // +0x1c4
    void* material;      // +0x1c8
    void* texture;       // +0x1cc
};

CustomBillboardSceneNode::CustomBillboardSceneNode(const glitch::collada::CColladaDatabase& database,
                                                   glitch::collada::SNode* node)
    : glitch::collada::CRootSceneNode(database), visible(false), attached(false), sunNode(0), moonNode(0),
      material(0), texture(0)
{
    this->node = node;
    setParent(0);
}
