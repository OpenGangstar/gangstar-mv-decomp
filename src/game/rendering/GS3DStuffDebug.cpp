// Reconstructed from Miami retail assembly.

namespace glitch {
namespace video {
class IVideoDriver;
}
}

class LevelObject {
public:
    virtual void unknownVirtual0();
    virtual void unknownVirtual1();
    virtual void unknownVirtual2();
    virtual void unknownVirtual3();
    virtual void unknownVirtual4();
    virtual void unknownVirtual5();
    virtual void unknownVirtual6();
    virtual void unknownVirtual7();
    virtual void unknownVirtual8();
    virtual void unknownVirtual9();
    virtual void unknownVirtual10();
    virtual void unknownVirtual11();
    virtual void unknownVirtual12();
    virtual void unknownVirtual13();
    virtual void unknownVirtual14();
    virtual void unknownVirtual15();
    virtual void unknownVirtual16();
    virtual void unknownVirtual17();
    virtual void unknownVirtual18();
    virtual void unknownVirtual19();
    virtual void unknownVirtual20();
    virtual void unknownVirtual21();
    virtual void unknownVirtual22();
    virtual void unknownVirtual23();
    virtual void unknownVirtual24();
    virtual void unknownVirtual25();
    virtual void unknownVirtual26();
    virtual void unknownVirtual27();
    virtual void unknownVirtual28();
    virtual void unknownVirtual29();
    virtual void unknownVirtual30();
    virtual void unknownVirtual31();
    virtual void unknownVirtual32();
    virtual void unknownVirtual33();
    virtual void unknownVirtual34();
    virtual void unknownVirtual35();
    virtual void unknownVirtual36();
    virtual void unknownVirtual37();
    virtual void unknownVirtual38();
    virtual void unknownVirtual39();
    virtual void unknownVirtual40();
    virtual void unknownVirtual41();
    virtual void unknownVirtual42();
    virtual void unknownVirtual43();
    virtual void unknownVirtual44();
    virtual void unknownVirtual45();
    virtual void unknownVirtual46();
    virtual void unknownVirtual47();
    virtual void unknownVirtual48();
    virtual void unknownVirtual49();
    virtual void debug(glitch::video::IVideoDriver* driver);  // slot 50

    int getType() const { return s_type[m_typeIndex]; }

    static signed char s_type[];

    unsigned char unknown4[8];
    LevelObject* m_next;            // +12
    unsigned char unknown16[20];
    unsigned char m_typeIndex;      // +36
};

class GameObjectManager {
public:
    LevelObject* GetFirst(int list);
    static GameObjectManager* s_gom;
};

class GS3DStuff {
public:
    void debug(glitch::video::IVideoDriver* driver, int list, int type);
};

void GS3DStuff::debug(glitch::video::IVideoDriver* driver, int list, int type)
{
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(list); object; object = object->m_next) {
        if (object->getType() == type)
            object->debug(driver);
    }
}
