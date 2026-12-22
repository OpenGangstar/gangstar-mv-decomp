// Reconstructed from Miami retail assembly.

namespace glitch { namespace io { class IReadFile; } }

struct PhonePerf {
    unsigned char unknown0[4];
    bool useMipMaps;    // +4
};

extern bool gTextureStreamBusy;
extern bool gLoadMipMaps;
extern PhonePerf gPhonePerf;
extern int s_ActiveCount;

void ReadAsyncCallback(int, int, glitch::io::IReadFile*, void*)
{
    gTextureStreamBusy = false;
}

bool UseMipMaps()
{
    if (gLoadMipMaps)
        return gPhonePerf.useMipMaps;
    return false;
}

class CStreamTexture {
public:
    void setFreeState(bool free);

    unsigned char unknown0[64];
    bool m_free;        // +64
};

void CStreamTexture::setFreeState(bool free)
{
    m_free = free;
    s_ActiveCount += free ? -1 : 1;
}
