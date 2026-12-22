// MenuFX::State destructor. The state keeps two gameswf weak pointers at +72
// and +80; their proxies are released in reverse order. Retail binds the
// inline destructor WEAK and has no separate D2.

namespace gameswf {

void free_internal(void* pointer, unsigned int size);

class character;

struct weak_proxy {
    int refCount;
    bool alive;

    void dropRef()
    {
        if (--refCount == 0)
            free_internal(this, 0);
    }
};

template <class T>
class weak_ptr {
public:
    ~weak_ptr()
    {
        if (proxy)
            proxy->dropRef();
    }

private:
    weak_proxy* proxy;
    T* pointer;
};

}  // namespace gameswf

class MenuFX {
public:
    class State {
    public:
        virtual void unknown0();
        virtual ~State();

    private:
        unsigned char unknown4[68];
        gameswf::weak_ptr<gameswf::character> first;   // 72
        gameswf::weak_ptr<gameswf::character> second;  // 80
    };
};

__attribute__((weak)) MenuFX::State::~State()
{
}
