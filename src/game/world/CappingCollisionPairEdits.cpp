// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: the manager starts with an STLport
// map<pair<b2Shape*, b2Shape*>, pair<b2Shape*, b2Shape*> >.

class b2Shape;

namespace std {
template<class T> struct less {};
template<class T> class allocator {};
template<class A, class B> struct pair {
    pair(const A& a, const B& b) : first(a), second(b) {}
    pair& operator=(const pair& other)
    {
        first = other.first;
        second = other.second;
        return *this;
    }
    A first;
    B second;
};
} // namespace std

namespace stlp_priv {
template<class P> struct _Select1st {};
template<class P> struct _MapTraitsT {};
template<class K, class C, class V, class KoV, class Tr, class A> class _Rb_tree {
public:
    unsigned int erase_unique(const K& key);

    int header[4];
    unsigned int count;
};
} // namespace stlp_priv

namespace std {
template<class K, class T, class C = less<K>, class A = allocator<pair<const K, T> > >
class map {
public:
    typedef pair<const K, T> value_type;
    template<class KT> T& operator[](const KT& key);
    unsigned int erase(const K& key) { return _M_t.erase_unique(key); }

    stlp_priv::_Rb_tree<K, C, value_type, stlp_priv::_Select1st<value_type>,
                        stlp_priv::_MapTraitsT<value_type>, A> _M_t;
};
} // namespace std

typedef std::pair<b2Shape*, b2Shape*> ShapePair;

class CappingCollisionManager {
public:
    bool pairExist(b2Shape* first, b2Shape* second);
    void addPair(b2Shape* first, b2Shape* second);
    void removePair(b2Shape* first, b2Shape* second);

private:
    std::map<ShapePair, ShapePair> pairs; // +0
};

void CappingCollisionManager::addPair(b2Shape* first, b2Shape* second)
{
    ShapePair key(first, second);
    if (!pairExist(first, second))
        pairs[key] = key;
}

void CappingCollisionManager::removePair(b2Shape* first, b2Shape* second)
{
    ShapePair key(first, second);
    if (!pairExist(first, second))
        pairs.erase(key);
}
