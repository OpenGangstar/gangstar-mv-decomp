// Adapted from WCH Weapon.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984.
// The WCH source is MIT-licensed. This private candidate covers Miami show and hide.
namespace glitch {
namespace core {
template<class T> class CMatrix4;
}
namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
}
namespace scene {

// Partial primary interface through virtual slot 0x48. Uncalled parameter
// types are provisional, as in Miami's LevelObject drop-scene-node unit.
class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void*);
    virtual unsigned int getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool visible);
};

}
}

class Weapon {
public:
    void show();
    void hide();

private:
    bool isGun() const;
    bool isProjectile() const;
    bool isDouble() const;
    int getWeaponType() const;

    // Partial layout. The prefix includes inherited LevelObject storage.
    unsigned char beforeObjectFlags[0x04];
    unsigned short objectFlags;
    unsigned char beforeSceneNode[0x10 - 0x06];
    glitch::scene::ISceneNode* sceneNode;
    unsigned char beforeSecondSceneNode[0x94 - 0x14];
    glitch::scene::ISceneNode* secondSceneNode;
};

void Weapon::show()
{
    if ((objectFlags & 2u) && (isGun() || isProjectile() || getWeaponType() == 2)) {
        sceneNode->setVisible(true);
        if (isDouble())
            secondSceneNode->setVisible(true);
    }
}

void Weapon::hide()
{
    if (isGun() || isProjectile() || getWeaponType() == 2) {
        sceneNode->setVisible(false);
        if (isDouble())
            secondSceneNode->setVisible(false);
    }
}
