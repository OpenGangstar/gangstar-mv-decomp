// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: vptr then three cleared words (+8..+16).

class World {
public:
    World();
    virtual void slot0();

private:
    int unknown4;
    int unknown8;  // +8
    int unknown12; // +12
    int unknown16; // +16
};

World::World()
{
    unknown8 = 0;
    unknown12 = 0;
    unknown16 = 0;
}
