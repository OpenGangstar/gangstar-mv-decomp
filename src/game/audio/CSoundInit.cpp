// Reconstructed from Miami retail assembly.
// WCH's CSound::Init (gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/CSound.cpp) targets OpenAL; Miami creates a vox emitter
// and configures its 3D parameters. Partial ABI view only; handle sizes are
// bounded by the observed frame and object offsets.

namespace vox {
class DataHandle {
public:
    DataHandle(const DataHandle& other);
    ~DataHandle();
    DataHandle& operator=(const DataHandle& other);

private:
    unsigned char storage[40];
};

class EmitterHandle {
public:
    ~EmitterHandle();
    EmitterHandle& operator=(const EmitterHandle& other);

private:
    unsigned char storage[40];
};

class VoxEngine {
public:
    static VoxEngine* GetVoxEngine();
    EmitterHandle CreateEmitter(DataHandle& data, int flags, void* user);
    void Set3DEmitterParameteri(EmitterHandle& handle, int parameter, int value);
    void Set3DEmitterParameterf(EmitterHandle& handle, int parameter, float value);
    void Set3DEmitterPosition(EmitterHandle& handle, float x, float y, float z);
};
}

class CSound {
public:
    void Init(vox::DataHandle data, const char* name);

private:
    void* vtable;
    unsigned char unobserved4[4];
    vox::DataHandle dataHandle; // 8
    vox::EmitterHandle emitter; // 48
    bool loop; // 88
    unsigned char unobserved89[3];
    float volume; // 92
    int state; // 96
    int remainingLoops; // 100
    int unknown104;
    int unknown108;
    int unknown112;
    const char* name; // 116
    void (*finishedCallback)(); // 120
};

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
