// Inactive research source; see SpawnZoneUpdate.md. Uses the class views of src/game/world/SpawnPoint.cpp
// plus: SpawnPointInfo::owner, SpawnZone::GetVisiblePoints, HasFreeSlot, canSpawn, spawn and
// resetSpawnTime, MetatypeSpawnConstants::minTime (+8) and maxTime (+12), IsForceRespawn,
// PrintSpawnInfo and `extern bool g_printSpawnInfo`.

// Counts down the respawn delay, which a forced respawn skips, then spawns at the first
// visible point that allows it. A full zone goes on only for kind 17, and then only at points
// whose owner spawns metatype 204 or 205. As in retail, the test for 205 is not covered by the
// null test of the owner.
void SpawnZone::Update(int elapsed)
{
    if (IsForceRespawn()) {
        spawnTime = 0;
    } else if (spawnTime > 0) {
        spawnTime -= elapsed;
        return;
    }
    const bool hasFreeSlot = HasFreeSlot();
    if (hasFreeSlot || kind == 17) {
        GetVisiblePoints();
        for (unsigned int i = 0; i < visiblePoints.size(); ++i) {
            const SpawnPointInfo* info = visiblePoints.start[i];
            if (hasFreeSlot || (info->owner && info->owner->metatype == 204)
                || info->owner->metatype == 205) {
                if (canSpawn(*info)) {
                    spawn(*info);
                    if (g_printSpawnInfo)
                        PrintSpawnInfo();
                    const MetatypeSpawnConstants* constants = s_metatypesSpawnCst[metatype];
                    resetSpawnTime(constants->minTime, constants->maxTime);
                    break;
                }
            }
        }
    }
}
