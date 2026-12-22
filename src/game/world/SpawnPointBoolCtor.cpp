// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: six cleared words then a unit scale at +28.

class SpawnPoint {
public:
    SpawnPoint(bool unused);
    virtual void slot0();

private:
    int unknown4;
    int unknown8;
    int unknown12;
    int unknown16;
    int unknown20;
    int unknown24;
    float scale; // +28
};

SpawnPoint::SpawnPoint(bool unused)
    : unknown4(0), unknown8(0), unknown12(0), unknown16(0), unknown20(0), unknown24(0),
      scale(1.0f)
{
}
