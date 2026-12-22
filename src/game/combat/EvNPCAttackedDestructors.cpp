// EvNPCAttacked inline destructors (weak COMDAT).
// Reconstructed from Miami retail assembly.

class IEvent {
public:
    virtual ~IEvent() {}
    virtual int getEventID() const { return m_eventID; }

    int m_eventID;
};

class Character;

class EvNPCAttacked : public IEvent {
public:
    __attribute__((used)) virtual ~EvNPCAttacked() {}

    Character* m_attacker;
    Character* m_victim;
};
