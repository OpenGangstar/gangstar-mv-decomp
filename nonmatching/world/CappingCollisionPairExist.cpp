// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: the manager starts with an STLport
// map<pair<b2Shape*, b2Shape*>, pair<b2Shape*, b2Shape*> >; its tree header
// is at +0 and nodes keep the key at +16/+20.

class b2Shape;

namespace std {
template<class A, class B> struct pair {
    pair(const A& a, const B& b) : first(a), second(b) {}
    A first;
    B second;
};

template<class A, class B> inline pair<A, B> make_pair(A a, B b)
{
    return pair<A, B>(a, b);
}

template<class A, class B> inline bool operator<(const pair<A, B>& x, const pair<A, B>& y)
{
    return x.first < y.first || (!(y.first < x.first) && x.second < y.second);
}

template<class T> struct less {
    bool operator()(const T& x, const T& y) const { return x < y; }
};
} // namespace std

typedef std::pair<b2Shape*, b2Shape*> ShapePair;

struct CappingPairNodeBase {
    int color;
    CappingPairNodeBase* parent;
    CappingPairNodeBase* left;  // +8
    CappingPairNodeBase* right; // +12
};

struct CappingPairNode : CappingPairNodeBase {
    ShapePair key; // +16
    ShapePair value;
};

struct CappingPairTree {
    CappingPairNodeBase* _M_find(const ShapePair& k) const
    {
        CappingPairNodeBase* y = const_cast<CappingPairNodeBase*>(&header);
        CappingPairNodeBase* x = header.parent;
        while (x != 0)
            if (compare(static_cast<CappingPairNode*>(x)->key, k))
                x = x->right;
            else
                y = x, x = x->left;
        if (y != &header) {
            if (compare(k, static_cast<CappingPairNode*>(y)->key))
                y = const_cast<CappingPairNodeBase*>(&header);
        }
        return y;
    }

    CappingPairNodeBase header; // +0
    unsigned int count;         // +16
    std::less<ShapePair> compare;
};

class CappingCollisionManager {
public:
    bool pairExist(b2Shape* first, b2Shape* second);
    bool isGoodPair(b2Shape* first, b2Shape* second);
    std::pair<b2Shape*, b2Shape*> arrange(b2Shape* first, b2Shape* second);

private:
    CappingPairTree pairs; // +0
};

bool CappingCollisionManager::pairExist(b2Shape* first, b2Shape* second)
{
    return pairs._M_find(std::make_pair(first, second)) != &pairs.header;
}

bool CappingCollisionManager::isGoodPair(b2Shape* first, b2Shape* second)
{
    std::pair<b2Shape*, b2Shape*> arranged = arrange(first, second);
    return arranged.first != 0 && arranged.second != 0;
}
