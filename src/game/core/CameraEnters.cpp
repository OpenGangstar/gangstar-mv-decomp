// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.

// Follow target flag byte at +0x3d7.
struct FollowTarget {
    unsigned char unknown0[0x3d7];
    bool followed;
};

class FollowCamera {
public:
    void enter();

    void* vtable;
    FollowTarget* target;       // +0x04
    unsigned char unknown8[0x18];
    bool entered;               // +0x20
};

void FollowCamera::enter()
{
    if (target)
        target->followed = true;
    entered = true;
}
