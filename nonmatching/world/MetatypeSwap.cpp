// Reconstructed from Miami retail assembly.
// Low-performance phones swap up to 14 metatypes for cheaper variants.

struct PhonePerf {
    char unknown0[40];
    bool swapMetatypes; // +40
};

struct MetatypeSwapEntry {
    int from;
    int to;
};

extern PhonePerf gPhonePerf;
extern MetatypeSwapEntry gMetatypeSwaps[];

int GetMetatype(int metatype)
{
    if (!gPhonePerf.swapMetatypes)
        return metatype;
    int i = 0;
    int from = gMetatypeSwaps[0].from;
    while (from != metatype) {
        if (++i == 14)
            return metatype;
        from = gMetatypeSwaps[i].from;
    }
    return gMetatypeSwaps[i].to;
}
