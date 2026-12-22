// Cash::Cash, written from the Miami retail Thumb code. West Coast Hustle's
// constructor builds a digit table from a base frame; Miami's HUD cash
// element starts from HUD frame 66, takes its position and three layout
// values as arguments and uses fixed frames 65/76/77 with no icon.

class ASprite;

class HudPrimary {
public:
    virtual void primary0();
    virtual void primary1();
    virtual void primary2();
    virtual void primary3();
    virtual void primary4();
    virtual void primary5();
    virtual void primary6();
    virtual void primary7();
    virtual void primary8();
    virtual void primary9();
    virtual void primary10();
    virtual void primary11();
    virtual void primary12();
    virtual void primary13();
    virtual void primary14();
    virtual void primary15();
    virtual void primary16();
};

class HudSecondary {
public:
    virtual void secondary0();
    virtual void secondary1();
    virtual void secondary2();
    virtual void secondary3();
    virtual void secondary4();
};

class HudTertiary {
public:
    virtual void tertiary0();
};

class HudElement : public HudPrimary, public HudSecondary, public HudTertiary {
public:
    HudElement(ASprite* sprite, int frame, bool visible);

protected:
    unsigned char unknownc[52 - 12];
    int layoutC;
    int layoutA;
    int layoutB;
    unsigned char unknown40[88 - 64];
};

class Cash : public HudElement {
public:
    Cash(ASprite* sprite, int x, int y, int layoutA, int layoutB, int layoutC);
    virtual void primary0();

private:
    int cash;
    int signFrame;
    int commaFrame;
    int periodFrame;
    int iconFrame;
    int positionX;
    int positionY;
    bool alignedLeft;
    bool animating;
    unsigned char unknown76[140 - 118];
    bool flashing;
};

Cash::Cash(ASprite* sprite, int x, int y, int a, int b, int c)
    : HudElement(sprite, 66, true),
      cash(0),
      signFrame(65),
      commaFrame(76),
      periodFrame(77),
      iconFrame(-1),
      positionX(x),
      positionY(y),
      alignedLeft(true),
      animating(false),
      flashing(false)
{
    layoutA = a;
    layoutB = b;
    layoutC = c;
}
