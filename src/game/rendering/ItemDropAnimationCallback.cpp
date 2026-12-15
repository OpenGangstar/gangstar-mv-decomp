// Reconstructed from Miami retail assembly.

namespace glitch {
namespace core {
template<class T>
class vector3d {
public:
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
}
namespace scene {
class ITimelineController;
}
}

class Item {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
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
    virtual glitch::core::vector3d<float> getPosition(); // vtable +0x5c

    static void drop(int type, glitch::core::vector3d<float> position, int amount, bool force);
    void lock();

    unsigned char unknown04[92];
    short amount; // +0x60
};

void onDropAnimationFinished(glitch::scene::ITimelineController*, void* data)
{
    Item* item = static_cast<Item*>(data);
    Item::drop(33, item->getPosition(), item->amount, false);
    item->lock();
}
