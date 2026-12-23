// SCustomBatchCompileCallback::operator() (0x296b0c), near miss.
// Relative to src/game/rendering/GS3DStuff.cpp at commit bea302ee. The first part lists the
// class-view additions, each near the line named above it; the function follows. This is a
// reference, not a compilable unit.

// near line 309: virtual const core::aabbox3d<float>& getTransformedBoundingBox() const;   // slot 13 (+52)
// replaces: virtual void slot14(); virtual void slot15();
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;   // slot 14 (+56)
    virtual void slot15();

// near line 330: virtual void setAutomaticCulling(int state);          // slot 53 (+212)
    ISceneNode* getParent() const;

// near line 409: 
// replaces: unsigned char unknown12[100];
    // A compile segment names a batch and a segment within it.
    struct SCompileSegment {
        int batch;                   // +0
        int offset;                  // +4
    };
    struct SBatch {
        unsigned char unknown0[12];
        unsigned short firstSegment; // +12
        unsigned char unknown14[6];
    };
    SSegment* getCompiledSegment(int index) const
    {
        const SCompileSegment& segment = compileSegments[index];
        return reinterpret_cast<SSegment*>(
            segments + (batches[segment.batch].firstSegment + segment.offset) * segmentStride);
    }

    unsigned char unknown12[8];
    SCompileSegment* compileSegments; // +20
    unsigned char unknown24[8];
    SBatch* batches;                 // +32
    unsigned char unknown36[76];

// near line 608: public:
    ISceneNode* getCurrentRenderedNode(void** segment, int* index) const;

// near line 972: class CStreamTexture;
struct SSegmentExt;

// near line 975: public:
    static void CreateCollisionsList(const glitch::scene::SCompileInfo& info,
                                     glitch::scene::CBatchMesh::SSegment* segment,
                                     SSegmentExt* extension,
                                     const glitch::core::CMatrix4<float>& transform);

// near line 1283: extern int g_numSavedCapping;
extern int g_numCapping;

// near line 1326: struct CollisionBodyDef {
    CollisionBodyDef();

// near line 1672: 
// STLport view of the maps keyed by scene-node name. Their string members and
// _M_lower_bound are out of line in retail.
namespace std {
template <class T> struct char_traits;
template <class T> class allocator {
public:
    allocator() {}
    allocator(const allocator&) {}
    ~allocator() {}
};
template <class First, class Second> struct pair {
    typedef First first_type;
    pair(const First& a, const Second& b) : first(a), second(b) {}
    pair(const pair& other) : first(other.first), second(other.second) {}
    First first;
    Second second;
};
template <class T> struct less {
    bool operator()(const T& x, const T& y) const { return x < y; }
};
}  // namespace std

namespace stlp_priv {
template <class Value, class Base> struct _STLP_alloc_proxy : public Base {
    _STLP_alloc_proxy(const Base& allocator, Value value) : Base(allocator), _M_data(value) {}
    Value _M_data;
};
template <class C, class A> class _String_base {
protected:
    enum { DEFAULT_SIZE = 16 };
    _String_base(const A& allocator, unsigned int size)
        : _M_finish(_M_static_buf), _M_end_of_storage(allocator, _M_static_buf + DEFAULT_SIZE)
    {
        _M_allocate_block(size);
    }
    ~_String_base() { _M_deallocate_block(); }
    void _M_allocate_block(unsigned int size);
    void _M_deallocate_block();

    union {
        C* _M_dynamic_buf;
        C _M_static_buf[16];
    };
    C* _M_finish;           // +16
    _STLP_alloc_proxy<C*, A> _M_end_of_storage;   // +20
};
}  // namespace stlp_priv

namespace std {
template <class C, class Traits, class A>
class basic_string : protected stlp_priv::_String_base<C, A> {
    typedef stlp_priv::_String_base<C, A> Base;

public:
    basic_string() : Base(A(), Base::DEFAULT_SIZE) { _M_terminate_string(); }
    basic_string(const C* text, const A& allocator = A());
    basic_string(const basic_string& other);
    ~basic_string() {}
    basic_string& operator=(const C* text) { return _M_assign(text, text + strlen(text)); }

private:
    static void _M_construct_null(C* position) { *position = C(); }
    void _M_terminate_string() { _M_construct_null(this->_M_finish); }
    basic_string& _M_assign(const C* first, const C* last);
};
template <class C, class Traits, class A>
bool operator<(const basic_string<C, Traits, A>& x, const basic_string<C, Traits, A>& y);
typedef basic_string<char, char_traits<char>, allocator<char> > string;
}  // namespace std

