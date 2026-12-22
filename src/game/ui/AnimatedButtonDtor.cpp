// AnimatedButton destructors. The button owns an AnimObject at +92; the inline
// VirtualButton destructor then restores the VirtualButton vtables before the
// HudElement base destructor runs. Retail binds all five symbols WEAK, so the
// destructor is inline; -finline-limit=50 keeps D1 out of line in D0.

class AnimObject {
public:
    ~AnimObject();
};

class HudPrimary {
public:
    virtual ~HudPrimary();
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
};

class HudSecondary {
public:
    virtual ~HudSecondary();
    virtual void secondary0();
    virtual void secondary1();
    virtual void secondary2();
};

class HudTertiary {
public:
    virtual void tertiary0();
};

class HudElement : public HudPrimary, public HudSecondary, public HudTertiary {
public:
    virtual ~HudElement();
};

class VirtualButton : public HudElement {
public:
    virtual void primary0();
    virtual ~VirtualButton() {}

protected:
    unsigned char unknown12[80];
};

class AnimatedButton : public VirtualButton {
public:
    virtual void primary1();
    virtual __attribute__((used)) ~AnimatedButton()
    {
        delete animation;
        animation = 0;
    }

private:
    AnimObject* animation;  // 92
};
