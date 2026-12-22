// Adapted from WCH src/game/rendering/menufx.cpp RenderFX::Unload.
// Miami reads gameswf::s_render_handler directly and calls its reset (vtable
// slot 41). It resets the four controllers before releasing root and player.
// It also clears the file-name string, sets the low 24 bits of the word at
// +0x54, and only then clears the context.

namespace gameswf {
class root;
class player;
class character;

template <typename T>
class smart_ptr {
public:
    void set_ref(T* pointer);
private:
    T* m_ptr;
};

class tu_string {
public:
    void resize(int new_size);
private:
    unsigned char storage[16];
};

class render_handler {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40();
    virtual void reset();   // slot 41
};

extern render_handler* s_render_handler;
}

class RenderFX {
public:
    class Controller {
    public:
        void Reset();
    private:
        unsigned char storage[40];
    };

    void Unload();
    void SetContext(gameswf::character* character);

    unsigned char unknown0[0x38];
    gameswf::smart_ptr<gameswf::player> player;   // +0x38
    gameswf::smart_ptr<gameswf::root> root;       // +0x3c
    unsigned char unknown40[0x44 - 0x40];
    gameswf::tu_string fileName;                  // +0x44
    unsigned int flags;                           // +0x54
    Controller controllers[4];                    // +0x58
};

void RenderFX::Unload()
{
    gameswf::render_handler* handler = gameswf::s_render_handler;
    if (handler)
        handler->reset();
    for (int index = 0; index < 4; ++index)
        controllers[index].Reset();
    root.set_ref(0);
    player.set_ref(0);
    fileName.resize(0);
    flags |= 0xffffff;
    SetContext(0);
}
