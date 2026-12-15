// Research adaptation of the Miami Vehicle::repair(bool) body; the WCH
// Vehicle::repair() at commit 69988911f45f44aa0abe5305ed57be7161e1d984 was
// used as the structural reference. See ../world/WCH-LICENSE.txt.
namespace glitch {
namespace video {
class CMaterial;
class ITexture;
}
}

namespace boost {
template<class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            ++*reinterpret_cast<int*>(px);
    }
    ~intrusive_ptr();
    intrusive_ptr& operator=(const intrusive_ptr& rhs);
    intrusive_ptr& operator=(T* rhs)
    {
        intrusive_ptr(rhs).swap(*this);
        return *this;
    }
    T* get() const { return px; }
    void swap(intrusive_ptr& rhs)
    {
        T* tmp = px;
        px = rhs.px;
        rhs.px = tmp;
    }

private:
    T* px;
};
}

namespace glitch {
namespace scene {
// Slot-only view of Miami's ISceneNode vtable (setVisible = 18,
// removeAnimator = 28, getMaterial = 33, slot 56 takes a bool).
class ISceneNode {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void setVisible(bool visible);
    virtual void slotB0();
    virtual void slotB1();
    virtual void slotB2();
    virtual void slotB3();
    virtual void slotB4();
    virtual void slotB5();
    virtual void slotB6();
    virtual void slotB7();
    virtual void slotB8();
    virtual void removeAnimator(void* animator);
    virtual void slotC0();
    virtual void slotC1();
    virtual void slotC2();
    virtual void slotC3();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);
    virtual void slotD0();
    virtual void slotD1();
    virtual void slotD2();
    virtual void slotD3();
    virtual void slotD4();
    virtual void slotD5();
    virtual void slotD6();
    virtual void slotD7();
    virtual void slotD8();
    virtual void slotD9();
    virtual void slotD10();
    virtual void slotD11();
    virtual void slotD12();
    virtual void slotD13();
    virtual void slotD14();
    virtual void slotD15();
    virtual void slotD16();
    virtual void slotD17();
    virtual void slotD18();
    virtual void slotD19();
    virtual void slotD20();
    virtual void slotD21();
    virtual void resetTransform(bool recursive);
};
}
}

namespace GS3DStuff {
enum eColorType { Color0 };
void SetAlpha(glitch::scene::ISceneNode* node, unsigned char alpha, eColorType type);
void ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial>& material,
                           boost::intrusive_ptr<glitch::video::ITexture>& texture);
}

class CCarMorphingMesh {
public:
    void setFrontWeight(float weight);
    void setBackWeight(float weight);
};

struct DoorTimeline {
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void setCurrentTime(int time);
    int unknown04;
    int unknown08;
    int unknown0C;
    int unknown10;
    int startTime;
};

class DoorAnimator {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual DoorTimeline* getTimeline();
};

class Vehicle {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual int getMaxHealth();
    virtual void slotB0();
    virtual void slotB1();
    virtual void slotB2();
    virtual void slotB3();
    virtual void slotB4();
    virtual void slotB5();
    virtual void slotB6();
    virtual void slotB7();
    virtual void slotB8();
    virtual void slotB9();
    virtual void slotB10();
    virtual void slotB11();
    virtual void slotB12();
    virtual void slotB13();
    virtual void slotB14();
    virtual void slotB15();
    virtual void slotB16();
    virtual void slotB17();
    virtual void slotB18();
    virtual void slotB19();
    virtual void slotB20();
    virtual void slotB21();
    virtual void slotB22();
    virtual void slotB23();
    virtual void slotB24();
    virtual void slotB25();
    virtual void slotB26();
    virtual void slotB27();
    virtual void slotB28();
    virtual void slotB29();
    virtual void slotB30();
    virtual void slotB31();
    virtual void slotB32();
    virtual void slotB33();
    virtual void slotB34();
    virtual void slotB35();
    virtual void slotB36();
    virtual void slotB37();
    virtual void slotB38();
    virtual void slotB39();
    virtual void slotB40();
    virtual void ResetBodyPosition();

    void repair(bool silent);

private:
    void enableSkinning(bool enabled);
    void toggleInterior(bool enabled);
    void _resetLights();
    void showWheels();
    void closeDoor(bool left);

    unsigned char before010[0x10 - 4];
    glitch::scene::ISceneNode* sceneNode;
    unsigned char before160[0x160 - 0x14];
    glitch::scene::ISceneNode* interiorNode;
    unsigned char before1bc[0x1bc - 0x164];
    boost::intrusive_ptr<glitch::video::ITexture> repairTexture;
    unsigned char before1c4[0x1c4 - 0x1c0];
    glitch::scene::ISceneNode* repairMaterialNode;
    bool repairMaterialPending;
    bool explosionFlag;
    unsigned char before270[0x270 - 0x1ca];
    glitch::scene::ISceneNode* enabledSceneNode;
    unsigned char before278[0x278 - 0x274];
    glitch::scene::ISceneNode* fallbackMaterialNode;
    unsigned char before28c[0x28c - 0x27c];
    DoorAnimator* leftDoorAnimator;
    DoorAnimator* rightDoorAnimator;
    unsigned char before2bc[0x2bc - 0x294];
    glitch::scene::ISceneNode* damageNodeA;
    unsigned char before2c8[0x2c8 - 0x2c0];
    glitch::scene::ISceneNode* damageNodeB;
    unsigned char before384[0x384 - 0x2cc];
    bool exploding;
    bool explosionFinished;
    unsigned char before388[0x388 - 0x386];
    int doorSoundSuppression;
    CCarMorphingMesh* morphingMesh;
    unsigned char before39c[0x39c - 0x390];
    int health;
    unsigned char before3c4[0x3c4 - 0x3a0];
    void* explosionAnimator;
    void* explosionTimeline;
    int unknown3cc;
};


void Vehicle::repair(bool silent)
{
    unknown3cc = -5000;
    if (enabledSceneNode)
        GS3DStuff::SetAlpha(enabledSceneNode, 255, GS3DStuff::Color0);
    if (sceneNode)
        GS3DStuff::SetAlpha(sceneNode, 255, GS3DStuff::Color0);
    if (damageNodeA)
        damageNodeA->setVisible(false);
    if (damageNodeB)
        damageNodeB->setVisible(false);
    if (explosionTimeline) {
        enableSkinning(false);
        toggleInterior(false);
        sceneNode->removeAnimator(explosionAnimator);
    }

    exploding = false;
    explosionFinished = false;
    explosionFlag = false;
    if (silent) {
        health = 10;
        return;
    }

    health = getMaxHealth();
    morphingMesh->setFrontWeight(0.0f);
    morphingMesh->setBackWeight(0.0f);
    if (repairMaterialPending) {
        boost::intrusive_ptr<glitch::video::CMaterial> material;
        if (repairMaterialNode)
            material = repairMaterialNode->getMaterial(0).get();
        else
            material = fallbackMaterialNode->getMaterial(0);
        GS3DStuff::ChangeMaterialTexture(material, repairTexture);
        repairMaterialPending = false;
    }
    _resetLights();
    showWheels();
    doorSoundSuppression = 2;
    closeDoor(true);
    leftDoorAnimator->getTimeline()->setCurrentTime(leftDoorAnimator->getTimeline()->startTime);
    closeDoor(false);
    rightDoorAnimator->getTimeline()->setCurrentTime(rightDoorAnimator->getTimeline()->startTime);
    sceneNode->resetTransform(true);
    if (interiorNode)
        interiorNode->resetTransform(true);
    ResetBodyPosition();
}
