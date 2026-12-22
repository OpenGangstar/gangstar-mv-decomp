// Reconstructed from Miami retail assembly.
// GS3DStuff::flushBufferedLines: draw the debug lines queued since the last
// flush with the solid material renderer (created on first use), then
// empty the three line buffers. IVideoDriver::setMaterial is called
// through GCC's IPA clone that drops the (null) vertex attribute map
// argument. The vector model keeps only the members used here; slot and
// field names are inferred from use.

namespace glitch {
namespace core {
template <typename T>
struct vector3d {
    T X;
    T Y;
    T Z;
};
}
namespace video {
class CMaterial;
class CVertexAttributeMap;
struct SColor {
    unsigned char A;
    unsigned char R;
    unsigned char G;
    unsigned char B;
};
}
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr();
private:
    T* px;
};
}

namespace std {
template <class T>
class vector {
public:
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
    void erase(T* first, T* last)
    {
        if (first != last)
            finish = first + (finish - last);
    }
    void resize(unsigned int count)
    {
        if (count < size())
            erase(start + count, finish);
    }
    T* start;
    T* finish;
    T* endOfStorage;
};
}

namespace glitch {
namespace video {
enum E_MATERIAL_TYPE { EMT_SOLID = 0 };

class CMaterialRendererManager {
public:
    unsigned short createMaterialRenderer(E_MATERIAL_TYPE type);
    boost::intrusive_ptr<CMaterial> getMaterialInstance(unsigned short id, bool shared);

    unsigned char unknown0[0x2c];
    unsigned short solidRendererId;   // +0x2c
};

class IVideoDriver {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void draw3DLines(const core::vector3d<float>* positions, const unsigned short* indices,
                             const SColor* colors, unsigned int indexCount,
                             unsigned int lineCount);   // slot 8

    unsigned char unknown4[0xdc - 4];
    CMaterialRendererManager* materialRendererManager;   // +0xdc
};
}
}

void IVideoDriver_setMaterial(glitch::video::IVideoDriver* driver,
                              const boost::intrusive_ptr<glitch::video::CMaterial>& material)
    __asm__("_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEPKNS3_INS0_19CVertexAttributeMapEEE.clone.5");

struct SDeviceView {
    unsigned char unknown0[0x10];
    glitch::video::IVideoDriver* driver;   // +0x10
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    SDeviceView* device;   // +0x179bc
};

class GS3DStuff {
public:
    static void flushBufferedLines();

    static std::vector<glitch::core::vector3d<float> > BufferedLinePositions;
    static std::vector<unsigned short> BufferedLineIndexes;
    static std::vector<glitch::video::SColor> BufferedLineColor;
};

void GS3DStuff::flushBufferedLines()
{
    glitch::video::IVideoDriver* driver = Application::GetInstance()->device->driver;
    if (BufferedLineColor.size() != 0) {
        glitch::video::CMaterialRendererManager* manager = driver->materialRendererManager;
        unsigned short id = manager->solidRendererId;
        if (id == 0xffff)
            id = manager->createMaterialRenderer(glitch::video::EMT_SOLID);
        IVideoDriver_setMaterial(driver, manager->getMaterialInstance(id, true));
        driver->draw3DLines(&BufferedLinePositions[0], &BufferedLineIndexes[0],
                            &BufferedLineColor[0], BufferedLineIndexes.size(),
                            BufferedLineColor.size() / 2);
    }
    BufferedLinePositions.resize(0);
    BufferedLineColor.resize(0);
    BufferedLineIndexes.resize(0);
}
