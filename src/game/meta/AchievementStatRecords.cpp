// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/meta/Achievements.cpp:379. See src/game/world/WCH-LICENSE.txt.
//
// Miami stat identifiers verified from retail assembly; several records
// (stoppie, wheelie, cover, distances, collectibles, side-mission clears)
// have no West Coast Hustle counterpart and are reconstructed directly.
// recordCarStolen ignores its vehicle type in Miami.

class Item {
public:
    int getId() const;
};

class AchievementManager {
public:
    void setMaxStat(int id, int value);
    void updateMaskStat(int id, int bit);
    void clearStat(int id);
    void incrementStat(int id, int amount);

    void recordStoppie(int value);
    void recordWheelie(int value);
    void recordShopCarRental(int bit);
    void recordShopWeapon(int bit);
    void recordBoatCollectible(const Item& item);
    void recordCarCollectible(const Item& item);
    void clearDeliverySideMission();
    void clearAmbulanceSideMission();
    void clearTaxiSideMission();
    void recordDeliverySideMission();
    void recordAmbulanceSideMission();
    void recordTaxiSideMission();
    void recordRanOverPed();
    void recordNbArrests();
    void recordCarStolen(int type);
    void recordCashSpent(int amount);
    void recordTimeInCover(int amount);
    void recordFallToDeath();
    void recordDistanceByBoat();
    void recordDistanceByChopper();
    void recordDistanceByCarBike();
    void recordDistanceOnFoot();
    void recordNumPplBurntStat();
};

void AchievementManager::recordStoppie(int value) { setMaxStat(26, value); }
void AchievementManager::recordWheelie(int value) { setMaxStat(25, value); }
void AchievementManager::recordShopCarRental(int bit) { updateMaskStat(38, bit); }
void AchievementManager::recordShopWeapon(int bit) { updateMaskStat(37, bit); }
void AchievementManager::recordBoatCollectible(const Item& item) { updateMaskStat(48, item.getId()); }
void AchievementManager::recordCarCollectible(const Item& item) { updateMaskStat(47, item.getId()); }
void AchievementManager::clearDeliverySideMission() { clearStat(44); }
void AchievementManager::clearAmbulanceSideMission() { clearStat(43); }
void AchievementManager::clearTaxiSideMission() { clearStat(42); }
void AchievementManager::recordDeliverySideMission() { incrementStat(44, 1); }
void AchievementManager::recordAmbulanceSideMission() { incrementStat(43, 1); }
void AchievementManager::recordTaxiSideMission() { incrementStat(42, 1); }
void AchievementManager::recordRanOverPed() { incrementStat(19, 1); }
void AchievementManager::recordNbArrests() { incrementStat(33, 1); }
void AchievementManager::recordCarStolen(int) { incrementStat(20, 1); }
void AchievementManager::recordCashSpent(int amount) { incrementStat(11, amount); }
void AchievementManager::recordTimeInCover(int amount) { incrementStat(32, amount); }
void AchievementManager::recordFallToDeath() { incrementStat(46, 1); }
void AchievementManager::recordDistanceByBoat() { incrementStat(28, 1); }
void AchievementManager::recordDistanceByChopper() { incrementStat(30, 1); }
void AchievementManager::recordDistanceByCarBike() { incrementStat(29, 1); }
void AchievementManager::recordDistanceOnFoot() { incrementStat(31, 1); }
void AchievementManager::recordNumPplBurntStat() { incrementStat(27, 1); }
