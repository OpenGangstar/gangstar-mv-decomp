// Reconstructed from Miami retail assembly.
// CCustomBatchGridSceneNode::SViewRectSub: unless the new view rectangle is
// empty (zero width and zero height), walk every grid cell it covers, from
// truncated minimum to ceiled maximum. Cells also inside the old rectangle
// go to callback slot 3; cells outside it go to slot 2. Both slots receive
// the cell coordinates and the two pass-through ints. Slot and field names
// are inferred from use.

extern "C" float ceilf(float value);

class CCustomBatchGridSceneNode {
public:
    struct SViewRect {
        float X0;   // +0
        float Y0;   // +4
        float X1;   // +8
        float Y1;   // +0xc
    };

    class IViewCallback {
    public:
        virtual void slot0();
        virtual void slot1();
        virtual void onCellLeft(int x, int y, int first, int second);    // slot 2
        virtual void onCellKept(int x, int y, int first, int second);    // slot 3
    };

    void SViewRectSub(const SViewRect& view, const SViewRect& other, IViewCallback& callback,
                      int first, int second);
};

void CCustomBatchGridSceneNode::SViewRectSub(const SViewRect& view, const SViewRect& other,
                                             IViewCallback& callback, int first, int second)
{
    if (view.X1 - view.X0 == 0.0f && view.Y1 - view.Y0 == 0.0f)
        return;

    const int startY = (int)view.Y0;
    const int endY = (int)ceilf(view.Y1);
    const int startX = (int)view.X0;
    const int endX = (int)ceilf(view.X1);
    const int otherStartY = (int)other.Y0;
    const int otherEndY = (int)ceilf(other.Y1);
    const int otherStartX = (int)other.X0;
    const int otherEndX = (int)ceilf(other.X1);

    for (int y = startY; y < endY; ++y) {
        for (int x = startX; x < endX; ++x) {
            if (x >= otherStartX && x < otherEndX && y >= otherStartY && y < otherEndY)
                callback.onCellKept(x, y, first, second);
            else
                callback.onCellLeft(x, y, first, second);
        }
    }
}
