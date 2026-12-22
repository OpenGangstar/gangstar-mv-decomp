// Reconstructed from Miami retail assembly.

struct FilterBits {
    int* _M_start;
    int* _M_finish;
    int* _M_end_of_storage;
};

class CustomSceneNodeAnimatorFilter {
public:
    bool isFiltered(int index) const;

    static FilterBits s_filter[2];

private:
    void* vtable;
    int m_set;          // +4
    int m_mask;         // +8
    bool m_inverted;    // +12
};

bool CustomSceneNodeAnimatorFilter::isFiltered(int index) const
{
    if (!m_inverted && (s_filter[m_set]._M_start[index] & m_mask) == m_mask)
        return true;
    return m_inverted && (s_filter[m_set]._M_start[index] & m_mask) != m_mask;
}
