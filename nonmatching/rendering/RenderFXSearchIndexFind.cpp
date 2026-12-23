// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp.
// See src/game/world/WCH-LICENSE.txt.
//
// Miami RenderFX::SearchIndex::Find looks up the last path component of a
// dotted character name, then checks that every component appears, in
// order, in the candidate's stored path. The stack protector is on.

extern "C" {
unsigned int strlen(const char* text);
char* strchr(const char* text, int character);
char* strrchr(const char* text, int character);
char* strstr(const char* haystack, const char* needle);
void* memcpy(void* destination, const void* source, unsigned int size);
}

namespace gameswf {
class character;
void free_internal(void* pointer, unsigned int size);

// Tag-first 20-byte tu_string: byte 0 is the local length tag
// (-1 selects the heap buffer at +12, capacity at +8); a word follows at +16.
class tu_string {
public:
    tu_string(const char* text, int length);
    ~tu_string()
    {
        if (m_local.m_size == -1)
            free_internal(m_heap.m_buffer, m_heap.m_capacity);
    }

private:
    struct Local { signed char m_size; char m_buffer[15]; };
    struct Heap { char m_all_ones; int m_size; int m_capacity; char* m_buffer; };
    union {
        Local m_local;
        Heap m_heap;
    };
    unsigned int m_flags;
};
}

namespace gameswf {

template<class T> class array {
public:
    int size() const { return m_size; }
    T& operator[](int index) { return m_buffer[index]; }
private:
    T* m_buffer;
    int m_size;
};

template<class T> class string_hash_functor;

template<class K, class V, class H> class hash {
public:
    struct entry {
        int next_in_chain;
        unsigned int hash_value;
        K first;
        V second;
    };
    struct table {
        int entry_count;
        int size_mask;
    };

    int find_index(const K& key) const;
    const entry& E(int index) const { return reinterpret_cast<const entry*>(m_table + 1)[index]; }

    bool get(const K& key, V* value) const
    {
        const int index = find_index(key);
        if (index >= 0) {
            if (value)
                *value = E(index).second;
            return true;
        }
        return false;
    }

private:
    table* m_table;
};

}

class RenderFX {
public:
    class SearchIndex {
    public:
        gameswf::character* Find(const char* name);
        class Entry;

    private:
        gameswf::hash<gameswf::tu_string, gameswf::array<Entry>*,
                      gameswf::string_hash_functor<gameswf::tu_string> > entries;
    };
};

class RenderFX::SearchIndex::Entry {
public:
    gameswf::character* character;
    char path[256];
};

gameswf::character* RenderFX::SearchIndex::Find(const char* name)
{
    char component[128];
    const int nameLength = strlen(name);
    const char* const nameEnd = name + nameLength;
    const char* suffix = strrchr(name, '.');
    suffix = suffix ? suffix + 1 : name;
    gameswf::tu_string key(suffix, nameEnd - suffix);
    gameswf::array<Entry>* candidates;
    if (!entries.get(key, &candidates))
        return 0;
    for (int i = 0; i < candidates->size(); ++i) {
        Entry& entry = (*candidates)[i];
        const char* remainingPath = entry.path;
        const char* part = name;
        for (;;) {
            const char* end = strchr(part, '.');
            if (!end)
                end = nameEnd;
            const int length = end - part;
            memcpy(component, part, length);
            component[length] = 0;
            const char* match = strstr(remainingPath, component);
            if (!match)
                break;
            remainingPath = match + length;
            if (*remainingPath == 0)
                return entry.character;
            part += length + 1;
        }
    }
    return 0;
}
