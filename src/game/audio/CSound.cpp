// CSound.cpp: one source for the retail translation unit CSound.cpp (STT_FILE #16690),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the former units
// CSoundLifetime.cpp, CSoundMembers.cpp, CSoundPlayback.cpp and CSoundInit.cpp on one
// class view. Functions appear in retail address order.
//
// Reconstructed from Miami retail assembly. WCH's CSound
// (gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/CSound.cpp) targets OpenAL and supplies only method names; Miami
// forwards these members to the vox engine. Fade times arrive in milliseconds and are
// converted to seconds. Partial ABI view only.
//
// The CSound vtable order (destructor, Play, Stop, Pause, Resume, SetPosition, Update,
// SetVolume, SetPitch, SetVelocity) is read from retail _ZTV6CSound; GetStatus is not
// virtual. The destructor is the key function, so _ZTV6CSound is emitted here (an
// uncredited extra).

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
} }

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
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
    DataHandle(const DataHandle& other);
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
    EmitterHandle CreateEmitter(DataHandle& data, int flags, void* user);
    void Play(EmitterHandle& handle, bool loop, float fadeTime);
    void Stop(EmitterHandle& handle, float fadeTime);
    void SetPitch(EmitterHandle& handle, float pitch, float fadeTime);
    void SetGain(EmitterHandle& handle, float gain, float fadeTime);
    void Resume(EmitterHandle& handle, float fadeTime);
    void Pause(EmitterHandle& handle, float fadeTime);
    bool IsDone(EmitterHandle& handle);
    int GetStatus(EmitterHandle& handle);
    void Set3DEmitterParameteri(EmitterHandle& handle, int parameter, int value);
    void Set3DEmitterParameterf(EmitterHandle& handle, int parameter, float value);
    void Set3DEmitterPosition(EmitterHandle& handle, float x, float y, float z);
    void Set3DEmitterVelocity(EmitterHandle& handle, float x, float y, float z);
};

} // namespace vox

class SoundManager {
public:
    static glitch::core::vector3d<float> convertVisual3DToSound3D(const glitch::core::vector3d<float>& position);
};

class CSound {
public:
    CSound();
    virtual ~CSound();
    virtual void Play(bool loop, float volume, float fadeMilliseconds);
    virtual void Stop(float fadeMilliseconds);
    virtual void Pause();
    virtual void Resume();
    virtual void SetPosition(const glitch::core::vector3d<float>& position);
    virtual void Update(int elapsed);
    virtual void SetVolume(float volume);
    virtual void SetPitch(float pitch);
    virtual void SetVelocity(const glitch::core::vector3d<float>& velocity);

    int GetStatus();
    void UnInit();
    void Init(vox::DataHandle data, const char* name);

private:
    int unknown4;
    vox::DataHandle dataHandle;         // 8
    vox::EmitterHandle emitter;         // 48
    bool loop;                          // 88
    float volume;                       // 92
    int state;                          // 96: 0 playing, 1 paused, 2 stopping, 3 restart pending, 4 finished
    int remainingLoops;                 // 100
    int unknown104;
    int unknown108;
    int unknown112;
    const char* name;                   // 116
    void (*finishedCallback)();         // 120
};

CSound::CSound() : name(0)
{
}

void CSound::SetVelocity(const glitch::core::vector3d<float>& velocity)
{
    vox::VoxEngine::GetVoxEngine()->Set3DEmitterVelocity(emitter, velocity.X, velocity.Y, velocity.Z);
}

void CSound::SetPitch(float pitch)
{
    vox::VoxEngine::GetVoxEngine()->SetPitch(emitter, pitch, 0.0f);
}

void CSound::SetVolume(float value)
{
    volume = value;
    vox::VoxEngine::GetVoxEngine()->SetGain(emitter, volume, 0.0f);
}

int CSound::GetStatus()
{
    if (vox::VoxEngine::GetVoxEngine()->IsDone(emitter)) {
        state = 4;
        if (finishedCallback)
            finishedCallback();
    }
    return state;
}

void CSound::Update(int)
{
    vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
    bool done = engine->IsDone(emitter);
    int status = engine->GetStatus(emitter);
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
    engine->Set3DEmitterParameteri(emitter, 0, 0);
    engine->Set3DEmitterPosition(emitter, soundPosition.X, soundPosition.Y, soundPosition.Z);
}

void CSound::Resume()
{
    vox::VoxEngine::GetVoxEngine()->Resume(emitter, 0.0f);
    state = 0;
}

void CSound::Pause()
{
    vox::VoxEngine::GetVoxEngine()->Pause(emitter, 0.0f);
    state = 1;
}

void CSound::Stop(float fadeMilliseconds)
{
    remainingLoops = 3;
    vox::VoxEngine::GetVoxEngine()->Stop(emitter, fadeMilliseconds / 1000.0f);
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
    engine->SetGain(emitter, gain, 0.0f);
    engine->Play(emitter, loop, fadeMilliseconds / 1000.0f);
    state = 0;
}

void CSound::UnInit()
{
    vox::VoxEngine::GetVoxEngine()->Stop(emitter, 0.0f);
    emitter = vox::EmitterHandle();
    dataHandle = vox::DataHandle();
}

CSound::~CSound()
{
    vox::VoxEngine::GetVoxEngine();
    emitter = vox::EmitterHandle();
    dataHandle = vox::DataHandle();
}

void CSound::Init(vox::DataHandle data, const char* soundName)
{
    state = 4;
    loop = false;
    name = soundName;
    unknown104 = 0;
    unknown108 = 0;
    unknown112 = 0;
    finishedCallback = 0;
    remainingLoops = 0;
    vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
    dataHandle = data;
    emitter = engine->CreateEmitter(dataHandle, 0, 0);
    engine->Set3DEmitterParameteri(emitter, 0, 1);
    engine->Set3DEmitterParameterf(emitter, 1, 4500.0f);
    engine->Set3DEmitterParameterf(emitter, 2, 100.0f);
    engine->Set3DEmitterParameterf(emitter, 3, 1.0f);
    engine->Set3DEmitterPosition(emitter, 0.0f, 0.0f, 0.0f);
}
