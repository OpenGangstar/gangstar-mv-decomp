// Reconstructed from Miami retail assembly.
// Partial Miami ABI view; LevelObject::slot0 is an undefined key function so
// the vtable stays external.

class LevelObject {
public:
    LevelObject();
    virtual void slot0();
    void setMapIcon(int icon);
    void setFrameActions(int actions);

private:
    unsigned short flags; // +4
    int unknown8;
    int unknown12;
    int unknown16;
    int unknown20;
    int unknown24;
    int unknown28;
    int unknown32;
    signed char metatype;  // +36
    signed char unknown37;
    signed char unknown38;
    unsigned short unknown40; // +40
};

LevelObject::LevelObject()
    : flags(0), unknown8(0), unknown12(0), unknown16(0), unknown20(0), unknown24(0),
      unknown28(0), unknown32(0), metatype(-1), unknown37(-1), unknown38(-1), unknown40(0)
{
    setMapIcon(-1);
    setFrameActions(-1);
}
