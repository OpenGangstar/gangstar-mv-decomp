// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/Map.cpp:24. See src/game/world/WCH-LICENSE.txt.
// Miami guards each step of the device/driver lookup (including the
// 0xfeeefeee freed-heap marker) and releases the intrusive texture handle.

namespace boost {
template <class T>
class intrusive_ptr {
public:
    T* px;
};
}

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};

namespace video {
class ITexture : public IReferenceCounted {
};

class CTextureManager {
public:
    void removeTexture(boost::intrusive_ptr<ITexture>& texture);
};

struct VideoDriverPrefix {
    unsigned char unobserved0[224];
    CTextureManager* textureManager; // +224
};
} // namespace video
} // namespace glitch

struct ApplicationDevice {
    unsigned char unobserved0[16];
    glitch::video::VideoDriverPrefix* videoDriver; // +16
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179bc];
    ApplicationDevice* device; // +0x179bc
};

class Map {
public:
    void clean();

private:
    boost::intrusive_ptr<glitch::video::ITexture> texture; // +0
};

void Map::clean()
{
    if (!texture.px)
        return;
    Application* app = Application::GetInstance();
    if (app) {
        ApplicationDevice* device = app->device;
        if (device != reinterpret_cast<ApplicationDevice*>(0xfeeefeee)) {
            if (device) {
                glitch::video::VideoDriverPrefix* driver = device->videoDriver;
                if (driver)
                    driver->textureManager->removeTexture(texture);
            }
        }
    }
    glitch::video::ITexture* old = texture.px;
    texture.px = 0;
    if (old)
        old->drop();
}
