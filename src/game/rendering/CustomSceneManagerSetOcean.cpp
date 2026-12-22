// Reconstructed from Miami retail assembly.
// CCustomSceneManager::setOcean. When the manager's helper (+0x28c)
// exists, the function first notifies the helper's object (+4) through its
// vtable slot 23. It then looks up the "ocean_lo-mesh" node in the given
// scene (looked up twice, as in retail). On that node it:
// - clears pass flag 0x01000000 in the current technique of material 0,
//   marking the pass dirty when the flag was set;
// - calls node vtable slot 53 with 140;
// - clears gDrawWaterFar.
// The material reference is released inline. Two __builtin_expect hints
// reproduce the retail block layout: the dirty store is inline, and the
// last-reference delete is out of line. Slot and field names are
// placeholders.

namespace glitch {
namespace video {
struct SRenderPass {
    int unknown0;
    unsigned int flags;          // +4
    unsigned char unknown8[40];
    bool dirty;                  // +48
};

struct STechnique {
    int unknown0;
    int unknown4;
    SRenderPass* passes;         // +8
};

struct CMaterialRenderer {
    unsigned char unknown0[24];
    STechnique* techniques;      // +24
};

class CMaterial {
public:
    ~CMaterial();
    unsigned char getTechnique() const;

    int referenceCount;          // +0
    CMaterialRenderer* renderer; // +4
};
}
}

namespace glitch { namespace video {
inline void intrusive_ptr_release(CMaterial* material)
{
    if (__builtin_expect(--material->referenceCount == 0, 0))
        delete material;
}
} }

namespace boost {
using glitch::video::intrusive_ptr_release;
template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    T* operator->() const { return px; }
private:
    T* px;
};
}

namespace glitch {
namespace scene {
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
    virtual void slot32();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void setSlot53(int value);

    ISceneNode* getSceneNodeFromUID(const char* uid);
};
}
}

class IOceanListener {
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
    virtual void onOceanChanged();
};

struct SOceanHelper {
    int unknown0;
    IOceanListener* listener;    // +4
};

extern bool gDrawWaterFar;

class CCustomSceneManager {
public:
    void setOcean(glitch::scene::ISceneNode* scene);

    unsigned char unknown0[0x28c];
    SOceanHelper* helper;        // +0x28c
};

void CCustomSceneManager::setOcean(glitch::scene::ISceneNode* scene)
{
    if (helper == 0)
        return;
    helper->listener->onOceanChanged();
    if (scene->getSceneNodeFromUID("ocean_lo-mesh") == 0)
        return;
    glitch::scene::ISceneNode* ocean = scene->getSceneNodeFromUID("ocean_lo-mesh");
    boost::intrusive_ptr<glitch::video::CMaterial> material = ocean->getMaterial(0);
    unsigned char technique = material->getTechnique();
    glitch::video::SRenderPass* pass = material->renderer->techniques[technique].passes;
    unsigned int flags = pass->flags;
    pass->flags = flags & ~0x01000000u;
    if (__builtin_expect((flags & 0x01000000u) != 0, 1))
        pass->dirty = true;
    ocean->setSlot53(140);
    gDrawWaterFar = false;
}
