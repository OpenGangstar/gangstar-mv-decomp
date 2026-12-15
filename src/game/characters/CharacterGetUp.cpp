// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional.

namespace Data { class AnimationSet; }

class Character;

struct CharacterDispatch {
    void* unknown0[98];
    void (*setAnimation)(Character*, int animation, float speed, bool, int, int, bool); // +392
};

class AnimationManager {
public:
    static AnimationManager* getInstance();
    void switchAnimation(Data::AnimationSet& set, int animation,
                         const Data::AnimationSet& source, int replacement) const;
    int getAnimation(const Data::AnimationSet& set, int animation) const;
};

class Character {
public:
    void getUp();
    void resetCollisions();

private:
    Data::AnimationSet& animationSet()
    {
        return *reinterpret_cast<Data::AnimationSet*>(unknown44);
    }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x2c - 0x4];
    unsigned char unknown44[0x560 - 0x2c]; // +44: animation set
    int unknown1376;                       // +1376
    unsigned char unknown1380[0x5a9 - 0x564];
    bool unknown1449;                      // +1449
    unsigned char unknown1450[0x5ac - 0x5aa];
    int unknown1452;                       // +1452
};

void Character::getUp()
{
    AnimationManager::getInstance()->switchAnimation(animationSet(), 103, animationSet(), 75);
    if (AnimationManager::getInstance()->getAnimation(animationSet(), 103) > 0) {
        dispatch->setAnimation(this, 103, 1.0f, false, 6, 125, false);
        unknown1452 = 0;
        unknown1449 = true;
    }
    resetCollisions();
    unknown1376 = 0;
}
