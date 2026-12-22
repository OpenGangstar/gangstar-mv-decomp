// AnimatorTreeSelector constructors (C1, C2) and destructors (D2, D1, D0).
// Reconstructed from Miami retail assembly. The destructor is the class's only
// virtual function, so the 16-byte vtable is emitted here as in retail.

class AnimatorTreeNode {
public:
    virtual ~AnimatorTreeNode() {}
    virtual void update(int) = 0;
};

class AnimatorTreeSelector {
public:
    AnimatorTreeSelector();
    virtual ~AnimatorTreeSelector();
    void resetAnimators();
    void resetBlenders();

private:
    enum { TREE_COUNT = 6 };

    AnimatorTreeNode* trees[TREE_COUNT];    // +4
    int currentTree;                        // +0x1c
    unsigned char unobserved20[0x24];
    int unknown44;                          // +0x44
    int unknown48;                          // +0x48
    unsigned char unobserved4c[8];
    int unknown54;                          // +0x54
};

void operator delete(void*) throw();

AnimatorTreeSelector::AnimatorTreeSelector()
    : currentTree(-1), unknown44(0), unknown48(0), unknown54(0)
{
    resetAnimators();
    resetBlenders();
    for (int i = 0; i < TREE_COUNT; ++i)
        trees[i] = 0;
}

AnimatorTreeSelector::~AnimatorTreeSelector()
{
    for (int i = 0; i < TREE_COUNT; ++i)
        delete trees[i];
}
