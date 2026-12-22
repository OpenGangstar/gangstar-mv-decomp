// WeaponManager::setup singleton accessor.
// Reconstructed from Miami retail assembly.

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();

    static WeaponManager* setup();

private:
    void* m_weapons;
    int m_count;
};

WeaponManager* WeaponManager::setup()
{
    static WeaponManager weaponManager;
    return &weaponManager;
}
