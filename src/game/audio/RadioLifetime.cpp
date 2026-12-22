// Reconstructed from Miami retail assembly.
// Radio HUD element constructor and destructor. The destructor is inline, so
// retail keeps weak COMDAT copies of D1 and D0 and no D2.

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

#define RADIO_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\Elements\\Radio.cpp"

class ASprite;

class AnimObject {
public:
    AnimObject();
    ~AnimObject();

    unsigned char unknown00[40];
    ASprite* sprite;                        // +40
};

// Vtable layout only: 17 primary slots and 7 slots in the second group give
// address points +8, +84 and +120.
class HudDrawable {
public:
    virtual ~HudDrawable();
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
    virtual void show();
};

class HudTouchable {
public:
    virtual ~HudTouchable();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
};

class HudUpdatable {
public:
    virtual void processTouch(long touch);
};

class HudElement : public HudDrawable, public HudTouchable, public HudUpdatable {
public:
    virtual ~HudElement();
};

class SwipeButton : public HudElement {
public:
    SwipeButton(ASprite* sprite, int frame);
    virtual void slot15();

    unsigned char unknown00c[92 - 12];
};

class Radio : public SwipeButton {
public:
    Radio(ASprite* sprite, int frame, int x, int y, int width, int height, int stations);
    virtual void show();
    __attribute__((used)) virtual ~Radio() { delete anim; }

private:
    AnimObject* anim;                       // +92
    int x;                                  // +96
    int y;                                  // +100
    int width;                              // +104
    int height;                             // +108
    int stations;                           // +112
    int selected;                           // +116
};

Radio::Radio(ASprite* sprite, int frame, int x, int y, int width, int height, int stations)
    : SwipeButton(sprite, frame), anim(new (RADIO_FILE, 20, 1) AnimObject), x(x), y(y), width(width),
      height(height), stations(stations), selected(0)
{
    anim->sprite = sprite;
}
