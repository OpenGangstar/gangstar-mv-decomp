// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/SceneNodeManager.cpp:11. See src/game/world/WCH-LICENSE.txt.
// Flags: -fsigned-char (retail tests bits with signed ble; plain unsigned
// char emits beq at +0x8).

unsigned int crcReflect(unsigned int value, char bits)
{
    unsigned int result = 0;
    for (int index = 1; index <= bits; ++index) {
        if (value & 1u)
            result |= 1u << (bits - index);
        value >>= 1;
    }
    return result;
}
