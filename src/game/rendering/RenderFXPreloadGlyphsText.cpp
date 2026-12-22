// Adapted from WCH src/game/rendering/menufx.cpp (69988911),
// RenderFX::PreloadGlyphs(const char*, ...), to the Miami retail shape:
// the filter is const, glyphs are appended with gameswf's templated
// push_back (the code point converts at the store), and the local
// gameswf::array<unsigned short> is cleared by its inline destructor
// (resize(0) then reserve(0)). The array carries a flag byte at +12.

inline void* operator new(unsigned int, void* place) { return place; }

namespace gameswf {
class filter;

unsigned int decode_next_unicode_character(const char** text);

template <class T>
class array {
public:
    array() : m_buffer(0), m_size(0), m_buffer_size(0), m_flag(false) {}
    ~array()
    {
        resize(0);
        reserve(0);
    }
    int size() const { return m_size; }
    T& operator[](int index) { return m_buffer[index]; }
    template <class S>
    void push_back(const S& value)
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
    bool m_flag;
};
}

class RenderFX {
public:
    int PreloadGlyphs(const char* text, const char* fontName, int size, bool bold, bool italic,
                      const gameswf::filter* filter);
    int PreloadGlyphs(unsigned short* glyphs, int count, const char* fontName, int size,
                      bool bold, bool italic, const gameswf::filter* filter);
};

int RenderFX::PreloadGlyphs(const char* text, const char* fontName, int size, bool bold,
                            bool italic, const gameswf::filter* filter)
{
    gameswf::array<unsigned short> glyphs;
    while (unsigned int codePoint = gameswf::decode_next_unicode_character(&text))
        glyphs.push_back(codePoint);
    int result = 0;
    if (glyphs.size() > 0)
        result = PreloadGlyphs(&glyphs[0], glyphs.size(), fontName, size, bold, italic, filter);
    return result;
}
