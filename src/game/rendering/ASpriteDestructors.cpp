// ASprite destructors (D2, D1 and the deleting D0).
// ASprite has one virtual function (its destructor), so its 16-byte vtable is emitted
// here as in retail. Only the destructor-relevant state is declared: the sprite texture
// is a boost::intrusive_ptr<glitch::video::ITexture> at +12.

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};

namespace video {
class ITexture : public IReferenceCounted {
};

}  // namespace video

inline void intrusive_ptr_release(IReferenceCounted* object)
{
    object->drop();
}
}  // namespace glitch

namespace boost {
template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }

    intrusive_ptr& operator=(T* rhs)
    {
        T* old = px;
        px = rhs;
        if (old != 0)
            intrusive_ptr_release(old);
        return *this;
    }

    operator bool() const { return px != 0; }

private:
    T* px;
};
}  // namespace boost

namespace glitch {
namespace video {
class CTextureManager {
public:
    void removeTexture(boost::intrusive_ptr<ITexture>& texture);
};
}  // namespace video
}  // namespace glitch

glitch::video::CTextureManager* GetTextureManager();

class ASprite {
public:
    virtual ~ASprite();
    void _erasePtr();

private:
    unsigned char unobserved4[8];
    boost::intrusive_ptr<glitch::video::ITexture> texture;   // +12
};

void operator delete(void*) throw();

ASprite::~ASprite()
{
    if (texture) {
        GetTextureManager()->removeTexture(texture);
        texture = 0;
    }
    _erasePtr();
}
