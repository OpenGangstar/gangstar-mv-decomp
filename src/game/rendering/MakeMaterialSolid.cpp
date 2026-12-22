// Reconstructed from Miami retail assembly.

namespace glitch {

class IReferenceCounted {
public:
    void drop() const;

    int ReferenceCounter;
};

namespace video {

class CMaterialRenderer {
public:
    int ReferenceCounter;   // +0
};

class IShader : public IReferenceCounted {};

}
}

namespace boost {

template <class T> class intrusive_ptr {
public:
    intrusive_ptr(T* pointer) : px(pointer) {}
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            ++px->ReferenceCounter;
    }
    ~intrusive_ptr()
    {
        if (px)
            px->drop();
    }

    T* operator->() const { return px; }

private:
    T* px;
};

// Out of line in retail: called, never inlined.
template <> intrusive_ptr<glitch::video::CMaterialRenderer>::~intrusive_ptr();

}

namespace glitch {
namespace video {

struct SFixedGLShaderVertexState {
    SFixedGLShaderVertexState() : flags(20) {}

    unsigned int flags;
};

struct SFixedGLShaderTexEnv {
    SFixedGLShaderTexEnv();

    unsigned char storage[16];
};

struct SFixedGLShaderFragmentState {
    SFixedGLShaderFragmentState() : flags(8) {}

    void setActiveUnitCount(unsigned char count);

    SFixedGLShaderTexEnv units[4];
    unsigned int flags;     // +64
};

class CFixedGLShaderManager {
public:
    boost::intrusive_ptr<IShader> createShader(const char* name, const SFixedGLShaderVertexState& vertexState,
                                               const SFixedGLShaderFragmentState& fragmentState);
};

class IVideoDriver {
public:
    unsigned char unknown0[216];
    CFixedGLShaderManager* shaderManager;   // +216
};

class CMaterial {
public:
    const boost::intrusive_ptr<CMaterialRenderer>& getMaterialRenderer() const { return renderer; }

    unsigned char unknown0[4];
    boost::intrusive_ptr<CMaterialRenderer> renderer;   // +4
};

}
}

struct DeviceContext {
    unsigned char unknown0[16];
    glitch::video::IVideoDriver* driver;    // +16
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    DeviceContext* device;                  // +0x179bc
};

void makeMaterialSolid(boost::intrusive_ptr<glitch::video::CMaterial> material)
{
    glitch::video::CFixedGLShaderManager* manager = Application::GetInstance()->device->driver->shaderManager;
    glitch::video::SFixedGLShaderVertexState vertexState;
    glitch::video::SFixedGLShaderFragmentState fragmentState;
    fragmentState.setActiveUnitCount(1);
    boost::intrusive_ptr<glitch::video::IShader> shader =
        manager->createShader("Solid Shader #1", vertexState, fragmentState);
    boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer = material->getMaterialRenderer();
}
