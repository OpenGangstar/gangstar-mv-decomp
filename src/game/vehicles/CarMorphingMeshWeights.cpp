// Reconstructed from Miami retail assembly. CCarMorphingMesh keeps its morph
// targets in a vector (+0x24 begin, +0x28 end) of 8-byte {target, weight}
// entries; entry 1 is the front weight and entry 2 the back weight.

struct MorphTarget {
    void* target;               // +0x00
    float weight;               // +0x04
};

class CCarMorphingMesh {
public:
    float getFrontWeight();
    float getBackWeight();

private:
    unsigned char unknown00[0x24];
    MorphTarget* targetsBegin;  // +0x24
    MorphTarget* targetsEnd;    // +0x28
};

float CCarMorphingMesh::getFrontWeight()
{
    return targetsBegin[1].weight;
}

float CCarMorphingMesh::getBackWeight()
{
    if (static_cast<unsigned int>(targetsEnd - targetsBegin) > 2)
        return targetsBegin[2].weight;
    return 0.0f;
}
