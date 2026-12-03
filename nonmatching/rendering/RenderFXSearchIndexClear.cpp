// Adapted from WCH menufx.cpp at commit 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.
// Standalone views of storage consumed by Miami SearchIndex::Clear.
namespace gameswf {
class tu_string;
template<class T> class array;
template<class T> struct string_hash_functor;
template<class T> void destruct(const T* value);

template<class Key, class Value, class Hash>
class hash {
public:
    struct Entry {
        int nextInChain;
        unsigned int hashValue;
        unsigned char keyStorage[20];
        Value value;

        bool isEmpty() const
        {
            return nextInChain == -2 || hashValue == 0xFFFFFFFFu;
        }
    };

    struct Table {
        int entryCount;
        int sizeMask;
    };

    Table* table;
    void clear();

    Entry& entry(int index)
    {
        return reinterpret_cast<Entry*>(table + 1)[index];
    }
};
}

class RenderFX {
public:
    class SearchIndex {
    public:
        class Entry;
        typedef gameswf::array<Entry>* EntryList;
        typedef gameswf::hash<gameswf::tu_string, EntryList,
                              gameswf::string_hash_functor<gameswf::tu_string> > Hash;

        void Clear();

    private:
        Hash entries;
    };
};

namespace {
typedef RenderFX::SearchIndex::Hash SearchHash;

class SearchIterator {
public:
    SearchIterator(SearchHash* hash, int index) : hash(hash), index(index) {}

    SearchHash::Entry* operator->() const
    {
        return &hash->entry(index);
    }

    void operator++()
    {
        const int mask = hash->table->sizeMask;
        const int current = index;
        if (mask >= current) {
            ++index;
            while (index <= hash->table->sizeMask && hash->entry(index).isEmpty())
                ++index;
        }
    }

    bool operator==(const SearchIterator& other) const
    {
        if (isEnd() && other.isEnd())
            return true;
        return hash == other.hash && index == other.index;
    }

    bool operator!=(const SearchIterator& other) const
    {
        return !(*this == other);
    }

private:
    SearchHash* hash;
    int index;

    bool isEnd() const
    {
        if (!hash || !hash->table)
            return true;
        const int mask = hash->table->sizeMask;
        const int current = index;
        return mask < current;
    }
};

SearchIterator searchBegin(SearchHash* hash)
{
    if (!hash->table)
        return SearchIterator(0, 0);
    int index = 0;
    while (index <= hash->table->sizeMask && hash->entry(index).isEmpty())
        ++index;
    return SearchIterator(hash, index);
}

SearchIterator searchEnd()
{
    return SearchIterator(0, 0);
}
}

void RenderFX::SearchIndex::Clear()
{
    for (SearchIterator it = searchBegin(&entries); it != searchEnd(); ++it)
        gameswf::destruct(it->value);
    entries.clear();
}

