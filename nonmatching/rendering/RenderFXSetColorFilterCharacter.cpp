// Adapted from WCH src/game/rendering/menufx.cpp (69988911),
// RenderFX::SetColorFilter(gameswf::character*, int, unsigned int), to the
// Miami retail shape: the character's current gameswf::effect (pointer at
// +0x60) is copied, the selected glow/drop-shadow filter colour (filter
// types 0 and 2) is rewritten in the copy, and the copy is applied through
// character::set_effect. gameswf::array<filter>::resize/reserve and
// set_effect stay external.

inline void* operator new(unsigned int, void* place) { return place; }

namespace gameswf {
template <class T>
class array {
public:
    array() : m_buffer(0), m_size(0), m_buffer_size(0), m_flag(false) {}
    array(const array<T>& other) : m_buffer(0), m_size(0), m_buffer_size(0), m_flag(false)
    {
        operator=(other);
    }
    ~array()
    {
        resize(0);
        reserve(0);
    }
    void operator=(const array<T>& other)
    {
        resize(other.size());
        for (int i = 0; i < m_size; i++)
            *(m_buffer + i) = other[i];
    }
    int size() const { return m_size; }
    T& operator[](int index) { return m_buffer[index]; }
    const T& operator[](int index) const { return m_buffer[index]; }
    void resize(int newSize);
    void reserve(int capacity);

private:
    T* m_buffer;
    int m_size;
    int m_buffer_size;
    bool m_flag;
};

struct filter {
    int type;                     // +0: 0 = drop shadow, 2 = glow
    unsigned char color[4];       // +4: r, g, b, a
    int unknown8[9];
};

struct effect {
    int blendMode;                // +0
    array<filter> filters;        // +4
};

class character {
public:
    const effect& get_effect() const { return *m_effect; }
    void set_effect(const effect& value);

private:
    unsigned char unknown0[0x60];
    effect* m_effect;             // +0x60
};
}

class RenderFX {
public:
    void SetColorFilter(gameswf::character* character, int filter, unsigned int color);
};

void RenderFX::SetColorFilter(gameswf::character* character, int filter, unsigned int color)
{
    if (!character || filter < 0)
        return;

    const gameswf::effect& current = character->get_effect();
    if (filter >= current.filters.size())
        return;

    gameswf::effect value = current;
    gameswf::filter& entry = value.filters[filter];
    switch (entry.type) {
    case 0:
        entry.color[1] = color >> 8;
        entry.color[2] = color >> 16;
        entry.color[0] = color;
        entry.color[3] = color >> 24;
        break;
    case 2:
        entry.color[1] = color >> 8;
        entry.color[2] = color >> 16;
        entry.color[0] = color;
        entry.color[3] = color >> 24;
        break;
    }
    character->set_effect(value);
}
