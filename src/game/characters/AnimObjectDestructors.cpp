// AnimObject destructors (D2, D1). Reconstructed from Miami retail assembly.
// AnimObject's only virtual is Update (its key function, defined elsewhere), so
// the destructor is not virtual and there is no deleting destructor.

class AnimObject {
public:
    virtual void Update(int);
    ~AnimObject();
    void Unload();
};

AnimObject::~AnimObject()
{
    Unload();
}
