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
    int i;
    for (i = 0; i < 14 && gMetatypeSwaps[i].from != metatype; ++i)
        ;
    if (i == 14)
        return metatype;
    return gMetatypeSwaps[i].to;
}
