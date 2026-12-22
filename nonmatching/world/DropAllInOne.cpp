// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: scene nodes keep an intrusive child list at +244
// whose hook sits at +4 in each child; vtable slots 18 (+72) setVisible,
// 49 (+196) and 50 (+200, all-in-one info) are used. Unnamed slots are
// placeholders.

namespace glitch {
class IReferenceCounted {
public:
    void drop() const;

private:
    int referenceCount;
};

namespace scene {
struct ChildHook {
    ChildHook* next;
    ChildHook* previous;
};

struct AllInOneState {
    bool active;
};

class ISceneNode : public virtual IReferenceCounted, public ChildHook {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17();
    virtual void setVisible(bool visible); // +72
    virtual void slot19(); virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual void slot23(); virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31(); virtual void slot32(); virtual void slot33(); virtual void slot34();
    virtual void slot35(); virtual void slot36(); virtual void slot37(); virtual void slot38();
    virtual void slot39(); virtual void slot40(); virtual void slot41(); virtual void slot42();
    virtual void slot43(); virtual void slot44(); virtual void slot45(); virtual void slot46();
    virtual void slot47(); virtual void slot48();
    virtual void setAllInOne(void* info);        // +196
    virtual AllInOneState* getAllInOne();        // +200

    unsigned char unknown12[232];
    ChildHook children; // +244
};
} // namespace scene
} // namespace glitch

bool dropAllInOne(glitch::scene::ISceneNode* node)
{
    if (!node)
        return false;
    if (node->getAllInOne()) {
        for (glitch::scene::ChildHook* hook = node->children.next; hook != &node->children;
             hook = hook->next) {
            glitch::scene::ISceneNode* child = static_cast<glitch::scene::ISceneNode*>(hook);
            glitch::scene::AllInOneState* state = child->getAllInOne();
            if (state) {
                child->setAllInOne(0);
                child->setVisible(false);
                node->drop();
                state->active = false;
                return true;
            }
        }
    }
    node->drop();
    return false;
}
