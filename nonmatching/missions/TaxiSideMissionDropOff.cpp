// TaxiSideMission::dropOff (nonmatching).
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional. The std::vector
// view only gives the three-pointer layout and the mangled name. LevelObject's
// slots before getPosition are placeholders and none of its virtuals is
// defined here, so no vtable is emitted.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
}
}

namespace std {
template<class T> class allocator;
template<class T, class A = allocator<T> > class vector {
    T* start;
    T* finish;
    T* endOfStorage;
};
}

using glitch::core::vector3d;

class LevelObject {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16(); virtual void slot17();
    virtual void slot18(); virtual void slot19(); virtual void slot20();
    virtual void slot21(); virtual void slot22();
    virtual vector3d<float> getPosition() const;                // +92
};

class Vehicle {
public:
    void mobilize();
    void immobilize();

    unsigned char unknown0[0x3fb];
    bool passengerAboard;           // +1019
};

class Player {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual Vehicle* getVehicle();                              // +68

    static Player* s_player;
};

class Character {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual bool isBusy();                                      // +268
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual void slot77();
    virtual void slot78();
    virtual void slot79();
    virtual void slot80();
    virtual void slot81();
    virtual void slot82();
    virtual void slot83();
    virtual void slot84();
    virtual void slot85();
    virtual void slot86();
    virtual void setDriving(bool driving);                      // +348

    void shutDown(bool shut);
    void stopDriving();

    unsigned short flags;           // +4
    unsigned char unknown6[0x4a0 - 0x6];
    bool driving;                   // +1184
    unsigned char unknown1185[0x584 - 0x4a1];
    unsigned int stateFlags;        // +1412
    unsigned char unknown1416[0x670 - 0x588];
    int aiState;                    // +1648
};

class Checkpoint;

class SideMission {
public:
    virtual void sideMissionKeyFunction();

    static bool isInCheckpointRange(vector3d<float> position, Checkpoint* checkpoint);
    static void removeCheckpoint(Checkpoint*& checkpoint);

protected:
    unsigned char unknown4[0x18 - 0x4];
    Character* npc;                 // +24
    unsigned char unknown28[0x20 - 0x1c];
};

class TaxiSideMission : public SideMission {
public:
    bool dropOff(vector3d<float> position, int dt);

private:
    Checkpoint* destination;        // +32
    int state;                      // +36
};

bool TaxiSideMission::dropOff(vector3d<float> position, int dt)
{
    if ((destination && isInCheckpointRange(position, destination)) || state > 0) {
        if (!Player::s_player->getVehicle()->passengerAboard) {
            Player::s_player->getVehicle()->immobilize();
            removeCheckpoint(destination);
            state = 1;
            return false;
        }
        if (npc->driving) {
            npc->shutDown(false);
            npc->aiState = 2;
            npc->setDriving(false);
            npc->stopDriving();
            npc->flags |= 0x80;
            return false;
        }
        if (__builtin_expect(npc->stateFlags & 0x2000000, 0)) {
            if (npc->isBusy())
                return false;
        }
        Player::s_player->getVehicle()->mobilize();
        state = 0;
        return true;
    }
    return false;
}
