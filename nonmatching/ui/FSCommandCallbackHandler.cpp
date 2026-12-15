// Reconstructed from Miami retail assembly. The character keeps a gameswf
// weak_ptr (proxy +44, pointer +48) to the object that owns the RenderFX
// instance (+148); the handler forwards the FSCommand when that object is alive.

class RenderFX {
public:
    void FSCommand(const char* command, const char* args);
};

namespace gameswf {

void free_internal(void* ptr, unsigned int size);

struct weak_proxy {
    int m_ref_count;  // +0
    bool m_alive;     // +4

    void add_ref() { m_ref_count++; }
    void drop_ref()
    {
        m_ref_count--;
        if (m_ref_count == 0)
            free_internal(this, 0);
    }
    bool is_alive() const { return m_alive; }
};

template <class T>
class smart_ptr {
public:
    void operator=(T* ptr) { set_ref(ptr); }
    T* operator->() const { return m_ptr; }

private:
    void set_ref(T* ptr)
    {
        if (ptr != m_ptr) {
            if (m_ptr)
                m_ptr->drop_ref();
            m_ptr = ptr;
            if (m_ptr)
                m_ptr->add_ref();
        }
    }

    T* m_ptr;
};

template <class T>
class weak_ptr {
public:
    T* get_ptr() const
    {
        check_proxy();
        return m_ptr;
    }

private:
    void check_proxy() const
    {
        if (m_ptr) {
            if (m_proxy->is_alive() == false) {
                m_proxy = 0;
                m_ptr = 0;
            }
        }
    }

    mutable smart_ptr<weak_proxy> m_proxy;
    mutable T* m_ptr;
};

struct fx_owner {
    unsigned char unobserved0[148];
    RenderFX* renderFX;  // +148
};

class character {
public:
    unsigned char unobserved0[44];
    weak_ptr<fx_owner> owner;  // +44
};

}  // namespace gameswf

static void __attribute__((used)) fscommand_callback_handler(gameswf::character* ch, const char* command, const char* args)
{
    gameswf::fx_owner* owner = ch->owner.get_ptr();
    if (owner)
        owner->renderFX->FSCommand(command, args);
}
