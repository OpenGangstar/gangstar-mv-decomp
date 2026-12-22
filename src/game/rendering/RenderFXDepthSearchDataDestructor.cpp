// Reconstructed from Miami retail assembly.
//
// DepthSearchData's destructor is header-inline: retail keeps only a weak D1.
// `used` makes this translation unit emit it; the D2 body is discarded. Each
// member gameswf::array is cleared through an inlined resize(0).

inline void* operator new(unsigned int, void* place) { return place; }

namespace gameswf {

template <class T> class array {
public:
    ~array() { clear(); }

    void clear() { resize(0); }

    void resize(int new_size)
    {
        int old_size = m_size;
        for (int i = new_size; i < old_size; i++)
            (m_buffer + i)->~T();
        for (int i = old_size; i < new_size; i++)
            new (m_buffer + i) T();
        m_size = new_size;
        reserve(new_size);
    }

    void reserve(int capacity);

private:
    T* m_buffer;        // +0
    int m_size;         // +4
    int m_buffer_size;  // +8
    int m_flags;        // +12
};

}

class RenderFX {
public:
    struct DepthSearchEntry {
        DepthSearchEntry() : character(0), depth(0) {}

        void* character;
        int depth;
    };

    struct DepthSearchData {
        __attribute__((used)) ~DepthSearchData() {}

        gameswf::array<int> depths;                 // +0
        gameswf::array<DepthSearchEntry> entries;   // +16
    };
};
