// Reconstructed from Miami retail assembly (PVRTDecompress.cpp).
// TwiddleUV maps a block position to its index in PVRTC's twiddled
// (Morton) order: the bits of the Y and X positions are interleaved up to
// the smaller dimension, and the rest of the larger dimension's position
// is appended above them. It is a file-local helper in retail, so the
// definition is static and marked used to keep it in the object.

static __attribute__((used)) unsigned long TwiddleUV(unsigned long ySize, unsigned long xSize,
                                                     unsigned long yPos, unsigned long xPos)
{
    unsigned long minDimension;
    unsigned long maxValue;
    if (ySize < xSize) {
        minDimension = ySize;
        maxValue = xPos;
    } else {
        minDimension = xSize;
        maxValue = yPos;
    }

    unsigned long twiddled = 0;
    unsigned long srcBitPos = 1;
    unsigned long dstBitPos = 1;
    int shiftCount = 0;
    while (srcBitPos < minDimension) {
        if (yPos & srcBitPos)
            twiddled |= dstBitPos;
        if (xPos & srcBitPos)
            twiddled |= dstBitPos << 1;
        srcBitPos <<= 1;
        dstBitPos <<= 2;
        shiftCount += 1;
    }

    maxValue >>= shiftCount;
    twiddled |= maxValue << (2 * shiftCount);
    return twiddled;
}
