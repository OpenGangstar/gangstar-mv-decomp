// Reconstructed from Miami retail assembly.
// WCH's CSound (gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/CSound.cpp) targets OpenAL and supplies only method names;
// Miami forwards these members to the vox engine. Fade times arrive in
// milliseconds and are converted to seconds. Partial ABI view only.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
} }

namespace vox {
class EmitterHandle;

class VoxEngine {
public:
    static VoxEngine* GetVoxEngine();
    bool IsDone(EmitterHandle& handle);
    void Set3DEmitterVelocity(EmitterHandle& handle, float x, float y, float z);
    void Stop(EmitterHandle& handle, float fadeTime);
    void SetGain(EmitterHandle& handle, float gain, float fadeTime);
    void Play(EmitterHandle& handle, bool loop, float fadeTime);
};
}

class CSound {
public:
    void SetVelocity(const glitch::core::vector3d<float>& velocity);
    int GetStatus();
    void Stop(float fadeMilliseconds);
    void Play(bool loop, float volume, float fadeMilliseconds);

private:
    void* vtable;
    unsigned char unobserved4[44];
    unsigned char emitterStorage[40]; // 48, vox::EmitterHandle
    bool loop; // 88
    unsigned char unobserved89[3];
    float volume; // 92
    int state; // 96: 0 playing, 1 paused, 2 stopping, 3 restart pending, 4 finished
    int remainingLoops; // 100
    unsigned char unobserved104[16];
    void (*finishedCallback)(); // 120

    vox::EmitterHandle& Emitter()
    {
        return *reinterpret_cast<vox::EmitterHandle*>(emitterStorage);
    }
};

void CSound::SetVelocity(const glitch::core::vector3d<float>& velocity)
{
    vox::VoxEngine::GetVoxEngine()->Set3DEmitterVelocity(Emitter(), velocity.X, velocity.Y, velocity.Z);
}

int CSound::GetStatus()
{
    if (vox::VoxEngine::GetVoxEngine()->IsDone(Emitter())) {
        state = 4;
        if (finishedCallback)
            finishedCallback();
    }
    return state;
}

void CSound::Stop(float fadeMilliseconds)
{
    remainingLoops = 3;
    vox::VoxEngine::GetVoxEngine()->Stop(Emitter(), fadeMilliseconds / 1000.0f);
    state = 2;
}

void CSound::Play(bool value, float gain, float fadeMilliseconds)
{
    if (state == 2) {
        state = 3;
        return;
    }
    loop = value;
    volume = gain;
    vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
    engine->SetGain(Emitter(), gain, 0.0f);
    engine->Play(Emitter(), loop, fadeMilliseconds / 1000.0f);
    state = 0;
}
