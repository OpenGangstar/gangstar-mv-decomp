// Reconstructed from Miami retail assembly.

class Vehicle;

extern Vehicle* gChasedVehicle;
extern int gForceRespawnTime;

class SpawnZone {
public:
    static void EnableSpawns(bool enabled);
    static void SetChasedVehicle(Vehicle* vehicle);
    static Vehicle* GetChasedVehicle();

    static bool s_spawnEnabled;
};

void SpawnZone::EnableSpawns(bool enabled)
{
    s_spawnEnabled = enabled;
}

void SpawnZone::SetChasedVehicle(Vehicle* vehicle)
{
    gChasedVehicle = vehicle;
}

Vehicle* SpawnZone::GetChasedVehicle()
{
    return gChasedVehicle;
}

bool IsForceRespawn()
{
    return gForceRespawnTime > 0;
}