namespace stlp_priv {
template <class Pair> struct _Select1st;
template <class T> struct _MapConstTraitsT;
template <class T> struct _MapTraitsT {
    typedef T& reference;
    typedef _MapConstTraitsT<T> _ConstTraits;
    typedef _MapTraitsT<T> _NonConstTraits;
};
template <class T> struct _MapConstTraitsT {
    typedef const T& reference;
    typedef _MapConstTraitsT<T> _ConstTraits;
    typedef _MapTraitsT<T> _NonConstTraits;
};
struct _Rb_tree_node_base {
    int _M_color;
    _Rb_tree_node_base* _M_parent;
    _Rb_tree_node_base* _M_left;
    _Rb_tree_node_base* _M_right;
};
template <class Value> struct _Rb_tree_node : _Rb_tree_node_base {
    Value _M_value_field;   // +16
};
struct _Rb_tree_base_iterator {
    _Rb_tree_base_iterator(_Rb_tree_node_base* node) : _M_node(node) {}
    _Rb_tree_node_base* _M_node;
};
template <class Value, class Traits> struct _Rb_tree_iterator : _Rb_tree_base_iterator {
    typedef _Rb_tree_iterator<Value, typename Traits::_NonConstTraits> iterator;
    typedef _Rb_tree_iterator<Value, typename Traits::_ConstTraits> const_iterator;

    explicit _Rb_tree_iterator(_Rb_tree_node_base* node) : _Rb_tree_base_iterator(node) {}
    _Rb_tree_iterator(const iterator& other) : _Rb_tree_base_iterator(other._M_node) {}
    typename Traits::reference operator*() const
    {
        return static_cast<_Rb_tree_node<Value>*>(_M_node)->_M_value_field;
    }
    bool operator==(const_iterator other) const { return _M_node == other._M_node; }
};
template <class Key, class Compare, class Value, class KeyOfValue, class Traits, class Alloc>
class _Rb_tree {
public:
    typedef _Rb_tree_iterator<Value, Traits> iterator;
    template <class KT> iterator lower_bound(const KT& key) { return iterator(_M_lower_bound(key)); }
    iterator end() { return iterator(&_M_header); }
    iterator insert_unique(iterator position, const Value& value);
    Compare key_comp() const { return _M_key_compare; }

private:
    template <class KT> _Rb_tree_node_base* _M_lower_bound(const KT& key) const;
    _Rb_tree_node_base _M_header;
    unsigned int _M_node_count;
    Compare _M_key_compare;
};
}  // namespace stlp_priv

namespace std {
template <class Key, class T, class Compare = less<Key>,
          class Alloc = allocator<pair<const Key, T> > >
class map {
public:
    typedef pair<const Key, T> value_type;
    typedef stlp_priv::_Rb_tree<Key, Compare, value_type, stlp_priv::_Select1st<value_type>,
                                stlp_priv::_MapTraitsT<value_type>, Alloc> Tree;
    typedef typename Tree::iterator iterator;

    iterator end() { return _M_t.end(); }
    Compare key_comp() const { return _M_t.key_comp(); }
    template <class KT> iterator lower_bound(const KT& key) { return _M_t.lower_bound(key); }
    iterator insert(iterator position, const value_type& value)
    {
        return _M_t.insert_unique(position, value);
    }
    template <class KT> T& operator[](const KT& key);

private:
    Tree _M_t;
};

template <class Key, class T, class Compare, class Alloc>
template <class KT>
T& map<Key, T, Compare, Alloc>::operator[](const KT& key)
{
    iterator it = lower_bound(key);
    if (it == end() || key_comp()(key, (*it).first))
        it = insert(it, value_type(key, T()));
    return (*it).second;
}
}  // namespace std

extern std::map<std::string, unsigned int> g_neonNameMap;
extern std::map<std::string, std::string> g_neonSourceTarget;


// near line 1682: const glitch::scene::SCompileInfo& info);
    CollisionBodyDef* CreateStaticBodies(glitch::scene::ISceneNode* node, void* data);

// near line 2984: 
// replaces: // Uncredited key-function stand-in (extra_definitions): its definition makes
// replaces: // GCC emit _ZTV27SCustomBatchCompileCallback here, as retail does. The retail
// replaces: // body is not reproduced.
// replaces: void SCustomBatchCompileCallback::operator()(glitch::scene::CBatchMesh*, void*,
// replaces: const glitch::scene::SCompileInfo&)
// replaces: {
// replaces: }
// replaces: 


// --------------------------------------------------------------------------

// The extension pointer that CBatchMeshExt keeps behind each segment.
static inline SSegmentExt*& segmentExtension(glitch::scene::CBatchMesh* mesh, int index)
{
    return *reinterpret_cast<SSegmentExt**>(mesh->segments + mesh->segmentStride * index + 44);
}

