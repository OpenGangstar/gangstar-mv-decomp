// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.
// Unpacks a 0xAARRGGBB value into byte order R, G, B, A.

// The byte-aligned four-byte colour is returned in r0, so GCC builds it in
// a stack slot and reassembles it byte by byte.
struct HexaColor {
    HexaColor(unsigned char r, unsigned char g, unsigned char b, unsigned char a)
        : c0(r), c1(g), c2(b), c3(a) {}
    unsigned char c0, c1, c2, c3;
};

HexaColor FromHexa(unsigned int value)
{
    return HexaColor(value >> 16, value >> 8, value, value >> 24);
}
