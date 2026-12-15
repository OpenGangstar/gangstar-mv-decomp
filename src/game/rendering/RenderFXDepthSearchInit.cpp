// Reconstructed from Miami retail assembly.
// RenderFX::DepthSearchData::Init: reset the breadth-first search queue and
// its per-depth start table, then seed depth 0 with (character, path).
// gameswf::array<T>::resize here has the Miami shape seen in retail:
// destruct any shrunk tail, no reserve for a zero size, default-construct
// any grown tail, then store the size. reserve() stays external.

inline void* operator new(unsigned int, void* place) { return place; }

namespace gameswf {
class character;

template <class T>
class array {
public:
    int size() const { return m_size; }
    void push_back(const T& value)
    {
        int newSize = m_size + 1;
        if (newSize > m_buffer_size)
            reserve(newSize + (newSize >> 1));
        new (m_buffer + m_size) T(value);
        m_size = newSize;
    }
    void resize(int newSize)
    {
        int oldSize = m_size;
        for (int i = newSize; i < oldSize; i++)
            (m_buffer + i)->~T();
        if (newSize != 0 && newSize > m_buffer_size)
            reserve(newSize + (newSize >> 1));
        for (int i = oldSize; i < newSize; i++)
            new (m_buffer + i) T();
        m_size = newSize;
    }
    void reserve(int capacity);

private:
    T* m_buffer;
    int m_size;
    int m_buffer_size;
};
}

class RenderFX {
public:
    struct DepthSearchEntry {
        DepthSearchEntry() : character(0), path(0) {}
        DepthSearchEntry(gameswf::character* c, const char* p) : character(c), path(p) {}
        gameswf::character* character;
        const char* path;
    };

    struct DepthSearchData {
        void Init(gameswf::character* character, const char* path);

        gameswf::array<int> depthStarts;           // +0
        int unknown12;                             // +12
        gameswf::array<DepthSearchEntry> entries;  // +16
    };
};

void RenderFX::DepthSearchData::Init(gameswf::character* character, const char* path)
{
    entries.resize(0);
    depthStarts.resize(0);
    depthStarts.push_back(entries.size());
    entries.push_back(DepthSearchEntry(character, path));
}
