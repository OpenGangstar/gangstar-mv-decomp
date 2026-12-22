// Reconstructed from Miami retail assembly.
// Map::draw scrolls and zooms the map texture through the material's
// texture matrix and blits the visible source rectangle into the scaled
// screen rectangle. A map placed on the top edge (y == 0) records its
// horizontal scaling offset in Map::s_iPadOffSet and shifts back to its
// unscaled x.

extern "C" int abs(int value);

namespace boost {
template <class T>
class intrusive_ptr {
public:
    T* operator->() const { return px; }
    T* get() const { return px; }

private:
    T* px;
};
}

namespace glitch {
namespace core {
template <class T>
struct vector2d {
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d operator*(T scalar) const { return vector2d(X * scalar, Y * scalar); }

    T X;
    T Y;
};

template <class T>
struct rect {
    struct {
        T X;
        T Y;
    } UpperLeftCorner, LowerRightCorner;
};

template <class T>
struct CMatrix4 {
    T M[16];
    bool definitelyIdentityMatrix;
};
}

namespace video {
class ITexture;
class CVertexAttributeMap;

struct SColor {
    unsigned char b, g, r, a;
    SColor(unsigned char pa, unsigned char pr, unsigned char pg, unsigned char pb) : b(pb), g(pg), r(pr), a(pa) {}
};

class CMaterial {
public:
    unsigned char getTechnique() const;
};

class IVideoDriver {
public:
    void setMaterial(const boost::intrusive_ptr<CMaterial>& material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap>* attributes);
};
}
}

// glitch::core::buildTextureTransform<float>(float, const vector2d<float>&,
// const vector2d<float>&, const vector2d<float>&).
extern "C" glitch::core::CMatrix4<float> _ZN6glitch4core21buildTextureTransformIfEENS0_8CMatrix4IT_EES3_RKNS0_8vector2dIS3_EES8_S8_(
    float rotate, const glitch::core::vector2d<float>& center,
    const glitch::core::vector2d<float>& translate, const glitch::core::vector2d<float>& scale);

// IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> >::setParameter(
// unsigned short, unsigned int, const CMatrix4<float>&).
extern "C" bool _ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterEtjRKNS_4core8CMatrix4IfEE(
    glitch::video::CMaterial* material, unsigned short id, unsigned int index,
    const glitch::core::CMatrix4<float>& value);

// IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> >::setParameter<
// intrusive_ptr<ITexture> >(unsigned short, unsigned int, const intrusive_ptr<ITexture>&).
extern "C" bool _ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_(
    glitch::video::CMaterial* material, unsigned short id, unsigned int index,
    const boost::intrusive_ptr<glitch::video::ITexture>& value);

class VideoDriver : public glitch::video::IVideoDriver {
public:
    virtual void unknownDriverSlot0();
    virtual void unknownDriverSlot1();
    virtual void unknownDriverSlot2();
    virtual void unknownDriverSlot3();
    virtual void unknownDriverSlot4();
    virtual void unknownDriverSlot5();
    virtual void unknownDriverSlot6();
    virtual void unknownDriverSlot7();
    virtual void unknownDriverSlot8();
    virtual void unknownDriverSlot9();
    virtual void unknownDriverSlot10();
    virtual void unknownDriverSlot11();
    virtual void unknownDriverSlot12();
    virtual void draw2DImage(const glitch::core::rect<int>& destination, const glitch::core::rect<int>& source,
                             const glitch::video::SColor* colors, bool useAlphaChannel);  // slot 13 (+52)
};

struct GraphicsDevice {
    unsigned char unobserved0[16];
    VideoDriver* driver;  // +16
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float& scaleX, float& scaleY) const;

    unsigned char unobserved0[0x179bc];
    GraphicsDevice* m_device;  // +0x179bc
};

class Map {
public:
    static int s_iPadOffSet;

    void draw();

    boost::intrusive_ptr<glitch::video::ITexture> m_texture;    // +0
    float m_rotation;                                           // +4
    float m_zoom;                                               // +8
    float m_centerX;                                            // +12
    float m_centerY;                                            // +16
    int m_x;                                                    // +20
    int m_y;                                                    // +24
    glitch::core::rect<int> m_source;                           // +28
    unsigned char unobserved44[32];
    boost::intrusive_ptr<glitch::video::CMaterial> m_material;  // +76
    unsigned short m_matrixParameter;                           // +80
    unsigned short m_textureParameter;                          // +82
};

void Map::draw()
{
    Application* application = Application::GetInstance();
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);
    Application::GetInstance();

    glitch::core::vector2d<float> center(m_centerX, m_centerY);
    glitch::core::CMatrix4<float> matrix =
        _ZN6glitch4core21buildTextureTransformIfEENS0_8CMatrix4IT_EES3_RKNS0_8vector2dIS3_EES8_S8_(
            m_rotation, center, center * (1.0f - m_zoom), glitch::core::vector2d<float>(m_zoom, m_zoom));
    _ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterEtjRKNS_4core8CMatrix4IfEE(
        m_material.get(), m_matrixParameter, 0, matrix);
    _ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_(
        m_material.get(), m_textureParameter, 0, m_texture);

    VideoDriver* driver = Application::GetInstance()->m_device->driver;
    driver->setMaterial(m_material, m_material.get() ? m_material->getTechnique() : 255, 0);

    int x = m_x;
    int y = m_y;
    int right = x + abs(m_source.LowerRightCorner.X - m_source.UpperLeftCorner.X);
    int bottom = y + abs(m_source.LowerRightCorner.Y - m_source.UpperLeftCorner.Y);
    glitch::video::SColor colors[4] = {
        glitch::video::SColor(0xff, 0xff, 0xff, 0xff), glitch::video::SColor(0xff, 0xff, 0xff, 0xff),
        glitch::video::SColor(0xff, 0xff, 0xff, 0xff), glitch::video::SColor(0xff, 0xff, 0xff, 0xff)};
    glitch::core::rect<int> destination;
    destination.UpperLeftCorner.X = (int)((float)x * scaleX);
    destination.UpperLeftCorner.Y = (int)((float)y * scaleY);
    destination.LowerRightCorner.X = (int)(scaleX * (float)right);
    destination.LowerRightCorner.Y = (int)(scaleY * (float)bottom);
    if (y == 0) {
        s_iPadOffSet = destination.UpperLeftCorner.X - x;
        destination.LowerRightCorner.X -= s_iPadOffSet;
        destination.UpperLeftCorner.X = m_x;
    }
    Application::GetInstance()->m_device->driver->draw2DImage(destination, m_source, colors, false);
}
