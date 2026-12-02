// Adapted from OpenGangstar/gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/core/StateBase.h.
// Reference license retained in ../rendering/WCH-LICENSE.txt.

// Partial declaration for the layout-independent function body.
// The reference bool return and complete virtual layout remain provisional.
class StateBase {
public:
    bool isDrawable();
};

bool __attribute__((weak)) StateBase::isDrawable()
{
    return true;
}
