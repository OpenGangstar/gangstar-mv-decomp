// MenuManager::getTextWidth. Reconstructed from Miami retail assembly; no
// WCH counterpart. Built with -fstack-protector. Reads the "textWidth"
// member of the chosen text clip and returns it as an int, or -1 when
// there is no clip.

namespace gameswf {

void free_internal(void* buffer, unsigned int size);

class tu_string {
public:
    tu_string(const char* text);
    ~tu_string()
    {
        if (m_heap.m_all_ones == -1)
            free_internal(m_heap.m_buffer, m_heap.m_capacity);
    }

private:
    struct Local {
        signed char m_size;
        char m_buffer[19];
    };
    struct Heap {
        signed char m_all_ones;
        int m_size;
        int m_capacity;
        char* m_buffer;
        unsigned int m_flags;
    };
    union {
        Local m_local;
        Heap m_heap;
    };
};

class as_value {
public:
    as_value() : m_type(0), m_flags(0) {}
    ~as_value() { drop_refs(); }
    double to_number() const;
    void drop_refs();

private:
    unsigned char m_type;
    unsigned char m_flags;
    int unknown4;
    int unknown8;
};

class character {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual bool get_member(const tu_string& name, as_value* value);  // +32
};

}  // namespace gameswf

class MenuManager {
public:
    enum eText {};

    int getTextWidth(eText text) const;

private:
    unsigned char unobserved0[376];
    gameswf::character* texts[1];  // +376
};

int MenuManager::getTextWidth(eText text) const
{
    gameswf::character* clip = texts[text];
    if (!clip)
        return -1;
    gameswf::as_value value;
    clip->get_member(gameswf::tu_string("textWidth"), &value);
    return static_cast<int>(value.to_number());
}
