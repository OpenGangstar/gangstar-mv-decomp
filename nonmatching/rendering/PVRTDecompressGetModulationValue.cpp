// Reconstructed from Miami retail assembly (PVRTDecompress.cpp).
// GetModulationValue reads the modulation value of one pixel of a PVRTC
// block pair. X and Y are first mapped into the local 2x2 block window.
// Directly stored modulation values map through RepVals0. In 2bpp mode,
// a pixel that was not stored is interpolated from its neighbours:
// horizontally and vertically (mode 1), horizontally (mode 2) or
// vertically (mode 3). In 4bpp mode with punch-through encoding the
// values map through RepVals1, and value 2 marks a punch-through
// (transparent) pixel. It is a file-local helper in retail, so the
// definition is static and marked used to keep it in the object.

static __attribute__((used)) void GetModulationValue(int x, int y, const int Do2bitMode,
                                                     const int ModulationVals[8][16],
                                                     const int ModulationModes[8][16],
                                                     int* Mod, int* DoPT)
{
    static const int RepVals0[4] = {0, 3, 5, 8};
    static const int RepVals1[4] = {0, 4, 4, 8};

    int ModVal;

    y = (y & 0x3) | ((~y & 0x2) << 1);
    if (Do2bitMode)
        x = (x & 0x7) | ((~x & 0x4) << 1);
    else
        x = (x & 0x3) | ((~x & 0x2) << 1);

    *DoPT = 0;

    if (ModulationModes[y][x] == 0) {
        ModVal = RepVals0[ModulationVals[y][x]];
    } else if (Do2bitMode) {
        if (((x ^ y) & 1) == 0) {
            ModVal = RepVals0[ModulationVals[y][x]];
        } else if (ModulationModes[y][x] == 1) {
            ModVal = (RepVals0[ModulationVals[y - 1][x]] + RepVals0[ModulationVals[y + 1][x]]
                      + RepVals0[ModulationVals[y][x - 1]] + RepVals0[ModulationVals[y][x + 1]] + 2)
                     / 4;
        } else if (ModulationModes[y][x] == 2) {
            ModVal = (RepVals0[ModulationVals[y][x - 1]] + RepVals0[ModulationVals[y][x + 1]] + 1) / 2;
        } else {
            ModVal = (RepVals0[ModulationVals[y - 1][x]] + RepVals0[ModulationVals[y + 1][x]] + 1) / 2;
        }
    } else {
        ModVal = RepVals1[ModulationVals[y][x]];
        *DoPT = ModulationVals[y][x] == 2;
    }

    *Mod = ModVal;
}
