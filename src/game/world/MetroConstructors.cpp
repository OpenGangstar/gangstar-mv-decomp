// Reconstructed from Miami retail assembly.
// Partial Miami ABI views; Metro::slot0 is an undefined key function so the
// vtable stays external.

class LevelObject {
public:
    LevelObject();
    virtual ~LevelObject();

private:
    char unknown4[40];
};

class Metro : public LevelObject {
public:
    Metro();
    virtual void slot0();

private:
    float unknown44; // +44
    int unknown48[4];
    int unknown64; // +64
    int unknown68;
    int unknown72;
    int unknown76;
    int unknown80;
    int unknown84;
    int unknown88;
    int unknown92;
    int unknown96;
    int unknown100;
    int unknown104;
    int pathIndex; // +108
};

Metro::Metro()
    : unknown44(0.0f), unknown64(0), unknown68(0), unknown72(0), unknown76(0), unknown80(0),
      unknown84(0), unknown88(0), unknown92(0), unknown96(0), unknown100(0), unknown104(0),
      pathIndex(-1)
{
}
