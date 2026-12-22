// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.cpp (getTouchIDList). MIT notice retained in
// ../world/WCH-LICENSE.txt. The STLport list is reduced to the inline
// push_back and sort entry points the function uses.

void* CustomAlloc(unsigned int size);

template <class T>
class GameAllocator {
public:
    T* allocate(unsigned int count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
};

namespace std {

template <class T>
struct less {
};

template <class T, class Allocator>
class list;

}  // namespace std

namespace stlp_priv {
template <class T, class Allocator, class Compare>
void _S_sort(std::list<T, Allocator>& list, Compare compare);
}

namespace std {

template <class T, class Allocator>
class list {
    struct node_base {
        node_base* next;
        node_base* prev;
    };
    struct node : node_base {
        T data;
    };

public:
    list()
    {
        header.next = &header;
        header.prev = &header;
    }

    void push_back(const T& value)
    {
        node* created = GameAllocator<node>().allocate(1);
        created->data = value;
        node_base* last = header.prev;
        created->next = &header;
        created->prev = last;
        last->next = created;
        header.prev = created;
    }

    void sort() { stlp_priv::_S_sort(*this, less<T>()); }

private:
    node_base header;
};

}  // namespace std

typedef std::list<long, GameAllocator<long> > TouchIDList;

class TouchScreenBase {
public:
    TouchIDList getTouchIDList() const;

private:
    struct _TouchPointInfo {
        bool active;
        unsigned char unobserved1[55];
    };

    void* vtable;
    unsigned char unobserved4[48];
    _TouchPointInfo points[8];  // +52
};

TouchIDList TouchScreenBase::getTouchIDList() const
{
    TouchIDList list;
    for (int i = 0; i < 8; ++i) {
        if (points[i].active)
            list.push_back(i);
    }
    list.sort();
    return list;
}
