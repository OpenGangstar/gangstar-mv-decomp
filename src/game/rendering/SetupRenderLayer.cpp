// Reconstructed from Miami retail assembly.

namespace glitch {
namespace scene {
struct SChildHook {
    SChildHook* next;
    SChildHook* prev;
};

class ISceneNode {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void setRenderLayer(int layer);

    struct ChildIterator {
        SChildHook* node;
        bool operator==(const ChildIterator& other) const { return node == other.node; }
        bool operator!=(const ChildIterator& other) const { return !(*this == other); }
        void operator++() { node = node->next; }
    };

    ChildIterator childrenBegin() { ChildIterator it = { children.next }; return it; }
    ChildIterator childrenEnd() { ChildIterator it = { &children }; return it; }

    unsigned char unknown4[240];
    SChildHook children;  // +244
};
}
}

static inline glitch::scene::ISceneNode* childFromHook(glitch::scene::SChildHook* hook)
{
    return hook ? reinterpret_cast<glitch::scene::ISceneNode*>(reinterpret_cast<char*>(hook) - 4) : 0;
}

void setupRenderLayer(glitch::scene::ISceneNode* node, int layer)
{
    node->setRenderLayer(layer);
    for (glitch::scene::ISceneNode::ChildIterator it = node->childrenBegin(); it != node->childrenEnd(); ++it)
        setupRenderLayer(childFromHook(it.node), layer);
}
