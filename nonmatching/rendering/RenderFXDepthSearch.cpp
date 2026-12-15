// Reconstructed from Miami retail assembly.
//
// RenderFX::DepthSearch walks a breadth-first queue of (character, remaining
// path) entries. m_depthStarts records where each depth level begins in the
// entry queue. A character whose name matches the current dotted path
// component either completes the search or carries the rest of the path to
// its children. The level loop in retail is the tail call to the next depth,
// with the recursion removed.

extern "C" char* strchr(const char* string, int character);
extern "C" unsigned int strlen(const char* string);
extern "C" int strncmp(const char* left, const char* right, unsigned int count);

inline void* operator new(unsigned int, void* place) { return place; }

namespace gameswf {

template<class T>
class array {
public:
    int size() const { return m_size; }
    T& operator[](int index) { return m_buffer[index]; }
    T& back() { return m_buffer[m_size - 1]; }
    void push_back(const T& value)
    {
        int newSize = m_size + 1;
        if (newSize > m_buffer_size)
            reserve(newSize + (newSize >> 1));
        new (m_buffer + m_size) T(value);
        m_size = newSize;
    }
    void reserve(int capacity);

private:
    T* m_buffer;
    int m_size;
    int m_buffer_size;
};

class tu_string {
public:
    int size() const
    {
        if (m_heap.m_all_ones == 0xFF)
            return m_heap.m_size - 1;
        return m_local.m_size - 1;
    }
    const char* c_str() const
    {
        if (m_local.m_size == -1)
            return m_heap.m_buffer;
        return m_local.m_buffer;
    }

private:
    struct Local { signed char m_size; char m_buffer[15]; };
    struct Heap { unsigned char m_all_ones; int m_size; int m_capacity; char* m_buffer; };
    union {
        Local m_local;
        Heap m_heap;
    };
};

class character {
public:
    virtual void firstMethod0();
    virtual void firstMethod1();
    virtual bool is(int type);

    unsigned char unknown4[64];
    tu_string m_name;                      // +68
    unsigned char unknown84[100];
    array<character*> m_display_list;      // +184
};

}

class RenderFX {
public:
    struct DepthSearchEntry {
        DepthSearchEntry(gameswf::character* character, const char* path)
            : character(character), path(path)
        {
        }
        gameswf::character* character;
        const char* path;
    };

    gameswf::character* DepthSearch(int depth);

private:
    unsigned char unknown0[24];
    gameswf::array<int> m_depthStarts;                // +24
    unsigned char unknown36[4];
    gameswf::array<DepthSearchEntry> m_depthEntries;  // +40
};

gameswf::character* RenderFX::DepthSearch(int depth)
{
    int begin = m_depthStarts[depth];
    int end = depth + 1 < m_depthStarts.size() ? m_depthStarts[depth + 1] : m_depthEntries.size();
    m_depthStarts.push_back(m_depthEntries.size());

    int i = begin;
    const char* lastPath = 0;
    const char* separator = 0;
    for (; i < end; ++i) {
        DepthSearchEntry& entry = m_depthEntries[i];
        const char* path = entry.path;
        if (!path)
            return 0;
        if (path != lastPath) {
            separator = strchr(path, '.');
            if (!separator)
                separator = path + strlen(path);
        }
        lastPath = path;

        gameswf::character* character = entry.character;
        int length = separator - path;
        const char* childPath = path;
        if (length == character->m_name.size()
            && strncmp(character->m_name.c_str(), path, length) == 0) {
            if (*separator == 0)
                return character;
            childPath = separator + 1;
        }

        if (character->is(2)) {
            for (int j = 0; j < character->m_display_list.size(); ++j)
                m_depthEntries.push_back(DepthSearchEntry(character->m_display_list[j], childPath));
        }
    }

    if (m_depthStarts.back() == m_depthEntries.size())
        return 0;
    return DepthSearch(depth + 1);
}
