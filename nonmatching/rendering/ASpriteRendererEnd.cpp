// Reconstructed from Miami retail assembly.
// ASprite::Renderer::End: bind the batch material (its own technique, or
// 0xff without a material) and reset two driver states (vtable slots 55
// and 59, both passed 0). Then draw the batched vertex streams as one
// non-indexed triangle list (primitive type 6, index type 0xff) of `count`
// vertices through vtable slot 14. The const-stream conversion and the
// default attribute-map argument are temporaries. Slot names are inferred
// from use.

namespace glitch {
class IReferenceCounted {
public:
    void drop() const;
};

inline void intrusive_ptr_release(const IReferenceCounted* object)
{
    object->drop();
}

namespace video {
class CMaterial;
class CVertexAttributeMap;
class IBuffer : public IReferenceCounted {};

class CVertexStreams {
public:
    ~CVertexStreams();
    int referenceCount;
};

inline void intrusive_ptr_add_ref(const CVertexStreams* streams)
{
    ++const_cast<CVertexStreams*>(streams)->referenceCount;
}

inline void intrusive_ptr_release(const CVertexStreams* streams)
{
    if (__builtin_expect(--const_cast<CVertexStreams*>(streams)->referenceCount == 0, 0))
        delete streams;
}
}
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    template <class U>
    intrusive_ptr(const intrusive_ptr<U>& other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T* get() const { return px; }
    T* operator->() const { return px; }
    operator bool() const { return px != 0; }
private:
    T* px;
};
}

namespace glitch { namespace video {
class CMaterial {
public:
    unsigned char getTechnique() const;
};

enum E_INDEX_TYPE { EIT_NONE = 0xff };
enum E_PRIMITIVE_TYPE { EPT_TRIANGLES = 6 };

struct SPrimitiveStream {
    SPrimitiveStream(const boost::intrusive_ptr<IBuffer>& indexBuffer, unsigned int indexOffset,
                     unsigned int indexCount, unsigned int vertexStart, unsigned int vertexEnd,
                     E_INDEX_TYPE indexType, E_PRIMITIVE_TYPE primitiveType)
        : IndexBuffer(indexBuffer), IndexOffset(indexOffset), IndexCount(indexCount),
          VertexStart(vertexStart), VertexEnd(vertexEnd), IndexType(indexType),
          PrimitiveType(primitiveType) {}

    boost::intrusive_ptr<IBuffer> IndexBuffer;   // +0
    unsigned int IndexOffset;                    // +4
    unsigned int IndexCount;                     // +8
    unsigned int VertexStart;                    // +0xc
    unsigned int VertexEnd;                      // +0x10
    unsigned short IndexType;                    // +0x14
    unsigned short PrimitiveType;                // +0x16
};

class IVideoDriver {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13();
    virtual void drawVertexPrimitiveList(const boost::intrusive_ptr<const CVertexStreams>& streams,
                                         const SPrimitiveStream& primitives, unsigned int flags,
                                         const boost::intrusive_ptr<IReferenceCounted>& extra
                                             = boost::intrusive_ptr<IReferenceCounted>());   // slot 14
    virtual void slot15(); virtual void slot16(); virtual void slot17(); virtual void slot18();
    virtual void slot19(); virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual void slot23(); virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31(); virtual void slot32(); virtual void slot33(); virtual void slot34();
    virtual void slot35(); virtual void slot36(); virtual void slot37(); virtual void slot38();
    virtual void slot39(); virtual void slot40(); virtual void slot41(); virtual void slot42();
    virtual void slot43(); virtual void slot44(); virtual void slot45(); virtual void slot46();
    virtual void slot47(); virtual void slot48(); virtual void slot49(); virtual void slot50();
    virtual void slot51(); virtual void slot52(); virtual void slot53(); virtual void slot54();
    virtual void setStateA(int value);   // slot 55
    virtual void slot56(); virtual void slot57(); virtual void slot58();
    virtual void setStateB(int value);   // slot 59

    void setMaterial(const boost::intrusive_ptr<CMaterial>& material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap>* attributeMap);
    void setMaterial(const boost::intrusive_ptr<CMaterial>& material)
    {
        setMaterial(material, material ? material->getTechnique() : 0xff, 0);
    }
};
} }

struct DeviceView {
    unsigned char unknown0[0x10];
    glitch::video::IVideoDriver* driver;   // +0x10
};

class Application {
public:
    static Application* GetInstance();
    glitch::video::IVideoDriver* GetVideoDriver() const { return device->driver; }
private:
    unsigned char unknown0[0x179bc];
    DeviceView* device;   // +0x179bc
};

class ASprite {
public:
    class Renderer {
    public:
        void End();

        unsigned char unknown0[8];
        boost::intrusive_ptr<glitch::video::CMaterial> material;        // +8
        unsigned char unknownC[0x14 - 0xc];
        boost::intrusive_ptr<glitch::video::CVertexStreams> streams;    // +0x14
        unsigned int vertexCount;                                       // +0x18
    };
};

void ASprite::Renderer::End()
{
    glitch::video::IVideoDriver* driver = Application::GetInstance()->GetVideoDriver();
    driver->setMaterial(material);
    driver->setStateA(0);
    driver->setStateB(0);
    const boost::intrusive_ptr<const glitch::video::CVertexStreams> vertexStreams(streams);
    const glitch::video::SPrimitiveStream primitives(
        boost::intrusive_ptr<glitch::video::IBuffer>(), 0, vertexCount, 0, vertexCount,
        glitch::video::EIT_NONE, glitch::video::EPT_TRIANGLES);
    driver->drawVertexPrimitiveList(vertexStreams, primitives, 0);
}
