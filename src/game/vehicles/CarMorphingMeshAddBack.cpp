// Reconstructed from Miami retail assembly. Kept apart from the weight
// accessors because it calls getBackWeight and setBackWeight.

struct MorphTarget {
    void* target;               // +0x00
    float weight;               // +0x04
};

class CCarMorphingMesh {
public:
    float getBackWeight();
    void setBackWeight(float weight);
    void addBackWeight(float delta);

private:
    unsigned char unknown00[0x24];
    MorphTarget* targetsBegin;  // +0x24
    MorphTarget* targetsEnd;    // +0x28
};

void CCarMorphingMesh::addBackWeight(float delta)
{
    if (static_cast<unsigned int>(targetsEnd - targetsBegin) > 2)
        setBackWeight(getBackWeight() + delta);
}
