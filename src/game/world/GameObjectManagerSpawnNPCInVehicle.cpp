// Reconstructed from Miami retail assembly.
// Spawns an NPC (a random metatype from the vehicle's list when none is
// given), seats it as the driver, moves it to the vehicle and registers its
// object type. Uncalled virtuals are placeholders.

extern "C" long lrand48();
inline int rand() { return (int)lrand48(); }

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;
};
} // namespace core
} // namespace glitch

class Character;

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
    virtual glitch::core::vector3d<float> getPosition() const; // +92
    void setDriver(Character* driver);

    unsigned int metatypeCount() const { return metatypesEnd - metatypes; }

    char unknown4[820];
    int* metatypes;    // +824
    int* metatypesEnd; // +828
};

class Character {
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
    virtual void slot17(); // +68
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void setPosition(const glitch::core::vector3d<float>& position); // +108
    void initInVehicle(Vehicle* vehicle);

    char unknown4[32];
    unsigned char objectType; // +36
};

class AnimationManager {
public:
    static AnimationManager* getInstance();
    const void* getDrivingAnimList(Character& character, const Vehicle& vehicle) const;
};

class LevelObject {
public:
    static signed char s_type[];
};

class GameObjectManager {
public:
    Character* spawnNPCInVehicle(Vehicle* vehicle, int metatype);
    Character* SpawnGameObject(int metatype);
    void AddGameObjectOfType(int type);
};

Character* GameObjectManager::spawnNPCInVehicle(Vehicle* vehicle, int metatype)
{
    if (metatype == -1) {
        int random = rand();
        metatype = vehicle->metatypes[random % vehicle->metatypeCount()];
    }
    Character* character = SpawnGameObject(metatype);
    vehicle->setDriver(character);
    character->setPosition(vehicle->getPosition());
    character->slot17();
    character->setPosition(vehicle->getPosition());
    AnimationManager::getInstance()->getDrivingAnimList(*character, *vehicle);
    character->initInVehicle(vehicle);
    AddGameObjectOfType(LevelObject::s_type[character->objectType]);
    return character;
}
