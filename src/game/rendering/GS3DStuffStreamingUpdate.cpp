// Reconstructed from Miami retail assembly.
// GS3DStuff::updateStreaming refreshes the batch grid's texture pool around
// the camera. The streaming radius comes from the phone performance table,
// and textures within half of it are safe to delete. Both are cached in
// function-local statics.
// GS3DStuff::streamingUpdate steps the loading state machine:
// - state 3: once the timer expires, start streaming (state 2);
// - state 2: stream until IsAllStreamingDone() holds for more than four
//   frames, then hide the loading screen and fade (state 1, 500 ms). While
//   streaming, the loading screen is shown after 3 s;
// - state 1: once the timer expires, finish (state 0).
// The statics live in this translation unit's .bss block (local_data), so
// the unit needs -fno-data-sections. Slot and field names are placeholders.

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    T X, Y, Z;
};
}
namespace scene {
struct SViewFrustum;

class ICameraSceneNode {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual core::vector3d<float>& getPosition();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual void slot77();
    virtual void slot78();
    virtual void slot79();
    virtual void slot80();
    virtual const SViewFrustum* getViewFrustum();
};
}
}

class CStreamTexture;
template <class T> class GameAllocator;
namespace std { template <class T, class A> class vector; }
typedef std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> > StreamTextureList;

class CCustomBatchGridSceneNode {
public:
    void updateTexturePool(const glitch::scene::SViewFrustum* frustum,
                           glitch::core::vector3d<float>& position, float radius,
                           float safeToDelete, float maximum, StreamTextureList& poolable,
                           StreamTextureList& toStream);
};

class CStreamTextureManager {
public:
    static CStreamTextureManager* Get();
    StreamTextureList& getPoolableTextures();
    StreamTextureList& getTexturesToStream();
    void Update(int maximum);
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void showLoading();
    void hideLoading();
};

struct SceneManagerView {
    unsigned char unknown0[228];
    glitch::scene::ICameraSceneNode* activeCamera;   // +228
};

struct DeviceView {
    unsigned char unknown0[28];
    SceneManagerView* sceneManager;   // +28
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    DeviceView* device;   // +0x179bc
};

struct PhonePerformance {
    unsigned char unknown0[12];
    int streamingRadius;   // +12
};

extern PhonePerformance gPhonePerf;

class GS3DStuff {
public:
    static void updateStreaming(const glitch::scene::SViewFrustum* frustum,
                                glitch::core::vector3d<float>& position);
    static void streamingUpdate(int elapsed);
    static bool IsAllStreamingDone();

    static CCustomBatchGridSceneNode* s_batchSceneNode;
    static int s_streamingState;
    static int s_streamingTimer;
    static int s_streamingDuration;
    static int s_streamingElapsed;
};

static inline glitch::scene::ICameraSceneNode* activeCamera()
{
    return Application::GetInstance()->device->sceneManager->activeCamera;
}

void GS3DStuff::updateStreaming(const glitch::scene::SViewFrustum* frustum,
                                glitch::core::vector3d<float>& position)
{
    static float gStreamingRadius = static_cast<float>(gPhonePerf.streamingRadius);
    static float gStreamingSafeToDelete = gStreamingRadius * 0.5f;
    s_batchSceneNode->updateTexturePool(frustum, position, gStreamingRadius, gStreamingSafeToDelete,
                                        5000.0f,
                                        CStreamTextureManager::Get()->getPoolableTextures(),
                                        CStreamTextureManager::Get()->getTexturesToStream());
}

void GS3DStuff::streamingUpdate(int elapsed)
{
    static int frameCount;
    s_streamingTimer -= elapsed;
    switch (s_streamingState) {
    case 2:
        ++frameCount;
        if (IsAllStreamingDone()) {
            if (frameCount > 4) {
                s_streamingState = 1;
                s_streamingDuration = s_streamingTimer = 500;
                ScriptManager::getInstance()->hideLoading();
            }
        } else {
            frameCount = 0;
            const glitch::scene::SViewFrustum* frustum = activeCamera()->getViewFrustum();
            updateStreaming(frustum, activeCamera()->getPosition());
            s_streamingElapsed += elapsed;
            if (s_streamingElapsed >= 3000)
                ScriptManager::getInstance()->showLoading();
            CStreamTextureManager::Get()->Update(5000);
        }
        break;
    case 3:
        if (s_streamingTimer < 0) {
            frameCount = 0;
            s_streamingState = 2;
            s_streamingElapsed = 0;
        }
        break;
    case 1:
        if (s_streamingTimer < 0) {
            s_streamingState = 0;
            s_streamingElapsed = 0;
        }
        break;
    }
}
