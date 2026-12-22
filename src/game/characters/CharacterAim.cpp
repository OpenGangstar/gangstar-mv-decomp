// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; field names are provisional.

class LevelObject;

class GameObjectManager {
public:
    static bool isBoat(LevelObject* object);
    static bool isMoto(LevelObject* object);
};

class AnimatorTreeSelector {
public:
    void setBlend9Weights(int blender, float first, float second);
    void setBlend2_5Weights(int blender, float first, float second);
};

struct AnimationDescriptor {
    int unknown0;
    int blender; // +4
};

namespace Data { class AnimationSet; }

class AnimationManager {
public:
    static AnimationManager* getInstance();
    static AnimationDescriptor* getAnimationDescriptor(int animation);
    int getAnimation(const Data::AnimationSet& set, int animation) const;
};

class Character {
public:
    bool isInAVehicle() const;
    void aim(float first, float second);

private:
    const Data::AnimationSet& animationSet() const
    {
        return *reinterpret_cast<const Data::AnimationSet*>(unknown44);
    }

    const void* dispatch;
    unsigned char unknown4[0x2c - 0x4];
    unsigned char unknown44[0x300 - 0x2c];  // +44: animation set
    AnimatorTreeSelector* treeSelector;     // +768
    unsigned char unknown772[0x33c - 0x304];
    int vehicleAimAnimation;                // +828
    unsigned char unknown832[0x35c - 0x340];
    int aimAnimation;                       // +860
    unsigned char unknown864[0x558 - 0x360];
    LevelObject* vehicle;                   // +0x558
};

void Character::aim(float first, float second)
{
    if (isInAVehicle() && (GameObjectManager::isBoat(vehicle) || GameObjectManager::isMoto(vehicle))) {
        int animation = AnimationManager::getInstance()->getAnimation(animationSet(), 2);
        if (animation == vehicleAimAnimation)
            treeSelector->setBlend2_5Weights(
                AnimationManager::getInstance()->getAnimationDescriptor(animation)->blender, first, second);
    } else {
        int animation = AnimationManager::getInstance()->getAnimation(animationSet(), 1);
        if (animation == aimAnimation)
            treeSelector->setBlend9Weights(
                AnimationManager::getInstance()->getAnimationDescriptor(animation)->blender, first, second);
    }
}
