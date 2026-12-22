// Reconstructed from Miami retail assembly.
//
// The destructor is the only virtual and so the key function: the vtable is an
// uncredited extra definition linked at its retail address.

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};

namespace video {
class ITexture : public IReferenceCounted {};
class CMaterial;

class CVertexStreams {
public:
    ~CVertexStreams();
    int referenceCounter;
};

inline void intrusive_ptr_release(CVertexStreams* streams)
{
    if (__builtin_expect(--streams->referenceCounter == 0, 0))
        delete streams;
}
}  // namespace video

inline void intrusive_ptr_release(IReferenceCounted* object)
{
    object->drop();
}
}  // namespace glitch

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
}  // namespace boost

void operator delete(void*) throw();

namespace ASprite {
class Renderer {
public:
    virtual ~Renderer();

private:
    boost::intrusive_ptr<glitch::video::ITexture> m_texture;        // +4
    boost::intrusive_ptr<glitch::video::CMaterial> m_material;      // +8
    int m_quadCount;                                                // +12
    int m_vertexCount;                                              // +16
    boost::intrusive_ptr<glitch::video::CVertexStreams> m_streams;  // +20
};

extern Renderer* s_renderer;

Renderer::~Renderer()
{
    s_renderer = 0;
}
}  // namespace ASprite
