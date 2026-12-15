// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp:1438 and :1583. See src/game/world/WCH-LICENSE.txt.
// Miami releases each entry list through gameswf::destruct instead of delete,
// and its hash entries are 32 bytes (value at +28).

namespace gameswf {

class tu_string;

template<class T> class array;
template<class T> class string_hash_functor;

template<class T> void destruct(const T* value);

template<class K, class V, class H>
class hash {
public:
    void clear();

private:
    void* m_table;
};

}

class RenderFX {
public:
    class SearchIndex {
    public:
        void Clear();
        class Entry;

    private:
        gameswf::hash<gameswf::tu_string, gameswf::array<Entry>*,
                      gameswf::string_hash_functor<gameswf::tu_string> > entries;
    };
};

typedef gameswf::array<RenderFX::SearchIndex::Entry>* SearchEntryList;

namespace {
// container.h hash iterator view over the SearchIndex entries table.
struct SearchHashEntry {
    int m_next_in_chain;
    unsigned int m_hash_value;
    unsigned char key[20];
    SearchEntryList second;
    bool is_empty() const { return m_next_in_chain == -2 || m_hash_value == 0xFFFFFFFFu; }
};
struct SearchHashTable {
    int m_entry_count;
    int m_size_mask;
};
struct SearchHash {
    SearchHashTable* m_table;
    SearchHashEntry& E(int index) { return *(reinterpret_cast<SearchHashEntry*>(m_table + 1) + index); }
};
struct SearchHashIterator {
    SearchHash* m_hash;
    int m_index;
    SearchHashIterator(SearchHash* hash, int index) : m_hash(hash), m_index(index) {}
    SearchHashEntry& operator*() const { return m_hash->E(m_index); }
    SearchHashEntry* operator->() const { return &m_hash->E(m_index); }
    void operator++()
    {
        if (m_hash->m_table->m_size_mask >= m_index) {
            m_index++;
            while (m_index <= m_hash->m_table->m_size_mask && m_hash->E(m_index).is_empty())
                m_index++;
        }
    }
    bool is_end() const
    {
        return m_hash == 0 || m_hash->m_table == 0 || m_index > m_hash->m_table->m_size_mask;
    }
    bool operator==(const SearchHashIterator& it) const
    {
        if (is_end() && it.is_end())
            return true;
        return m_hash == it.m_hash && m_index == it.m_index;
    }
    bool operator!=(const SearchHashIterator& it) const { return !(*this == it); }
};
inline SearchHashIterator searchBegin(SearchHash* hash)
{
    if (hash->m_table == 0)
        return SearchHashIterator(0, 0);
    int i0 = 0;
    while (i0 <= hash->m_table->m_size_mask && hash->E(i0).is_empty())
        i0++;
    return SearchHashIterator(hash, i0);
}
inline SearchHashIterator searchEnd() { return SearchHashIterator(0, 0); }
}

void RenderFX::SearchIndex::Clear()
{
    SearchHash* hash = reinterpret_cast<SearchHash*>(&entries);
    for (SearchHashIterator it = searchBegin(hash); it != searchEnd(); ++it)
        gameswf::destruct(it->second);
    entries.clear();
}
