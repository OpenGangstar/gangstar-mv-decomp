// Reconstructed from Miami retail assembly.
// WCH's CSound (gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/CSound.cpp) targets OpenAL and supplies only method names;
// Miami forwards these members to the vox engine. Partial ABI view only.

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
    void SetPitch(EmitterHandle& handle, float pitch, float fadeTime);
    void SetGain(EmitterHandle& handle, float gain, float fadeTime);
    void Resume(EmitterHandle& handle, float fadeTime);
    void Pause(EmitterHandle& handle, float fadeTime);
    bool IsDone(EmitterHandle& handle);
    int GetStatus(EmitterHandle& handle);
    void Set3DEmitterParameteri(EmitterHandle& handle, int parameter, int value);
    void Set3DEmitterPosition(EmitterHandle& handle, float x, float y, float z);
};
}

class SoundManager {
public:
    static glitch::core::vector3d<float> convertVisual3DToSound3D(const glitch::core::vector3d<float>& position);
};

class CSound {
public:
    virtual ~CSound();
    virtual void Play(bool loop, float volume, float fadeMilliseconds);
    void SetPitch(float pitch);
    void SetVolume(float volume);
    void Update(int elapsed);
    void SetPosition(const glitch::core::vector3d<float>& position);
    void Resume();
    void Pause();

private:
    unsigned char unobserved4[44];
    unsigned char emitterStorage[40]; // 48, vox::EmitterHandle
    bool loop; // 88
    unsigned char unobserved89[3];
    float volume; // 92
    int state; // 96: 1 paused, 2/3 playing, 4 finished
    int remainingLoops; // 100
    unsigned char unobserved104[16];
    void (*finishedCallback)(); // 120

    vox::EmitterHandle& Emitter()
    {
        return *reinterpret_cast<vox::EmitterHandle*>(emitterStorage);
    }
};

void CSound::SetPitch(float pitch)
{
    vox::VoxEngine::GetVoxEngine()->SetPitch(Emitter(), pitch, 0.0f);
}

void CSound::SetVolume(float value)
{
    volume = value;
    vox::VoxEngine::GetVoxEngine()->SetGain(Emitter(), volume, 0.0f);
}

void CSound::Update(int)
{
    vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
    bool done = engine->IsDone(Emitter());
    int status = engine->GetStatus(Emitter());
    bool finished = done;
    if (!done)
        finished = status == 4;
    int current = state;
    if ((current == 2 || current == 3) && finished) {
        if (--remainingLoops <= 0) {
            state = 4;
            if (finishedCallback)
                finishedCallback();
            if (current == 3)
                Play(loop, volume, 0);
        }
    }
}

void CSound::SetPosition(const glitch::core::vector3d<float>& position)
{
    glitch::core::vector3d<float> soundPosition = SoundManager::convertVisual3DToSound3D(position);
    vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
    engine->Set3DEmitterParameteri(Emitter(), 0, 0);
    engine->Set3DEmitterPosition(Emitter(), soundPosition.X, soundPosition.Y, soundPosition.Z);
}

void CSound::Resume()
{
    vox::VoxEngine::GetVoxEngine()->Resume(Emitter(), 0.0f);
    state = 0;
}

void CSound::Pause()
{
    vox::VoxEngine::GetVoxEngine()->Pause(Emitter(), 0.0f);
    state = 1;
}
