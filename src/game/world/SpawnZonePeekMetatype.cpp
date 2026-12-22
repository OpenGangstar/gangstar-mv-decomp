// Reconstructed from Miami retail assembly.
// Zone kinds 5, 16 and 17 take the metatype from the spawn point info's owner.

extern unsigned char* s_spawnMetatypes[];

struct SpawnZoneOwner {
    char unknown0[44];
    unsigned char metatype; // +44
};

struct SpawnPointInfo {
    char unknown0[36];
    SpawnZoneOwner* owner; // +36
};

class SpawnZone {
public:
    unsigned char peekSpawnedMetatype(const SpawnPointInfo& info) const;

private:
    char unknown0[40];
    int kind;               // +40
    unsigned char metatype; // +44
};

unsigned char SpawnZone::peekSpawnedMetatype(const SpawnPointInfo& info) const
{
    int index = metatype;
    if (kind == 16 || kind == 17 || kind == 5)
        index = info.owner->metatype;
    return *s_spawnMetatypes[index];
}
