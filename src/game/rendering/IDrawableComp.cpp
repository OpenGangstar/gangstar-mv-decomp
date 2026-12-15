// Reconstructed from Miami retail assembly.

class IDrawable {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual int getDrawingLayer() const; // vtable +0x10

    static bool comp(IDrawable* left, IDrawable* right);
};

bool IDrawable::comp(IDrawable* left, IDrawable* right)
{
    return left->getDrawingLayer() < right->getDrawingLayer();
}
