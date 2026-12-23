// Inactive body of GS3DStuff::PrintNodeProperties, written against the class view of
// src/game/rendering/GS3DStuff.cpp (unit tu-gs3dstuff). It needs this declaration in
// class GS3DStuff:
//     static int PrintNodeProperties(glitch::scene::ISceneNode* node, bool recursive, int depth);
// Shapes follow gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984; see
// src/game/rendering/WCH-LICENSE.txt.

static const char indentation[] __attribute__((section(".rodata._ZL11indentation"))) = "  ";

// ---------------------------------------------------------------------------
// STLport std::string: a 16-byte short buffer, the end of the text and the end
// of the storage.
namespace stlp_priv {
template <class C, class A> class _String_base {
public:
    _String_base() : finish(buffers.characters), endOfStorage(buffers.characters + 16)
    {
        _M_allocate_block(16);
    }
    ~_String_base() { _M_deallocate_block(); }
    void _M_allocate_block(unsigned int size);
    void _M_deallocate_block();
    union {
        C* pointer;
        C characters[16];
    } buffers;
    C* finish;
    C* endOfStorage;
};
}  // namespace stlp_priv
namespace std {
template <class C> class char_traits;
template <class T> class allocator;
template <class C, class Traits, class A> class basic_string : public stlp_priv::_String_base<C, A> {
public:
    basic_string() { *this->finish = 0; }
    basic_string& operator+=(const C* text) { return _M_append(text, text + strlen(text)); }
    basic_string& _M_append(const C* first, const C* last);
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;
}  // namespace std

// Release builds drop the debug output; the arguments are still evaluated.
inline void traceNodeType(unsigned int, unsigned int, unsigned int, unsigned int) {}

// Counts the scene nodes of four known types in a subtree.
int GS3DStuff::PrintNodeProperties(glitch::scene::ISceneNode* node, bool recursive, int depth)
{
    int count;
    if (node->getType() == 0x79746d65 || node->getType() == 0x796d6d64
        || node->getType() == 0x6e656164 || node->getType() == 0x72676d73) {
        count = 1;
    } else {
        traceNodeType(node->getType() & 0xff, (node->getType() >> 8) & 0xff,
                      (node->getType() >> 16) & 0xff, node->getType() >> 24);
        count = 0;
    }

    if (node->getChildren().begin() == node->getChildren().end()
        && node->getType() != glitch::scene::ESNT_COLLADA_MESH
        && node->getType() != glitch::scene::ESNT_COLLADA_SKINNED) {
        traceNodeType(node->getType() & 0xff, (node->getType() >> 8) & 0xff,
                      (node->getType() >> 16) & 0xff, node->getType() >> 24);
    }

    std::string indent;
    for (int i = 0; i < depth; ++i)
        indent += indentation;

    if (recursive) {
        for (glitch::scene::SChildIterator it = node->children.begin(); it != node->children.end(); ++it)
            count += PrintNodeProperties(*it, true, depth + 1);
    }
    return count;
}
