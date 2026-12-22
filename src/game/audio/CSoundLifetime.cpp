// Reconstructed from Miami retail assembly.
// CSound constructor, destructor and UnInit.

namespace glitch {
namespace core {
template <class T> class vector3d;
}
}

namespace vox {

class HandleBase {
public:
    HandleBase() : id(-1), a(0), b(0), c(0), d(0), e(0) {}

    long long id;    // +8 in the derived handle
    int a, b, c, d, e;
};

class DataHandle : public HandleBase {
public:
    DataHandle() {}
    virtual ~DataHandle();
    DataHandle& operator=(const DataHandle& other);
};

class EmitterHandle : public HandleBase {
public:
    EmitterHandle() {}
    virtual ~EmitterHandle();
    EmitterHandle& operator=(const EmitterHandle& other);
};

class VoxEngine {
public:
    static VoxEngine* GetVoxEngine();
    void Stop(EmitterHandle& emitter, float fade);
};

}

class CSound {
public:
    CSound();
    virtual void SetVelocity(const glitch::core::vector3d<float>& velocity);
    virtual void SetPitch(float pitch);
    virtual void SetVolume(float volume);
    virtual int GetStatus();
    virtual void Update(int time);
    virtual void SetPosition(const glitch::core::vector3d<float>& position);
    virtual void Resume();
    virtual void Pause();
    virtual void Stop(float fade);
    virtual void Play(bool loop, float volume, float pitch);
    virtual ~CSound();

    void UnInit();

private:
    int unknown04;
    vox::DataHandle data;          // +8
    vox::EmitterHandle emitter;    // +48
    int unknown58[7];
    int unknown74;                 // +116
};

CSound::CSound() : unknown74(0)
{
}

CSound::~CSound()
{
    vox::VoxEngine::GetVoxEngine();
    emitter = vox::EmitterHandle();
    data = vox::DataHandle();
}

void CSound::UnInit()
{
    vox::VoxEngine::GetVoxEngine()->Stop(emitter, 0.0f);
    emitter = vox::EmitterHandle();
    data = vox::DataHandle();
}
