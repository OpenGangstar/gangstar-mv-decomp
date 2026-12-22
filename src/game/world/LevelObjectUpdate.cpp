// Reconstructed from Miami retail assembly.
// Objects without a node pool are not updated; flag bit 1 marks objects that
// are set up but have no scene node yet.

class LevelObject {
public:
    virtual void setupSceneNode(int a, int b);
    virtual void update(int deltaTime);
    void Update(int deltaTime);

    static unsigned char s_nodePoolID[];

private:
    unsigned short flags; // +4
    char unknown6[10];
    void* sceneNode; // +16
    char unknown20[16];
    unsigned char metatype; // +36
};

void LevelObject::Update(int deltaTime)
{
    if (s_nodePoolID[metatype] == 0xff)
        return;
    if (sceneNode) {
        if (!(flags & 2))
            update(deltaTime);
    } else if (flags & 2) {
        setupSceneNode(0, 0);
    }
}
