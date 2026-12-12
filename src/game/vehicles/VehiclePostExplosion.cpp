// Adapted from WCH Vehicle.cpp:1029 at 69988911f45f44aa0abe5305ed57be7161e1d984.
// The reference MIT notice is retained in src/game/world/WCH-LICENSE.txt.
class Vehicle {
public:
    void postExplosion();

private:
    void immobilize();
    void hideWheels();

    // Partial declaration. Miami accesses these two fields with byte stores.
    unsigned char unmodeledPrefix[0x384];
    bool exploding;
    bool explosionFinished;
};

void Vehicle::postExplosion()
{
    exploding = false;
    explosionFinished = true;
    immobilize();
    hideWheels();
}

