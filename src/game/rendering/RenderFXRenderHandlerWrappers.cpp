// Reconstructed from Miami retail assembly.

namespace gameswf {
enum orientation_mode { ORIENTATION_DEFAULT };

class render_handler {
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
    virtual void set_wire_frame(bool enabled);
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
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void set_orientation(orientation_mode mode);
};

extern render_handler* s_render_handler;
}

class RenderFX {
public:
    static void SetWireFrame(bool enabled);
    void SetOrientation(gameswf::orientation_mode mode);
};

void RenderFX::SetWireFrame(bool enabled)
{
    gameswf::s_render_handler->set_wire_frame(enabled);
}

void RenderFX::SetOrientation(gameswf::orientation_mode mode)
{
    gameswf::s_render_handler->set_orientation(mode);
}
