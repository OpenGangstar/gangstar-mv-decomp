// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/menufx.cpp:881-887. See src/game/world/WCH-LICENSE.txt.
// Miami sprite vtable slots: is +8, setPlayState +148, gotoFrame +332.

namespace gameswf {
class character;
}

namespace {
// Virtual-call view of a sprite character (slots 2, 37 and 83 named).
class SpriteCharacter {
public:
    virtual void slot0();
    virtual void slot1();
    virtual bool is(int type) const;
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
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void setPlayState(int state);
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
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual void slot77();
    virtual void slot78();
    virtual void slot79();
    virtual void slot80();
    virtual void slot81();
    virtual void slot82();
    virtual void gotoFrame(int frame);
};

// gameswf cast_to<sprite_instance>: type 2 test through the is() slot.
inline SpriteCharacter* castToSprite(gameswf::character* character)
{
    SpriteCharacter* sprite = reinterpret_cast<SpriteCharacter*>(character);
    if (sprite && sprite->is(2))
        return sprite;
    return 0;
}

}

class RenderFX {
public:
    void GotoFrame(gameswf::character* character, int frame, bool play);
};

void RenderFX::GotoFrame(gameswf::character* character, int frame, bool play)
{
    SpriteCharacter* sprite = castToSprite(character);
    if (sprite) {
        sprite->gotoFrame(frame);
        sprite->setPlayState(!play);
    }
}

