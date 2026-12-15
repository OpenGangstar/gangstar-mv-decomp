// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp:128 and src/game/rendering/RenderFX.h.
// See src/game/world/WCH-LICENSE.txt.
//
// Miami inlines gameswf::array<T>::resize. For a pointer element type only
// the default construction of grown slots remains. Partial ABI views only.

typedef __builtin_va_list va_list;
#define va_start(list, last) __builtin_va_start(list, last)
#define va_end(list) __builtin_va_end(list)

inline void* operator new(unsigned int, void* where) { return where; }

namespace gameswf {
class character;

template<class T> class array {
public:
    void resize(int new_size)
    {
        int old_size = m_size;
        if (new_size < old_size) {
            for (int i = new_size; i < old_size; i++)
                (m_buffer + i)->~T();
        }
        for (int i = old_size; i < new_size; i++)
            new (m_buffer + i) T();
        m_size = new_size;
    }
    int size() const { return m_size; }
    T& operator[](int index) { return m_buffer[index]; }

    T* m_buffer;
    int m_size;
    int m_buffer_size;
};
}

class RenderFX {
public:
    gameswf::character* Find(const char* name);
};

class MenuFX : public RenderFX {
public:
    class State {
    public:
        virtual ~State();
    };
};

class MyMenuFX : public MenuFX {
public:
    void ClearStates();

    unsigned char unknown0[260];
    gameswf::array<State*> m_registeredStates; // +260
};

class MenuManager {
public:
    void formatMenuFXText(const char* name, const char* format, ...);
    void formatMenuFXText(gameswf::character* character, const char* format, ...);

    unsigned char unknown0[180];
    MyMenuFX* m_menuFX; // +180
};


void MyMenuFX::ClearStates()
{
    for (int index = 0; index < m_registeredStates.size(); ++index)
        delete m_registeredStates[index];
    m_registeredStates.resize(0);
}

void MenuManager::formatMenuFXText(const char* name, const char* format, ...)
{
    va_list arguments;
    va_start(arguments, format);
    formatMenuFXText(m_menuFX->Find(name), format, arguments);
    va_end(arguments);
}
