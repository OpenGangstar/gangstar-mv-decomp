// Reconstructed from Miami retail assembly.
// IEventReceiver destructors (D1 and D0). The destructor is inline, so retail
// keeps weak COMDAT copies of D1 and D0 (with D1 inlined) and no D2.
// The used attribute makes this translation unit emit them.

class IEvent;
class EventManager;

class IEventReceiver {
public:
    virtual void onEvent(const IEvent* event, const EventManager* manager);
    __attribute__((used)) virtual ~IEventReceiver() {}
};
