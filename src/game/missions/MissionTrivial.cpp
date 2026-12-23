// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only: the classes are declared without their virtual
// tables, and field names are provisional.

class IEvent;
class EventManager;

class IMissionCondition {
public:
    // Retail exports this body WEAK: it was an inline (header) body.
    __attribute__((used)) int cause() const { return -1; }
};

class MissionConditionBeQuick {
public:
    void draw();
};

void MissionConditionBeQuick::draw()
{
}

// MissionConditionDriveWell::draw is defined in MissionConditionDriveWell.cpp (its
// retail TU).

class MissionConditionProtectCar {
public:
    void draw();
    int cause() const;

private:
    unsigned char unknown0[8];
    int failCause; // +8
};

void MissionConditionProtectCar::draw()
{
}

int MissionConditionProtectCar::cause() const
{
    return failCause;
}

}

}
