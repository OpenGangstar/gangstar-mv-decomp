// Reconstructed from Miami retail assembly. Setting the back morph weight
// (when a third target exists) clamps
// it to 1.0, and only on change stores it and marks the mesh dirty
// (+0x3c = -1, +0x40 = true). Layout matches CarMorphingMeshWeights.cpp.

struct MorphTarget {
    void* target;               // +0x00
    float weight;               // +0x04
};

class CCarMorphingMesh {
public:
    void setBackWeight(float weight);

private:
    unsigned char unknown00[0x24];
    MorphTarget* targetsBegin;  // +0x24
    MorphTarget* targetsEnd;    // +0x28
    unsigned char unknown2c[0x3c - 0x2c];
    int dirtyFrame;             // +0x3c
    bool dirty;                 // +0x40
};

void CCarMorphingMesh::setBackWeight(float weight)
{
    if (static_cast<unsigned int>(targetsEnd - targetsBegin) > 2) {
        weight = weight > 1.0f ? 1.0f : weight;
        MorphTarget* target = &targetsBegin[2];
        if (weight != target->weight) {
            target->weight = weight;
            dirtyFrame = -1;
            dirty = true;
        }
    }
}
