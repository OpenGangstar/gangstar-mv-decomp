// Reconstructed from Miami retail assembly.
// GS3DStuff::AddRenderables: collect every node in a scene subtree whose
// type (vtable slot 47) matches. For ESNT_ANY ('any_') every node is also
// passed `true` through slot 18 and collected. Children are walked through
// the intrusive child list at +0xf4, whose hooks sit at node +4. The
// vector's out-of-line growth is GCC's IPA-CP clone .clone.9 (count and
// at-end arguments folded away), declared through an asm label.

namespace glitch { namespace scene {
enum E_SCENE_NODE_TYPE { ESNT_ANY = 0x5f796e61 };

struct SListHook {
    SListHook* next;
    SListHook* prev;
};

class ISceneNode;

struct SChildIterator {
    explicit SChildIterator(SListHook* hook) : node(hook) {}
    bool operator!=(const SChildIterator& other) const { return node != other.node; }
    SChildIterator& operator++()
    {
        node = node->next;
        return *this;
    }
    ISceneNode* operator*() const;
    SListHook* node;
};

struct SChildList {
    SChildIterator begin() { return SChildIterator(header.next); }
    SChildIterator end() { return SChildIterator(&header); }
    SListHook header;
};

class ISceneNodeBase {
public:
    virtual void slot0();
};

class ISceneNode : public ISceneNodeBase, public SListHook {
public:
    virtual void slot1();  virtual void slot2();  virtual void slot3();  virtual void slot4();
    virtual void slot5();  virtual void slot6();  virtual void slot7();  virtual void slot8();
    virtual void slot9();  virtual void slot10(); virtual void slot11(); virtual void slot12();
    virtual void slot13(); virtual void slot14(); virtual void slot15(); virtual void slot16();
    virtual void slot17();
    virtual void onCollected(bool value);                 // slot 18
    virtual void slot19(); virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual void slot23(); virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31(); virtual void slot32(); virtual void slot33(); virtual void slot34();
    virtual void slot35(); virtual void slot36(); virtual void slot37(); virtual void slot38();
    virtual void slot39(); virtual void slot40(); virtual void slot41(); virtual void slot42();
    virtual void slot43(); virtual void slot44(); virtual void slot45(); virtual void slot46();
    virtual E_SCENE_NODE_TYPE getType() const;            // slot 47

    unsigned char unknownC[0xf4 - 0xc];
    SChildList children;  // +0xf4
};

inline ISceneNode* SChildIterator::operator*() const
{
    return static_cast<ISceneNode*>(node);
}
} }

template <typename T>
class GameAllocator {};

namespace std {
template <typename T, typename A>
class vector;
}

typedef std::vector<glitch::scene::ISceneNode*, GameAllocator<glitch::scene::ISceneNode*> > NodeVector;

void insertOverflow(NodeVector* vector, glitch::scene::ISceneNode** position,
                    glitch::scene::ISceneNode* const& value)
    __asm__("_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.9");

namespace std {
template <typename T, typename A>
class vector {
public:
    void push_back(const T& value)
    {
        if (_M_finish != _M_end_of_storage) {
            *_M_finish = value;
            ++_M_finish;
        } else {
            insertOverflow(this, _M_finish, value);
        }
    }

    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};
}

class GS3DStuff {
public:
    static void AddRenderables(glitch::scene::ISceneNode* node, NodeVector& renderables,
                               glitch::scene::E_SCENE_NODE_TYPE type);
};

void GS3DStuff::AddRenderables(glitch::scene::ISceneNode* node, NodeVector& renderables,
                               glitch::scene::E_SCENE_NODE_TYPE type)
{
    if (!node)
        return;

    if (node->getType() == type)
        renderables.push_back(node);
    if (type == glitch::scene::ESNT_ANY) {
        node->onCollected(true);
        renderables.push_back(node);
    }

    for (glitch::scene::SChildIterator it = node->children.begin(); it != node->children.end(); ++it)
        AddRenderables(*it, renderables, type);
}
