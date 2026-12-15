// Reconstructed from Miami retail assembly.

namespace glitch {
namespace video {
class CTextureManager;
class IVideoDriver {
public:
    unsigned char unknown000[224];
    CTextureManager* textureManager; // +0xe0
};
}
class IrrlichtDevice {
public:
    unsigned char unknown00[16];
    video::IVideoDriver* videoDriver; // +0x10
};
}

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179bc];
    glitch::IrrlichtDevice* device; // +0x179bc
};

glitch::video::IVideoDriver* GetVideoDriver()
{
    return Application::GetInstance()->device->videoDriver;
}

glitch::video::CTextureManager* GetTextureManager()
{
    return Application::GetInstance()->device->videoDriver->textureManager;
}
