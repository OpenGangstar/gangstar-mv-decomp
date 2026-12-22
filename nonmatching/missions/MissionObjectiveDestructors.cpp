// MissionObjective inline destructors (weak COMDAT) and their this-adjusting thunks.
// Reconstructed from Miami retail assembly.
// Blocked candidate (tool); see the .md file next to this source.
// Partial Miami ABI view only: slot names are placeholders. The vtable offsets
// stored by the destructor (+8, +88 and +116 of a 128-byte vtable) fix the slot
// counts: 16 + 2 destructor slots, 2 destructor + 3 slots, and 1 slot.

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();

class MessageBase0 {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15)
};

class MessageBase1 {
public:
    virtual ~MessageBase1();
    UNOBSERVED_SLOT(18) UNOBSERVED_SLOT(19) UNOBSERVED_SLOT(20)
};

class MessageBase2 {
public:
    UNOBSERVED_SLOT(25)
};

#undef UNOBSERVED_SLOT

class Message : public MessageBase0, public MessageBase1, public MessageBase2 {
public:
    virtual ~Message();
};

class MissionObjective : public Message {
public:
    virtual void unobservedSlot0();
    __attribute__((used)) virtual ~MissionObjective() {}
};
