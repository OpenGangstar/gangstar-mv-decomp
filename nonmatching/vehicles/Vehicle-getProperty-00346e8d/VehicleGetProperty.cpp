// Vehicle::getProperty(int), Miami reconstruction from retail assembly.
// No West Coast Hustle counterpart. Property ids 70 and 143..150 are vehicle properties; any other
// id goes to LevelObject. Several queries evaluate their virtual call twice (the first result is
// discarded), as retail does. Slot and field names are inferred from use.

class LevelObject {
public:
    virtual int getProperty(int property) const;

    virtual void slot01() const; virtual void slot02() const; virtual void slot03() const;
    virtual void slot04() const; virtual void slot05() const; virtual void slot06() const;
    virtual void slot07() const; virtual void slot08() const; virtual void slot09() const;
    virtual void slot10() const; virtual void slot11() const; virtual void slot12() const;
    virtual void slot13() const; virtual void slot14() const; virtual void slot15() const;
    virtual void slot16() const; virtual void slot17() const; virtual void slot18() const;
    virtual void slot19() const; virtual void slot20() const; virtual void slot21() const;
    virtual void slot22() const; virtual void slot23() const; virtual void slot24() const;
    virtual void slot25() const; virtual void slot26() const; virtual void slot27() const;
    virtual void slot28() const; virtual void slot29() const; virtual void slot30() const;
    virtual void slot31() const; virtual void slot32() const; virtual void slot33() const;
    virtual int getDriverCount() const;     // slot 34 (+136)
    virtual float getSpeed() const;         // slot 35 (+140)
    virtual void slot36() const; virtual void slot37() const; virtual void slot38() const;
    virtual void slot39() const; virtual void slot40() const; virtual void slot41() const;
    virtual void slot42() const; virtual void slot43() const; virtual void slot44() const;
    virtual void slot45() const; virtual void slot46() const; virtual void slot47() const;
    virtual void slot48() const; virtual void slot49() const; virtual void slot50() const;
    virtual void slot51() const; virtual void slot52() const; virtual void slot53() const;
    virtual void slot54() const; virtual void slot55() const; virtual void slot56() const;
    virtual void slot57() const; virtual void slot58() const; virtual void slot59() const;
    virtual void slot60() const; virtual void slot61() const; virtual void slot62() const;
    virtual void slot63() const; virtual void slot64() const; virtual void slot65() const;
    virtual void slot66() const; virtual void slot67() const; virtual void slot68() const;
    virtual void slot69() const; virtual void slot70() const; virtual void slot71() const;
    virtual void slot72() const; virtual void slot73() const; virtual void slot74() const;
    virtual void slot75() const; virtual void slot76() const;
    virtual int getPassengerCount() const;  // slot 77 (+308)
};

class Vehicle : public LevelObject {
public:
    int getProperty(int property) const;
    int getOpenedDoors() const;

private:
    unsigned char unobserved4[380];
    unsigned int stateFlags;      // 384: bit 27 queried by property 70
    unsigned char unobserved388[162];
    unsigned char movementFlags;  // 550 (0x226): bit 0 moving
    unsigned char unobserved551[89];
    void* driverSeat;             // 640
    unsigned char unobserved644[68];
    void* passengerSeats;         // 712
    unsigned char unobserved716[302];
    bool destroyedFlag;           // 1018 (0x3fa)
    bool parked;                  // 1019 (0x3fb)
};

int Vehicle::getProperty(int property) const
{
    switch (property) {
    case 70:
        return (stateFlags >> 27) & 1;
    case 143:
        getPassengerCount();
        return getPassengerCount();
    case 144:
        return destroyedFlag;
    case 145:
        getOpenedDoors();
        return getOpenedDoors();
    case 146:
        return driverSeat != 0;
    case 147:
        getSpeed();
        return static_cast<int>(getSpeed());
    case 148:
        if (!passengerSeats)
            return 0;
        getDriverCount();
        if (!passengerSeats)
            return 0;
        return getDriverCount();
    case 149:
        return 0;
    case 150:
        if (movementFlags & 1)
            getSpeed();
        return !parked && (movementFlags & 1) && getSpeed() > 0.0f;
    default:
        return LevelObject::getProperty(property);
    }
}
