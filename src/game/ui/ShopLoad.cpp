// Shop::Load. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/world/Shop.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami drops the idle animation, reads the radius from +80 and numbers car
// rental shops (metatype 52) and weapon shops (metatype 54) separately.

namespace Structs {

struct Checkpoint {
    unsigned char unknown0[80];
};

struct CheckpointShop : Checkpoint {
    int radius;  // 80
};

}  // namespace Structs

class LevelObject {
public:
    int GetMetatype();

protected:
    unsigned char unknown0[76];
};

class Checkpoint : public LevelObject {
public:
    void Load(const Structs::Checkpoint& data);

protected:
    int radius;  // 76
    unsigned char unknown80[12];
};

class MiniMap {
public:
    void registerForMapTracking(LevelObject* object, bool tracked);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unknown0[156];
    MiniMap* minimap;  // 156
};

class Shop : public Checkpoint {
public:
    void Load(const Structs::CheckpointShop& data);

    static int s_numShopRental;
    static int s_numShopWeapon;

private:
    int shopId;  // 92
};

void Shop::Load(const Structs::CheckpointShop& data)
{
    Checkpoint::Load(data);
    radius = data.radius;

    MiniMap* minimap = CHudManager::s_hudManager->minimap;
    if (minimap)
        minimap->registerForMapTracking(this, false);

    switch (GetMetatype()) {
    case 52:
        shopId = s_numShopRental;
        s_numShopRental++;
        break;
    case 54:
        shopId = s_numShopWeapon;
        s_numShopWeapon++;
        break;
    }
}
