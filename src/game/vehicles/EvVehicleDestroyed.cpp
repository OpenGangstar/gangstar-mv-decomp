// Reconstructed from Miami retail assembly (EvVehicleDestroyed destructors).
// The destructor is inline (retail has only the weak D1 and D0, and D0
// carries the D1 body). `used` makes GCC emit it without the vtable; the
// D2 copy, which retail lacks, is discarded by the unit.

class Vehicle;

class IEvent {
public:
    explicit IEvent(int id) : eventID(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int eventID;
};

class EvVehicleDestroyed : public IEvent {
public:
    explicit EvVehicleDestroyed(Vehicle* destroyed) : IEvent(21), vehicle(destroyed) {}
    // Declared first so this file does not own EvVehicleDestroyed's vtable.
    virtual void keyFunction();
    virtual ~EvVehicleDestroyed() __attribute__((used)) {}

private:
    Vehicle* vehicle;
};
