// Reconstructed from Miami retail assembly.

namespace glitch {
namespace video {
class CMaterial {
public:
    int referenceCount; // +0
};
}
}

namespace boost {
template<class T>
class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            ++px->referenceCount;
    }

private:
    T* px;
};
}

class CStreamTexture {
public:
    boost::intrusive_ptr<glitch::video::CMaterial> getPoolMaterial();
    void setNightActive(bool active);
    bool stream(int& budget);
    void loadAll();

    void resetStream(bool force);
    int loadPVRTexture(int& budget);

private:
    unsigned char unknown00[60];
    int streaming;                                        // +0x3c
    unsigned char unknown40[16];
    boost::intrusive_ptr<glitch::video::CMaterial> poolMaterial; // +0x50
    unsigned char unknown54[12];
    bool nightActive;                                     // +0x60
};

boost::intrusive_ptr<glitch::video::CMaterial> CStreamTexture::getPoolMaterial()
{
    return poolMaterial;
}

void CStreamTexture::setNightActive(bool active)
{
    if (nightActive != active) {
        nightActive = active;
        resetStream(false);
    }
}

bool CStreamTexture::stream(int& budget)
{
    streaming = 0;
    if (loadPVRTexture(budget) == 1) {
        streaming = 1;
        return true;
    }
    return false;
}

void CStreamTexture::loadAll()
{
    int budget = 0x100000;
    while (!loadPVRTexture(budget)) {
    }
}