// Classifies the segment of the node being compiled by the node's name, and
// creates its extension, its bodies and its neon links.
void SCustomBatchCompileCallback::operator()(glitch::scene::CBatchMesh* mesh, void* segment,
                                             const glitch::scene::SCompileInfo& info)
{
    const int index = reinterpret_cast<int>(segment);
    segmentExtension(mesh, index) = 0;
    glitch::scene::ISceneNode* node = m_manager->getCurrentRenderedNode(0, 0);
    node->getParent();
    const char* name = node->getName();
    if (strstr(name, "lamppost_") || strstr(name, "lampost_") || strstr(name, "light_")
        || strstr(name, "neon_") || strstr(name, "prop_"))
        g_neonNameMap[name] = index;

    if (strstr(node->getName(), "Prop") || strstr(node->getName(), "prop")) {
        SSegmentExt* extension = new SSegmentExt;
        segmentExtension(mesh, index) = extension;
        if (extension->type == 4) {
            extension->type = 5;
        } else {
            extension->type = 3;
            glitch::scene::ISceneNode* body;
            if (strstr(node->getParent()->getName(), "PIVOT")) {
                body = GS3DStuff::FindNodeByName(
                    GS3DStuff::FindNodeByName(node->getParent()->getParent(), "Plane"), "mesh");
                if (!body)
                    body = GS3DStuff::FindNodeByName(
                        GS3DStuff::FindNodeByName(node->getParent()->getParent(), "plane"), "mesh");
            } else {
                body = GS3DStuff::FindNodeByName(
                    GS3DStuff::FindNodeByName(node->getParent(), "Plane"), "mesh");
                if (!body)
                    body = GS3DStuff::FindNodeByName(
                        GS3DStuff::FindNodeByName(node->getParent(), "plane"), "mesh");
            }
            if (body)
                extension->body = CreateStaticBodies(body, segment);
        }
    } else if (strstr(node->getName(), "Cover") || strstr(node->getName(), "cover")) {
        SSegmentExt* extension = new SSegmentExt;
        segmentExtension(mesh, index) = extension;
        if (extension->type == 3) {
            extension->type = 5;
        } else {
            extension->type = 4;
            glitch::scene::ISceneNode* body;
            if (strstr(node->getParent()->getName(), "PIVOT")) {
                body = GS3DStuff::FindNodeByName(
                    GS3DStuff::FindNodeByName(node->getParent()->getParent(), "Plane"), "mesh");
                if (!body)
                    body = GS3DStuff::FindNodeByName(
                        GS3DStuff::FindNodeByName(node->getParent()->getParent(), "plane"), "mesh");
            } else {
                body = GS3DStuff::FindNodeByName(
                    GS3DStuff::FindNodeByName(node->getParent(), "Plane"), "mesh");
                if (!body)
                    body = GS3DStuff::FindNodeByName(
                        GS3DStuff::FindNodeByName(node->getParent(), "plane"), "mesh");
            }
            if (body)
                extension->body = CreateStaticBodies(body, segment);
        }
    } else if (strstr(node->getName(), "Plane") || strstr(node->getName(), "Jump")
               || strstr(node->getName(), "plane") || strstr(node->getName(), "jump")) {
        // A helper below a prop, billboard or cover belongs to that node's body.
        bool owned = false;
        glitch::scene::ISceneNode* parent = node;
        while (parent && !owned) {
            owned = strstr(parent->getName(), "Prop") || strstr(parent->getName(), "prop")
                || strstr(parent->getName(), "Billboard") || strstr(parent->getName(), "billboard")
                || strstr(parent->getName(), "Cover") || strstr(parent->getName(), "cover");
            parent = parent->getParent();
        }
        if (owned) {
            segmentExtension(mesh, index) = 0;
        } else {
            SSegmentExt* extension = new SSegmentExt;
            segmentExtension(mesh, index) = extension;
            extension->type = 1;
            extension->body = CreateStaticBodies(node, reinterpret_cast<void*>(-1));
        }
        mesh->getCompiledSegment(index)->active = false;
    } else if (strstr(node->getName(), "Billboard") || strstr(node->getName(), "billboard")) {
        SSegmentExt* extension = new SSegmentExt;
        segmentExtension(mesh, index) = extension;
        extension->type = 2;
        glitch::scene::ISceneNode* body;
        if (strstr(node->getParent()->getName(), "PIVOT")) {
            body = GS3DStuff::FindNodeByName(
                GS3DStuff::FindNodeByName(node->getParent()->getParent(), "Plane"), "mesh");
            if (!body)
                body = GS3DStuff::FindNodeByName(
                    GS3DStuff::FindNodeByName(node->getParent()->getParent(), "plane"), "mesh");
        } else {
            body = GS3DStuff::FindNodeByName(
                GS3DStuff::FindNodeByName(node->getParent(), "Plane"), "mesh");
            if (!body)
                body = GS3DStuff::FindNodeByName(
                    GS3DStuff::FindNodeByName(node->getParent(), "plane"), "mesh");
        }
        if (body)
            extension->body = CreateStaticBodies(body, segment);
    } else if (strstr(node->getName(), "Capping") || strstr(node->getName(), "capping")) {
        ++g_numCapping;
        SSegmentExt* extension = ::new (gs3dStuffSource, 4642, 0) SSegmentExt;
        segmentExtension(mesh, index) = extension;
        extension->type = 6;
        extension->body = new (gs3dStuffSource, 4645, 0) CollisionBodyDef;
        glitch::scene::CBatchMesh::SSegment* compiled = mesh->getCompiledSegment(index);
        CCustomBatchGridSceneNode::CreateCollisionsList(info, compiled, extension,
                                                        node->getAbsoluteTransformation());
        compiled->active = true;
    } else if (strstr(node->getName(), "Hiddencap") || strstr(node->getName(), "hiddencap")) {
        ++g_numCapping;
        SSegmentExt* extension = ::new (gs3dStuffSource, 4657, 0) SSegmentExt;
        segmentExtension(mesh, index) = extension;
        extension->type = 9;
        extension->body = new (gs3dStuffSource, 4660, 0) CollisionBodyDef;
        glitch::scene::CBatchMesh::SSegment* compiled = mesh->getCompiledSegment(index);
        CCustomBatchGridSceneNode::CreateCollisionsList(info, compiled, extension,
                                                        node->getAbsoluteTransformation());
        compiled->active = false;
    } else if (strstr(node->getName(), "Colimacon") || strstr(node->getName(), "colimacon")) {
        ++g_numCapping;
        SSegmentExt* extension = ::new (gs3dStuffSource, 4671, 0) SSegmentExt;
        segmentExtension(mesh, index) = extension;
        extension->type = 9;
        extension->body = new (gs3dStuffSource, 4674, 0) CollisionBodyDef;
        glitch::scene::CBatchMesh::SSegment* compiled = mesh->getCompiledSegment(index);
        CCustomBatchGridSceneNode::CreateCollisionsList(info, compiled, extension,
                                                        node->getAbsoluteTransformation());
        compiled->active = true;
    } else if (strstr(node->getName(), "Swimming") || strstr(node->getName(), "swimming")) {
        ++g_numCapping;
        SSegmentExt* extension = ::new (gs3dStuffSource, 4685, 0) SSegmentExt;
        segmentExtension(mesh, index) = extension;
        extension->type = 10;
        extension->body = new (gs3dStuffSource, 4688, 0) CollisionBodyDef;
        glitch::scene::CBatchMesh::SSegment* compiled = mesh->getCompiledSegment(index);
        CCustomBatchGridSceneNode::CreateCollisionsList(info, compiled, extension,
                                                        node->getAbsoluteTransformation());
        compiled->active = false;
    } else if ((strstr(node->getName(), "neon_") || strstr(node->getName(), "lamppost_")
                || strstr(name, "lampost_") || strstr(node->getName(), "light_"))
               && strstr(node->getName(), "-mesh")) {
        SSegmentExt* extension = ::new (gs3dStuffSource, 4699, 0) SSegmentExt;
        segmentExtension(mesh, index) = extension;
        if (strstr(node->getName(), "neon_"))
            extension->type = 7;
        else
            extension->type = 8;
        const char* sourceName = node->getName();
        if ((strstr(node->getName(), "neon_") || strstr(node->getName(), "lamppost_")
                || strstr(sourceName, "lampost_") || strstr(node->getName(), "light_"))
               && strstr(node->getName(), "-mesh")) {
            if (node->getParent() && node->getParent()->getParent()
                && node->getParent()->getParent()->getParent()) {
                glitch::scene::ISceneNode* parent = node->getParent();
                const char* targetName = parent->getName();
                while (targetName && !strstr(targetName, "prop_")) {
                    if (!parent)
                        break;
                    parent = parent->getParent();
                    if (parent)
                        targetName = parent->getName();
                    else
                        targetName = 0;
                }
                if (targetName) {
                    targetName = 0;
                    const glitch::scene::SChildList& children = parent->getChildren();
                    for (glitch::scene::SChildIterator it = children.begin(); it != children.end(); ++it) {
                        if (strstr((*it)->getName(), "prop")) {
                            targetName = (*it)->getName();
                            break;
                        }
                    }
                    if (targetName)
                        g_neonSourceTarget[targetName] = sourceName;
                }
            }
        }
    } else {
        segmentExtension(mesh, index) = 0;
    }
}
