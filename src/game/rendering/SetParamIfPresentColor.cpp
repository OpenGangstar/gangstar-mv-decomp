// Reconstructed from Miami retail assembly.
// Weak instantiation of a header template for glitch::video::SColor.

namespace boost {

template <bool B, class T = void> struct enable_if_c {
    typedef T type;
};

template <class Cond, class T = void> struct enable_if : public enable_if_c<Cond::value, T> {};

template <class T> class intrusive_ptr {
public:
    T* operator->() const { return px; }
    T* get() const { return px; }

private:
    T* px;
};

}

namespace glitch {

template <class T> class ISharedMemoryBlockHeader {};

namespace video {

enum E_SHADER_PARAMETER_TYPE {
    ESPT_NONE
};

struct SColor {
    unsigned char r, g, b, a;
};

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;
};

namespace detail {

template <class T> struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <class Material, class Header> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T& value);
};

}

class CMaterial
    : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    unsigned char unknown0[4];
    CMaterialRenderer* renderer;    // +4
};

}
}

template <class T>
void setParamIfPresent(boost::intrusive_ptr<glitch::video::CMaterial>& material,
                       glitch::video::E_SHADER_PARAMETER_TYPE type, T value)
{
    unsigned short id = material->renderer->getParameterID(type, 0);
    if (id != 0xffff)
        material->setParameter(id, 0, value);
}

template void setParamIfPresent<glitch::video::SColor>(
    boost::intrusive_ptr<glitch::video::CMaterial>& material,
    glitch::video::E_SHADER_PARAMETER_TYPE type, glitch::video::SColor value);
