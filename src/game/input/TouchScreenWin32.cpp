// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenWin32.h.
// License retained in ../rendering/WCH-LICENSE.txt.

// Isolated member declarations. Inheritance, vtable and layout are not modeled.
// Return types follow the reference and remain provisional for Miami.
class TouchScreenWin32 {
public:
    short getLeftBound() const;
    short getRightBound() const;
    short getTopBound() const;
    short getBottomBound() const;
};

short __attribute__((weak)) TouchScreenWin32::getLeftBound() const
{
    return 0;
}

short __attribute__((weak)) TouchScreenWin32::getRightBound() const
{
    return 0;
}

short __attribute__((weak)) TouchScreenWin32::getTopBound() const
{
    return 0;
}

short __attribute__((weak)) TouchScreenWin32::getBottomBound() const
{
    return 0;
}
