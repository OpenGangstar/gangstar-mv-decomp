// Miami Vehicle::showOccupants / hideOccupants, reconstructed from the pinned
// Miami listing (no WCH counterpart). Layout offsets observed in this function
// only: driver at +0x280, passenger vector begin/end at +0x410/+0x414,
// character scene node at +0x10 and node flags at +0x11c.
struct SceneNode {
    unsigned char pad[0x11c];
    unsigned int flags;
};

#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

class Character {
public:
    VSLOT10(0) VSLOT10(1) VSLOT10(2) VSLOT10(3) VSLOT10(4)
    VSLOT10(5) VSLOT10(6) VSLOT10(7)
    VSLOT(80) VSLOT(81) VSLOT(82) VSLOT(83) VSLOT(84) VSLOT(85) VSLOT(86)
    virtual void show(bool force = false); // vtable +0x15c
    virtual void hide();                   // vtable +0x160

    bool isVisible() const { return m_node && (m_node->flags & 1); }

    unsigned char pad[0xc];
    SceneNode* m_node;
};

template <class T> struct PtrVector {
    T* m_begin;
    T* m_end;
    bool empty() const { return m_begin == m_end; }
    unsigned int size() const { return m_end - m_begin; }
    T& operator[](unsigned int i) { return m_begin[i]; }
};

class Vehicle {
public:
    void showOccupants();
    void hideOccupants();

    unsigned char pad0[0x280];
    Character* m_driver;
    unsigned char pad1[0x410 - 0x284];
    PtrVector<Character*> m_passengers;
};

void Vehicle::showOccupants()
{
    if (m_driver && !m_driver->isVisible())
        m_driver->show();
    if (!m_passengers.empty()) {
        for (int i = 0; static_cast<unsigned int>(i) < m_passengers.size(); ++i) {
            Character* passenger = m_passengers[i];
            if (passenger && !passenger->isVisible())
                passenger->show();
        }
    }
}

void Vehicle::hideOccupants()
{
    if (m_driver && m_driver->isVisible())
        m_driver->hide();
    if (!m_passengers.empty()) {
        for (int i = 0; static_cast<unsigned int>(i) < m_passengers.size(); ++i) {
            Character* passenger = m_passengers[i];
            if (passenger && passenger->isVisible())
                passenger->hide();
        }
    }
}
