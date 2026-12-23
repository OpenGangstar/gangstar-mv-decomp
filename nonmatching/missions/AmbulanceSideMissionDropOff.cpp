// Nonmatching candidate for AmbulanceSideMission::dropOff (0x2e2e70, 316 bytes), see
// AmbulanceSideMissionDropOff.md. Compile inside src/game/missions/AmbulanceSideMission.cpp:
// the views below go before PhysicAttributes; ScriptManager, SideMission's isInCheckpointRange
// and isInCheckpointsRange, and the vector's size() and operator[] must also be declared. The
// AmbulanceSideMission fields are int delay (+0x30), bool started (+0x34) and bool
// inHospitalZone (+0x35).

class Vehicle {
public:
    void mobilize();
    void immobilize();

    unsigned char unknown0[0x3fb];
    bool passengerAboard;                                       // +1019
};

class Player : public LevelObject {
public:
    static Player* s_player;
};

struct PlayerDispatch {
    void* unknown0[17];
    Vehicle* (*getVehicle)(Player*);                            // +68
};

inline Vehicle* playerVehicle()
{
    Player* player = Player::s_player;
    return (*reinterpret_cast<const PlayerDispatch* const*>(player))->getVehicle(player);
}

class Script {
public:
    enum eType { TYPE_0 };
    void run();
};

bool AmbulanceSideMission::dropOff(vector3d<float> position, int elapsed)
{
    if (!inHospitalZone) {
        for (int i = 0; i < hospitals.size(); ++i) {
            if (hospitals[i] && isInCheckpointRange(position, hospitals[i]))
                inHospitalZone = true;
        }
    }
    if (inHospitalZone) {
        if (!playerVehicle()->passengerAboard) {
            ScriptManager::getInstance()->getScript(79, Script::TYPE_0)->run();
            playerVehicle()->immobilize();
            delay = 600;
            if (isInCheckpointsRange(position, hospitals))
                disableCheckpoints(hospitals);
            return false;
        }
        delay -= elapsed;
        if (delay <= 300) {
            if (started) {
                started = false;
                ScriptManager::getInstance()->getScript(78, Script::TYPE_0)->run();
                return false;
            }
            if (delay <= 0) {
                inHospitalZone = false;
                playerVehicle()->mobilize();
                return true;
            }
        }
    }
    return false;
}
