// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.cpp, TouchScreenBase.h and src/game/core/Rct.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
// These declarations model only the ABI used by the reference overload.
template <class Coordinate>
struct Rct {
    virtual ~Rct();

    Coordinate left;
    Coordinate top;
    Coordinate right;
    Coordinate bottom;
};

class TouchScreenBase {
public:
    virtual ~TouchScreenBase();
    virtual void update(double elapsed);
    virtual short getLeftBound() const = 0;
    virtual short getRightBound() const = 0;
    virtual short getTopBound() const = 0;
    virtual short getBottomBound() const = 0;

    virtual Rct<short> getDimension() const;
    virtual void getDimension(Rct<short>& result) const;
};

void TouchScreenBase::getDimension(Rct<short>& result) const
{
    const short left = getLeftBound();
    const short top = getTopBound();
    const short right = getRightBound();
    const short bottom = getBottomBound();

    result.left = left;
    result.top = top;
    result.right = right;
    result.bottom = bottom;
}
