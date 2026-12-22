// Reconstructed from Miami retail assembly.
// Resets the per-metatype type, node-pool and pool-size tables.

class LevelObject {
public:
    static void setup();

    static signed char s_type[];
    static signed char s_nodePoolID[];
    static unsigned char s_nodePoolMinimumSize[];
};

void LevelObject::setup()
{
    for (int i = 0; i < 256; ++i) {
        s_type[i] = -1;
        s_nodePoolID[i] = -1;
        s_nodePoolMinimumSize[i] = 0;
    }
}
