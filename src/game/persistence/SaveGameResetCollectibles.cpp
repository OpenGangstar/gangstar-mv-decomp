// Reconstructed from Miami retail assembly.
// SaveGame::ResetCollectibles sets every bit of the car and boat
// collectible switches (STLport vector<bool>, iterated bit by bit).

struct BitIterator {
    bool operator!=(const BitIterator& other) const { return p != other.p || offset != other.offset; }
    void operator++()
    {
        if (offset++ == 31) {
            offset = 0;
            ++p;
        }
    }
    unsigned int* p;
    unsigned int offset;
};

struct BitVector {
    BitIterator begin() const { return start; }
    BitIterator end() const { return finish; }
    BitIterator start;
    BitIterator finish;
    unsigned int* endOfStorage;
};

class SaveGame {
public:
    static void ResetCollectibles();
    static BitVector s_carCollectibleSwitch;
    static BitVector s_boatCollectibleSwitch;
};

static inline void SetAll(BitVector& bits)
{
    for (BitIterator it = bits.begin(); it != bits.end(); ++it)
        *it.p |= 1u << it.offset;
}

void SaveGame::ResetCollectibles()
{
    SetAll(s_carCollectibleSwitch);
    SetAll(s_boatCollectibleSwitch);
}
