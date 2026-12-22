// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: scene nodes derive virtually from
// IReferenceCounted; remove() is ISceneNode vtable slot 26 (+104). The
// billboard node keeps ISceneNode at +4 behind a primary base that brings
// an earlier virtual base. Unnamed slots and bases are placeholders.

namespace glitch {
class IReferenceCounted {
public:
    void drop() const;

private:
    int referenceCount;
};

namespace scene {
class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25();
    virtual void remove(); // +104
};

class IBillboardPrimaryBase {
public:
    virtual void primarySlot0();
};

class IBillboardVirtualBase {
public:
    virtual void virtualSlot0();
};

class IBillboardPrimary : public virtual IBillboardVirtualBase, public IBillboardPrimaryBase {
};

class CBillboardSceneNode : public IBillboardPrimary, public ISceneNode {
};
} // namespace scene
} // namespace glitch

template<class T> void DropZ(T*& node)
{
    if (node) {
        node->remove();
        node->drop();
        node = 0;
    }
}

template void DropZ<glitch::scene::ISceneNode>(glitch::scene::ISceneNode*& node);
template void DropZ<glitch::scene::CBillboardSceneNode>(glitch::scene::CBillboardSceneNode*& node);
