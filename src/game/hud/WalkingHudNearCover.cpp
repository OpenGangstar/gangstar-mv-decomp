// Reconstructed from Miami retail assembly.
// CWalkingHud::nearCover swaps the cover button frame (186 when the player
// can take cover, 185 otherwise), shows it while the HUD is visible and
// always marks the cover state.

class PlayerPrimary {
public:
    virtual void unknownPlayerSlot0();
    virtual void unknownPlayerSlot1();
    virtual void unknownPlayerSlot2();
    virtual void unknownPlayerSlot3();
    virtual void unknownPlayerSlot4();
    virtual void unknownPlayerSlot5();
    virtual void unknownPlayerSlot6();
    virtual void unknownPlayerSlot7();
    virtual void unknownPlayerSlot8();
    virtual void unknownPlayerSlot9();
    virtual void unknownPlayerSlot10();
    virtual void unknownPlayerSlot11();
    virtual void unknownPlayerSlot12();
    virtual void unknownPlayerSlot13();
    virtual void unknownPlayerSlot14();
    virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16();
    virtual void unknownPlayerSlot17();
    virtual void unknownPlayerSlot18();
    virtual void unknownPlayerSlot19();
    virtual void unknownPlayerSlot20();
    virtual void unknownPlayerSlot21();
    virtual void unknownPlayerSlot22();
    virtual void unknownPlayerSlot23();
    virtual void unknownPlayerSlot24();
    virtual void unknownPlayerSlot25();
    virtual void unknownPlayerSlot26();
    virtual void unknownPlayerSlot27();
    virtual void unknownPlayerSlot28();
    virtual void unknownPlayerSlot29();
    virtual void unknownPlayerSlot30();
    virtual void unknownPlayerSlot31();
    virtual void unknownPlayerSlot32();
    virtual void unknownPlayerSlot33();
    virtual bool isInCover();  // slot 34 (+136)
};

class Player : public PlayerPrimary {
public:
    static Player* s_player;
};

class VirtualButton {
public:
    virtual void unknownButtonSlot0();
    virtual void unknownButtonSlot1();
    virtual void unknownButtonSlot2();
    virtual void unknownButtonSlot3();
    virtual void show();  // slot 4 (+16)
    void setFrame(int frame);
};

class WalkingButtons {
public:
    unsigned char unobserved0[108];
    VirtualButton* coverButton;  // +108
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
};

class CWalkingHud : public IHud {
public:
    void nearCover();

    unsigned char unobserved4[4];
    unsigned int m_flags;        // +8; 0x200 = near cover
    unsigned char unobserved12[4];
    WalkingButtons* m_buttons;   // +16
};

void CWalkingHud::nearCover()
{
    if (isVisible()) {
        if (Player::s_player->isInCover())
            m_buttons->coverButton->setFrame(186);
        else
            m_buttons->coverButton->setFrame(185);
        m_buttons->coverButton->show();
    }
    m_flags |= 0x200;
}
