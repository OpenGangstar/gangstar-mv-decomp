// Reconstructed from Miami retail assembly. Kept apart from
// CarMorphingMeshWeights.cpp because it calls getFrontWeight.

class CCarMorphingMesh {
public:
    float getFrontWeight();
    void setFrontWeight(float weight);
    void addFrontWeight(float delta);
};

void CCarMorphingMesh::addFrontWeight(float delta)
{
    setFrontWeight(getFrontWeight() + delta);
}
