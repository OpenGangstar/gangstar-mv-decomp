// Reconstructed from Miami retail assembly.

template <class T> struct FilterList {
    void clear()
    {
        if (_M_start != _M_finish)
            _M_finish = _M_start;
    }

    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};

struct SFilterLists {
    FilterList<int> first;   // +0
    FilterList<int> second;  // +12
};

class CustomSceneNodeAnimatorFilter {
public:
    static void destroyFilters();
    static SFilterLists s_filter;
};

void CustomSceneNodeAnimatorFilter::destroyFilters()
{
    s_filter.first.clear();
    s_filter.second.clear();
}
