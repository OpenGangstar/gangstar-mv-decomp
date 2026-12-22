// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.cpp and src/game/core/Rct.h.
// See src/game/world/WCH-LICENSE.txt.
// Miami inlines Rct<short>::_validate into the by-value getDimension.

void operator delete(void*) throw();

namespace rct_detail {

template <class T> inline const T& minimum(const T& first, const T& second)
{
    return second < first ? second : first;
}

template <class T> inline const T& maximum(const T& first, const T& second)
{
    return first < second ? second : first;
}

}

template <class T> struct Rct {
    Rct(T left, T top, T right, T bottom) : left(left), top(top), right(right), bottom(bottom)
    {
        _validate();
    }
    virtual ~Rct() {}

    void _validate()
    {
        T orderedLeft = right;
        T orderedRight = left;
        if (!(right < left)) {
            orderedLeft = left;
            if (left < right)
                orderedRight = right;
        }
        T orderedTop = bottom;
        T orderedBottom = top;
        if (!(bottom < top)) {
            orderedTop = top;
            if (top < bottom)
                orderedBottom = bottom;
        }
        right = orderedRight;
        left = orderedLeft;
        top = orderedTop;
        bottom = orderedBottom;
    }

    T left;
    T top;
    T right;
    T bottom;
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
};

Rct<short> TouchScreenBase::getDimension() const
{
    const short left = getLeftBound();
    const short top = getTopBound();
    const short right = getRightBound();
    const short bottom = getBottomBound();

    return Rct<short>(left, top, right, bottom);
}
