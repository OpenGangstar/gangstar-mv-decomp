// Reconstructed from Miami retail assembly.
// Trail is the key-function class: its two-slot vtable is emitted here.

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;

private:
    void* vtable;
    int ReferenceCounter;
};

namespace video {
class CMaterial;
class ITexture : public IReferenceCounted {};
} // namespace video

namespace scene {
class IMeshBuffer : public IReferenceCounted {};
} // namespace scene
} // namespace glitch

inline void intrusive_ptr_release(const glitch::IReferenceCounted* p)
{
    p->drop();
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

private:
    T* px;
};

template <> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
} // namespace boost

class Trail {
public:
    virtual ~Trail();
    void CleanUp();

private:
    char unknown4[68];
    boost::intrusive_ptr<glitch::video::CMaterial> material;   // +72
    boost::intrusive_ptr<glitch::video::ITexture> texture;     // +76
    boost::intrusive_ptr<glitch::scene::IMeshBuffer> buffer;   // +80
    int unknown84;
};

Trail::~Trail()
{
    CleanUp();
}
