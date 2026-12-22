// Reconstructed from Miami retail assembly.
// Partial Miami ABI views; Metro::slot0 is an undefined key function so the
// vtable stays external.

class LevelObject {
public:
    virtual ~LevelObject();
};

class Metro : public LevelObject {
public:
    virtual void slot0();
    virtual ~Metro();
    void clean();
};

Metro::~Metro()
{
    clean();
}
