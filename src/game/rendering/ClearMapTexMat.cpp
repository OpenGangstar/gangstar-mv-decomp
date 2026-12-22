// Reconstructed from Miami retail assembly.
// Inlined map::clear() on the global material map.

namespace glitch {
namespace memory {
enum E_MEMORY_HINT {
    EMH_DEFAULT
};
}
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {};
}
namespace video {
class CMaterial;
}
}

namespace boost {
template <class T> class intrusive_ptr {};
}

namespace std {
template <class T> struct char_traits {};
template <class T> struct less {};
template <class T> class allocator {};
template <class A, class B> struct pair {};
template <class C, class Traits, class Alloc> class basic_string {};
}

namespace stlp_priv {

struct _Rb_tree_node_base {
    char color;
    _Rb_tree_node_base* parent;
    _Rb_tree_node_base* left;
    _Rb_tree_node_base* right;
};

template <class P> struct _Select1st {};
template <class P> struct _MapTraitsT {};

template <class Key, class Compare, class Value, class KeyOfValue, class Traits, class Alloc>
class _Rb_tree {
public:
    void _M_erase(_Rb_tree_node_base* node);

    void clear()
    {
        if (_M_node_count != 0) {
            _M_erase(_M_header.parent);
            _M_header.left = &_M_header;
            _M_header.parent = 0;
            _M_header.right = &_M_header;
            _M_node_count = 0;
        }
    }

private:
    _Rb_tree_node_base _M_header;   // +0
    unsigned int _M_node_count;     // +16
};

}

typedef std::basic_string<char, std::char_traits<char>,
                          glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > MaterialName;
typedef std::pair<const MaterialName, boost::intrusive_ptr<glitch::video::CMaterial> > MaterialEntry;
typedef stlp_priv::_Rb_tree<MaterialName, std::less<MaterialName>, MaterialEntry,
                            stlp_priv::_Select1st<MaterialEntry>, stlp_priv::_MapTraitsT<MaterialEntry>,
                            std::allocator<MaterialEntry> > MaterialMapTree;

extern MaterialMapTree mapTexMat;

void ClearMapTexMat()
{
    mapTexMat.clear();
}
