// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/GS3DStuff.cpp.
// See src/game/world/WCH-LICENSE.txt.
//
// GS3DStuff::PrintNodeProperties counts the scene nodes of known types in a
// subtree. Miami compiles its debug printf calls out, but the getType()
// argument calls are still evaluated. The indentation string is an STLport
// std::string with a 16-byte short buffer.  The stack protector is on.

namespace glitch {
namespace scene {

struct SceneNodeHook {
    SceneNodeHook* next;
    SceneNodeHook* prev;
};

struct SceneNodeList {
    const SceneNodeHook* begin() const { return root.next; }
    const SceneNodeHook* end() const { return &root; }
    int unknown0;
    SceneNodeHook root;                 // +4
};

class ISceneNode;

// Iteration view of a child's hook; converts back to its scene node.
struct ChildLink : SceneNodeHook {
    ISceneNode* node() const;
};

class ISceneNode : public SceneNodeHook {
public:
    virtual void method0();
    virtual void method4();
    virtual void method8();
    virtual void method12();
    virtual void method16();
    virtual void method20();
    virtual void method24();
    virtual void method28();
    virtual void method32();
    virtual void method36();
    virtual void method40();
    virtual void method44();
    virtual void method48();
    virtual void method52();
    virtual void method56();
    virtual void method60();
    virtual void method64();
    virtual void method68();
    virtual void method72();
    virtual void method76();
    virtual void method80();
    virtual void method84();
    virtual void method88();
    virtual void method92();
    virtual void method96();
    virtual void method100();
    virtual void method104();
    virtual void method108();
    virtual void method112();
    virtual void method116();
    virtual void method120();
    virtual void method124();
    virtual void method128();
    virtual void method132();
    virtual void method136();
    virtual void method140();
    virtual void method144();
    virtual void method148();
    virtual void method152();
    virtual void method156();
    virtual void method160();
    virtual void method164();
    virtual void method168();
    virtual void method172();
    virtual void method176();
    virtual void method180();
    virtual void method184();
    virtual unsigned int getType() const;   // +188

    const SceneNodeList& getChildren() const;

    unsigned char unknown12[228];
    SceneNodeList Children;             // +240
};

inline ISceneNode* ChildLink::node() const
{
    return static_cast<ISceneNode*>(const_cast<SceneNodeHook*>(static_cast<const SceneNodeHook*>(this)));
}

}
}

namespace {

class IndentString;

}

// STLport std::string out-of-line members (bound by their mangled names).
extern "C" {
void _ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj(IndentString* string, unsigned int size);
void _ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv(IndentString* string);
void _ZNSs9_M_appendEPKcS0_(IndentString* string, const char* first, const char* last);
}

namespace {

// Char-only view of the STLport string: short buffer, finish, end of storage.
class IndentString {
public:
    IndentString() : m_finish(m_buffer.m_static), m_endOfStorage(m_buffer.m_static + 16)
    {
        _ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj(this, 16);
        *m_finish = 0;
    }
    ~IndentString() { _ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv(this); }
    void append(const char* text) { _ZNSs9_M_appendEPKcS0_(this, text, text + __builtin_strlen(text)); }

private:
    union {
        char* m_dynamic;
        char m_static[16];
    } m_buffer;
    char* m_finish;
    char* m_endOfStorage;
};

// Release builds drop the debug output; the arguments are still evaluated.
inline void traceNodeType(const char*, unsigned int, unsigned int, unsigned int, unsigned int) {}

}

static const char nodeTypeFormat[] = "Node->getType(): %c%c%c%c\n";
static const char leafTypeFormat[] = "LEAF: %c%c%c%c\n";
static const char indentation[] = "  ";

class GS3DStuff {
public:
    static int PrintNodeProperties(glitch::scene::ISceneNode* node, bool recursive, int depth);
};

int GS3DStuff::PrintNodeProperties(glitch::scene::ISceneNode* node, bool recursive, int depth)
{
    using glitch::scene::ISceneNode;
    using glitch::scene::SceneNodeHook;
    using glitch::scene::ChildLink;
    int count = 0;
    if (node->getType() == 0x79746d65 || node->getType() == 0x796d6d64 ||
        node->getType() == 0x6e656164 || node->getType() == 0x72676d73) {
        count = 1;
    } else {
        traceNodeType(nodeTypeFormat, static_cast<unsigned char>(node->getType()),
                      node->getType() << 16 >> 24, node->getType() << 8 >> 24, node->getType() >> 24);
        count = 0;
    }

    if (node->getChildren().begin() == node->getChildren().end() &&
        node->getType() != 0x6d656164 && node->getType() != 0x73656164) {
        traceNodeType(leafTypeFormat, static_cast<unsigned char>(node->getType()),
                      node->getType() << 16 >> 24, node->getType() << 8 >> 24, node->getType() >> 24);
    }

    IndentString indent;
    if (depth > 0) {
        int index = 0;
        do {
            indent.append(indentation);
        } while (++index < depth);
    }

    if (recursive) {
        for (const SceneNodeHook* child = node->Children.begin(); child != node->Children.end();
             child = child->next)
            count += PrintNodeProperties(static_cast<ISceneNode*>(const_cast<SceneNodeHook*>(child)), true,
                                         depth + 1);
    }
    return count;
}
