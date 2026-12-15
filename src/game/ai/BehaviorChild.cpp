// Reconstructed from Miami retail assembly (no WCH counterpart).
// Field meanings are not yet known; the constructor sets two -1 ids and
// clears three following words.

class Behavior {
public:
    class Child {
    public:
        Child();

    private:
        int unknown00;  // +0x00
        int unknown04;  // +0x04
        int unknown08;  // +0x08
        int unknown0c;  // +0x0c
        int unknown10;  // +0x10
    };
};

Behavior::Child::Child()
{
    unknown00 = -1;
    unknown04 = -1;
    unknown08 = 0;
    unknown0c = 0;
    unknown10 = 0;
}
