// Application.cpp: one source for the retail translation unit Application.cpp
// (STT_FILE #256, retail path sources/Core/Application.cpp), verified in per-TU mode
// (miami_tu_v1). It merges the bodies of the former per-function units
// (ApplicationAccessors.cpp ... VoxSeekWrapper.cpp, and the unintegrated
// ApplicationLifecycle, ApplicationPauseScale, ApplicationSoundThread, ApplicationInit,
// ApplicationPostInit, PlayerDebugsConstructor, StateMachineGetInstance and
// StateMachineTransitions candidates) on one class view. Functions appear in retail
// address order.
//
// Not selected here: Application::GetInstance (closed miami_application_instance_v1
// profile, unit application-instance). Header inlines that retail keeps WEAK here and that
// no matched code of this file references yet are emitted with `used` or an explicit
// instantiation (kept_weak in the unit).
// GlobalTweaks and PlayerDebugs call a local IPA clone of CTweakable::setRangeDesc;
// tweakableSetRangeDesc stands in for it (a local extra whose linked bytes and
// relocations are verified equal to the clone's; uncredited).
//
// Reconstructed from Miami retail assembly. Where an operation matches, names and
// shapes follow gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984
// (src/game/app/Application.cpp, src/game/vehicles/CarSounds.cpp,
// src/game/scripting/EventManager.cpp and src/game/core/GameEvents.h); the WCH MIT
// notice is retained at src/game/world/WCH-LICENSE.txt. Most bodies follow the Miami
// listing alone.
//
// Class view: offsets are those of the retail loads and stores; gaps are unobserved
// padding. Only consumed members are declared; no complete object size is claimed.
// Application derives from glf::App (20 primary vtable slots, in retail
// _ZTV11Application order) and from glitch::IEventReceiver at +0x17998. This file emits
// _ZTV11Application and, as in retail, the weak vtable and destructors of
// glitch::IEventReceiver.
//
// Retail compiled this file without -fdata-sections: _Update addresses its two guarded
// statics and their guards from one .bss anchor. String literals that retail keeps at
// separate places of the file's string pool are therefore named arrays, each given its
// own section, word-aligned like the literals they stand for.

extern "C" {
char* strcpy(char* destination, const char* source);
int sprintf(char* buffer, const char* format, ...);
int strcasecmp(const char* a, const char* b);
int strncmp(const char* a, const char* b, unsigned int count);
const unsigned char* glGetString(unsigned int name);
void appDebugLog(const char* tag, const char* format, ...);
int nativegetDeviceWidth();
int nativeDetectPhoneLang();
void srand48(long seed);
void appDestroy();
void nativeSendAppBackground();
void* memset(void* destination, int value, unsigned int size);
void* memcpy(void* destination, const void* source, unsigned int size);
void exit(int status) __attribute__((noreturn));
float powf(float base, float exponent);
}

typedef struct JNIEnv JNIEnv;
typedef void* jobject;

void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* filename, int line, int category);
void CustomFree(void* pointer, int flags);

inline void* operator new(unsigned int, void* place) { return place; }

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

void PrintMemStats();
void IGP_Start();
void IGP_End();
void buildBatchMesh();

extern bool gFirstFrame;
extern bool gIsVoxLoaded;
extern bool gReload;
extern bool gIsSuspended;
extern bool bIsInCutScene;
extern bool InGameMenuA;
extern bool gSkipSplash;
extern bool g_useProfilerScope;
extern bool isInIgp;
extern bool g_SuspendMainLoop;
extern bool g_printFps;
extern bool g_printMem;
extern int TotalInterruptCount;
extern int gUpdateTime;
extern int prevOrientation;
extern bool g_saveBatch;
extern bool gUseDynamicLights;
extern bool gUseRotatedScreen;
extern bool gUseTextureStreaming;
extern int g_perfConfig;
extern bool gTrackMem;
extern bool g_loadBatch;
extern bool gIsHighRes;
extern int gLang;
extern bool g_enableRenderTarget;
void sendInfoIGP(int language, char* version);
extern char* g_batchFileName;
extern char* g_loadBdaeFileName;
extern float g_collisionFrontDistance;
extern float g_collisionUpperDistance;
extern bool gAddSleepTime;
extern bool gDebugBoundingBoxes;
extern bool gDebugCollision;
extern bool g_showPath;
extern bool g_printSpawnInfo;
extern bool g_useLightings;
extern float g_texLODBias;
extern int gMaxDynamicBatchSegmentSize;
extern bool g_tweakWantedLevel;
extern int g_tweakedWantedLevel;
extern bool g_tweakPlayerHealth;
extern int g_tweakedPlayerHealth;
extern int gDebugMetatype;
extern bool gDebugSpawn;
extern bool gPrintPlayingSounds;
extern bool gDebugSpriteFps;
extern bool gDebugPlayer;
extern bool gDebugTestRay;
extern bool gDebugPathFinding;
extern bool gDebugPlayerCover;
extern bool gDebugNPCAttackRange;
extern bool gDebugCharacter;
extern bool gDebugGuard;
extern bool gDebugNPCCover;
extern bool gDebugNPCAI;
extern bool gDebugOnlyNPCWithID;
extern bool gDebugNPCAnimation;
extern bool gDebugNPCToken;
extern int gProgressionFrames;
extern float gProgressionDistance;
extern bool gDebugPlayerAI;
extern bool gDebugPlayerAnimation;
extern bool gAutoDestinationCancelDebug;
extern float gAutoDestinationCancelDot;
extern int gAutoDestinationCancelTimer;

// The performance settings of the current phone. Only the fields used here are named.
struct PhonePerf {
    unsigned char unknown00[0xc];
    int farHighRes;                         // +0xc
    int farLowRes;                          // +0x10
};
extern PhonePerf gPhonePerf;
extern bool g_enableDraw2D;
extern bool g_enableViewportConfig;
extern int g_viewportConfigIdx;
extern bool g_finishSolid;
extern bool g_sleepLittle;
extern bool g_noTextureStreaming;
extern int gMainThreadSleepEveryFrame;
extern bool gUseSpawn;
extern bool gEnableAi;
extern bool g_drawSkyBoxTexture;
extern bool g_drawSkyBoxSun;
extern bool g_drawSkyBoxMoon;
extern bool g_drawEnvMap;
extern bool gTweakEnableRetroEffect;
extern bool g_createCollisions;
extern int g_collisionIterations;
extern int gRegisterSceneNodeResetDelay;
extern int gRegisterLowResSceneNodeResetDelay;
extern int gStreamedTextureCommitDelay;
extern bool gDisableGlitchProfilerScopes;
extern bool gUseSounds;
extern bool gTweakEnableShadow;
extern bool g_useMetro;
extern bool gDisplayLowRes;
extern bool gDisplayHiRes;
extern bool gDrawWaterNear;
extern bool gDrawWaterFar;
extern bool gDrawSkybox;
extern int g_renderTargetWidth;
extern int g_renderTargetHeight;
extern bool gUseDraw2dOptim;
extern int gSkipRender;
extern int gDrawTime;
extern int gTimer;
extern int gTimerNumFrames;
extern float gAvgUpdate;
extern float gAvgDraw;

#define STRING_SECTION(mangled) __attribute__((section(".rodata." #mangled), aligned(4)))

static const char kGameName[] STRING_SECTION(_ZL9kGameName) = "gangstar 2";
static const char kScreenWidthFormat[] STRING_SECTION(_ZL18kScreenWidthFormat) = "Width-of-the-Screen :%d ";
static const char logTag[] STRING_SECTION(_ZL6logTag) = "GameLoft";
static const char kSoundManagerHeader[] STRING_SECTION(_ZL19kSoundManagerHeader) = "..\\..\\..\\project_vs2008/..\\sources/IO/Audio/SoundManager.h";
static const char kFpsFormat[] STRING_SECTION(_ZL10kFpsFormat) = "-----------FPS:%d";
static const char kInternalInterruptResume[] STRING_SECTION(_ZL24kInternalInterruptResume) = "InternalInterrupt appResume internal true";
static const char kInternalInterruptResume1[] STRING_SECTION(_ZL25kInternalInterruptResume1) = "InternalInterrupt appResume internal true 1";
static const char rendererMBX[] STRING_SECTION(_ZL11rendererMBX) = "PowerVR MBX";
static const char rendererSGX[] STRING_SECTION(_ZL11rendererSGX) = "PowerVR SGX";
static const char kApplicationSource[] STRING_SECTION(_ZL18kApplicationSource) =
    "..\\..\\..\\project_vs2008/..\\sources\\Core\\Application.cpp";
static const char kListSort[] STRING_SECTION(_ZL9kListSort) = "list::sort";
static const char kStateMachineHeader[] STRING_SECTION(_ZL19kStateMachineHeader) =
    "..\\..\\..\\project_vs2008/..\\sources/StateMachine/StateMachine.h";
static const char kInterruptPause1[] STRING_SECTION(_ZL16kInterruptPause1) = "---------------IntterruptPause 1";
static const char kResumeFromInterrupt1[] STRING_SECTION(_ZL21kResumeFromInterrupt1) = "---------------ResumeFromInterrupt 1";
static const char kOptionVolumes[] STRING_SECTION(_ZL14kOptionVolumes) = "OptionVolumes";
static const char kMapMenu[] STRING_SECTION(_ZL8kMapMenu) = "Map";
static const char kDeviceKeyInput[] STRING_SECTION(_ZL15kDeviceKeyInput) = "DeviceKeyInput:%d ";
static const char kEnable2D[] STRING_SECTION(_ZL9kEnable2D) = "enable 2D";
static const char kEnableViewportConfig[] STRING_SECTION(_ZL21kEnableViewportConfig) = "enableViewportConfig";
static const char kViewportConfigIdx[] STRING_SECTION(_ZL18kViewportConfigIdx) = "viewportConfigIdx";
static const char kRange0To3[] STRING_SECTION(_ZL10kRange0To3) = "[0,3]";
static const char kFinishSolid[] STRING_SECTION(_ZL12kFinishSolid) = "finishSolid";
static const char kSleepLittle[] STRING_SECTION(_ZL12kSleepLittle) = "sleepLittle";
static const char kNoTextureStreaming[] STRING_SECTION(_ZL19kNoTextureStreaming) = "noTextureStreaming";
static const char kMainThreadSleepEveryFrame[] STRING_SECTION(_ZL26kMainThreadSleepEveryFrame) = "gMainThreadSleepEveryFrame";
static const char kUseSpawn[] STRING_SECTION(_ZL9kUseSpawn) = "useSpawn";
static const char kEnableAi[] STRING_SECTION(_ZL9kEnableAi) = "enableAi";
static const char kDrawSkyboxTexture[] STRING_SECTION(_ZL18kDrawSkyboxTexture) = "draw skybox texture";
static const char kDrawSkyboxSun[] STRING_SECTION(_ZL14kDrawSkyboxSun) = "draw skybox sun";
static const char kDrawSkyboxMoon[] STRING_SECTION(_ZL15kDrawSkyboxMoon) = "draw skybox moon";
static const char kDrawSkyboxEnvmap[] STRING_SECTION(_ZL17kDrawSkyboxEnvmap) = "draw skybox envmap";
static const char kTweakEnableRetroEffect[] STRING_SECTION(_ZL23kTweakEnableRetroEffect) = "TweakEnableRetroEffect";
static const char kCreateCollisions[] STRING_SECTION(_ZL17kCreateCollisions) = "create collisions";
static const char kCollisionIterations[] STRING_SECTION(_ZL20kCollisionIterations) = "g_collisionIterations";
static const char kRange1To500[] STRING_SECTION(_ZL12kRange1To500) = "[1, 500]";
static const char kRegisterSceneNodeResetDelay[] STRING_SECTION(_ZL28kRegisterSceneNodeResetDelay) = "gRegisterSceneNodeResetDelay";
static const char kRegisterLowResSceneNodeResetDelay[] STRING_SECTION(_ZL34kRegisterLowResSceneNodeResetDelay) = "gRegisterLowResSceneNodeResetDelay";
static const char kStreamedTextureCommitDelay[] STRING_SECTION(_ZL27kStreamedTextureCommitDelay) = "gStreamedTextureCommitDelay";
static const char kDisableGlitchProfilerScopes[] STRING_SECTION(_ZL28kDisableGlitchProfilerScopes) = "gDisableGlitchProfilerScopes";
static const char kPerfConfig[] STRING_SECTION(_ZL11kPerfConfig) = "perfConfig";
static const char kUseSounds[] STRING_SECTION(_ZL10kUseSounds) = "useSounds";
static const char kTweakEnableShadow[] STRING_SECTION(_ZL18kTweakEnableShadow) = "gTweakEnableShadow";
static const char kUseMetro[] STRING_SECTION(_ZL9kUseMetro) = "useMetro";
static const char kDisplayLowRes[] STRING_SECTION(_ZL14kDisplayLowRes) = "displayLowRes";
static const char kDisplayHiRes[] STRING_SECTION(_ZL13kDisplayHiRes) = "displayHiRes";
static const char kDrawWaterNear[] STRING_SECTION(_ZL14kDrawWaterNear) = "drawWaterNear";
static const char kDrawWaterFar[] STRING_SECTION(_ZL13kDrawWaterFar) = "drawWaterFar";
static const char kDrawSkybox[] STRING_SECTION(_ZL11kDrawSkybox) = "gDrawSkybox";
static const char kPerfFarHighRes[] STRING_SECTION(_ZL15kPerfFarHighRes) = "perfFarHighRes";
static const char kRange0To100000[] STRING_SECTION(_ZL15kRange0To100000) = "[0,100000]";
static const char kPerfFarLowRes[] STRING_SECTION(_ZL14kPerfFarLowRes) = "perfFarLowRes";
static const char kRenderTargetWidth[] STRING_SECTION(_ZL18kRenderTargetWidth) = "RenderTargetWidth";
static const char kRange256To1024[] STRING_SECTION(_ZL15kRange256To1024) = "[256,1024]";
static const char kRenderTargetHeight[] STRING_SECTION(_ZL19kRenderTargetHeight) = "RenderTargetHeight";
static const char kRange256To768[] STRING_SECTION(_ZL14kRange256To768) = "[256,768]";
static const char kUseDraw2dOptim[] STRING_SECTION(_ZL15kUseDraw2dOptim) = "gUseDraw2dOptim";
static const char kOptimsPage[] STRING_SECTION(_ZL11kOptimsPage) = "optims";
static const char kInputDeviceMessage[] STRING_SECTION(_ZL19kInputDeviceMessage) = "%s(%d): %s - %s";
static const char kInputDeviceHeader[] STRING_SECTION(_ZL18kInputDeviceHeader) =
    "..\\..\\..\\project_vs2008/..\\lib\\glf\\include/glf/input/inputDevice.h";
static const char kInputDeviceCheck[] STRING_SECTION(_ZL17kInputDeviceCheck) = "idx >= mNum";
static const char kProfile[] STRING_SECTION(_ZL8kProfile) = "profile";
static const char kWantedLevelManagerHeader[] STRING_SECTION(_ZL25kWantedLevelManagerHeader) =
    "..\\..\\..\\project_vs2008/..\\sources/Game/AI/WantedLevelManager.h";
static const char kDebugSpawn[] STRING_SECTION(_ZL11kDebugSpawn) = "gDebugSpawn";
static const char textureStreamingOption[] STRING_SECTION(_ZL22textureStreamingOption) = "useTextureStreaming";
static const char kTrackMem[] STRING_SECTION(_ZL9kTrackMem) = "trackMem";
static const char saveBatchOption[] STRING_SECTION(_ZL15saveBatchOption) = "saveBatch";
static const char loadBatchOption[] STRING_SECTION(_ZL15loadBatchOption) = "loadBatch";
static const char loadBdaeOption[] STRING_SECTION(_ZL14loadBdaeOption) = "loadBdae";
static const char rotateOption[] STRING_SECTION(_ZL12rotateOption) = "rotate";
static const char highOption[] STRING_SECTION(_ZL10highOption) = "high";
static const char langOption[] STRING_SECTION(_ZL10langOption) = "lang";
// Retail stores "low" as the tail of a longer string in another translation unit's pool.
static const char lowOption[] STRING_SECTION(_ZL9lowOption) = "low";
static const char kMaxDynamicBatchSegmentSize[] STRING_SECTION(_ZL27kMaxDynamicBatchSegmentSize) = "gMaxDynamicBatchSegmentSize";
static const char kMaxDynamicBatchSegmentRange[] STRING_SECTION(_ZL28kMaxDynamicBatchSegmentRange) = "[0, 4096]";
static const char kGlobalsPage[] STRING_SECTION(_ZL12kGlobalsPage) = "globals";
static const char kCollisionFrontDistance[] STRING_SECTION(_ZL23kCollisionFrontDistance) = "g_collisionFrontDistance";
static const char kCollisionUpperDistance[] STRING_SECTION(_ZL23kCollisionUpperDistance) = "g_collisionUpperDistance";
static const char kAddSleepTime[] STRING_SECTION(_ZL13kAddSleepTime) = "gAddSleepTime";
static const char kDebugBoundingBoxes[] STRING_SECTION(_ZL19kDebugBoundingBoxes) = "gDebugBoundingBoxes";
static const char kDebugCollision[] STRING_SECTION(_ZL15kDebugCollision) = "gDebugCollision";
static const char kShowPath[] STRING_SECTION(_ZL9kShowPath) = "showPath";
static const char kPrintFps[] STRING_SECTION(_ZL9kPrintFps) = "printFps";
static const char kPrintMem[] STRING_SECTION(_ZL9kPrintMem) = "printMem";
static const char kPrintSpawnInfo[] STRING_SECTION(_ZL15kPrintSpawnInfo) = "printSpawnInfo";
static const char kUseLightings[] STRING_SECTION(_ZL13kUseLightings) = "useLightings";
static const char kTexLODBias[] STRING_SECTION(_ZL11kTexLODBias) = "texLODBias";
static const char kTweakWantedLevel[] STRING_SECTION(_ZL17kTweakWantedLevel) = "tweakWantedLevel";
static const char kWantedLevel[] STRING_SECTION(_ZL12kWantedLevel) = "wantedLevel";
static const char kTweakPlayerHealth[] STRING_SECTION(_ZL18kTweakPlayerHealth) = "tweakPlayerHealth";
static const char kTweakedPlayerHealth[] STRING_SECTION(_ZL20kTweakedPlayerHealth) = "tweakedPlayerHealth";
static const char kTweakedPlayerHealthRange[] STRING_SECTION(_ZL25kTweakedPlayerHealthRange) = "[0,100]";
static const char kDebugMetatype[] STRING_SECTION(_ZL14kDebugMetatype) = "Metatype (press L to spawn)";
static const char kPrintPlayingSounds[] STRING_SECTION(_ZL19kPrintPlayingSounds) = "print playing sounds";
static const char kDisplaySpriteFps[] STRING_SECTION(_ZL17kDisplaySpriteFps) = "display sprite fps";
static const char kPlayerName[] STRING_SECTION(_ZL11kPlayerName) = "Player";
static const char kDebugPlayer[] STRING_SECTION(_ZL12kDebugPlayer) = "debugPlayer";
static const char kDebugTestRay[] STRING_SECTION(_ZL13kDebugTestRay) = "debugTestRay";
static const char kDebugPathFinding[] STRING_SECTION(_ZL17kDebugPathFinding) = "debugPathFinding";
static const char kDebugPlayerCover[] STRING_SECTION(_ZL17kDebugPlayerCover) = "debugPlayerCover";
static const char kDebugPlayerAI[] STRING_SECTION(_ZL14kDebugPlayerAI) = "debugPlayerAI";
static const char kDebugPlayerBehavior[] STRING_SECTION(_ZL20kDebugPlayerBehavior) = "debugPlayerBehavior";
static const char kDebugPlayerAnimation[] STRING_SECTION(_ZL21kDebugPlayerAnimation) = "debugPlayerAnimation";
static const char kDebugAutoDestination[] STRING_SECTION(_ZL21kDebugAutoDestination) = "debugAutoDestination";
static const char kCancelDotName[] STRING_SECTION(_ZL14kCancelDotName) = "gAutoDestinationCancelDot";
static const char kCancelDotRange[] STRING_SECTION(_ZL15kCancelDotRange) = "[-1.0f, 1.0f]";
static const char kCancelTimerName[] STRING_SECTION(_ZL16kCancelTimerName) = "gAutoDestinationCancelTimer";
static const char kCancelTimerRange[] STRING_SECTION(_ZL17kCancelTimerRange) = "[0, 1000]";
static const char kNpcsPage[] STRING_SECTION(_ZL9kNpcsPage) = "NPCs";
static const char kDebugNPCAttackRange[] STRING_SECTION(_ZL20kDebugNPCAttackRange) = "debugNPCAttackRange";
static const char kDebugNPC[] STRING_SECTION(_ZL9kDebugNPC) = "debugNPC";
static const char kDebugGuard[] STRING_SECTION(_ZL11kDebugGuard) = "debugGuard";
static const char kDebugNPCCover[] STRING_SECTION(_ZL14kDebugNPCCover) = "debugNPCCover";
static const char kDebugNPCAI[] STRING_SECTION(_ZL11kDebugNPCAI) = "debugNPCAI";
static const char kDebugOnlyNPCWithID[] STRING_SECTION(_ZL19kDebugOnlyNPCWithID) = "debugOnlyNPCWithID";
static const char kDebugNPCWithID[] STRING_SECTION(_ZL15kDebugNPCWithID) = "debugNPCWithID";
static const char kDebugNPCBehavior[] STRING_SECTION(_ZL17kDebugNPCBehavior) = "debugNPCBehavior";
static const char kActorName[] STRING_SECTION(_ZL10kActorName) = "Actor name";
static const char kToken[] STRING_SECTION(_ZL6kToken) = "Token";
static const char kProgressionFrames[] STRING_SECTION(_ZL18kProgressionFrames) = "gProgressionFrames";
static const char kProgressionFramesRange[] STRING_SECTION(_ZL23kProgressionFramesRange) = "[1, 50]";
static const char kProgressionDistance[] STRING_SECTION(_ZL20kProgressionDistance) = "gProgressionDistance";
static const char kProgressionDistanceRange[] STRING_SECTION(_ZL25kProgressionDistanceRange) = "[0.0f, 1000.0f]";
static const char kEmptyText[] STRING_SECTION(_ZL10kEmptyText) = "";
static const char kPhoneLanguageFormat[] STRING_SECTION(_ZL20kPhoneLanguageFormat) = "nativedetectPhoneLang:%d ";
static const char kAchievementsPath[] STRING_SECTION(_ZL17kAchievementsPath) = "./Achievements.gmap";
static const char kColorTargetName[] STRING_SECTION(_ZL16kColorTargetName) = "MRTColorTarget";
static const char kIntegerFormat[] STRING_SECTION(_ZL14kIntegerFormat) = "%i";
static const char kFormatHundredths[] STRING_SECTION(_ZL17kFormatHundredths) = "%.02f";
static const char kFormatTwoDigits[] STRING_SECTION(_ZL16kFormatTwoDigits) = "%02d";
static const char kFormatFiveDigits[] STRING_SECTION(_ZL17kFormatFiveDigits) = "%05d";
static const char kFormatThreeDigits[] STRING_SECTION(_ZL18kFormatThreeDigits) = "%03d";
static const char kFormatFourDigits[] STRING_SECTION(_ZL17kFormatFourDigits) = "%04d";
static const char kBatchFileName[] STRING_SECTION(_ZL14kBatchFileName) = "miami.bdae";
static const char kLoadBdaeFileName[] STRING_SECTION(_ZL17kLoadBdaeFileName) = "../../bdae_tobatch/miami.bdae";
static const char performanceProfilePath[] STRING_SECTION(_ZL22performanceProfilePath) = "./PhonePerformanceProfiles.gmap";

namespace std {
template <class C> struct char_traits;
template <class T> class allocator;
template <class C, class Traits = char_traits<C>, class Alloc = allocator<C> >
class basic_string {
public:
    basic_string& operator=(const C* text)
    {
        _M_assign(text, text + __builtin_strlen(text));
        return *this;
    }
    void _M_assign(const C* first, const C* last);

private:
    C* start;
    C* finish;
    C* endOfStorage;
    C staticBuffer[12];
};
typedef basic_string<char> string;
template <class C, class Traits, class Alloc>
bool operator==(const basic_string<C, Traits, Alloc>& text, const C* other);
void __stl_throw_overflow_error(const char* message) __attribute__((noreturn));
template <class T> struct less;
template <class T1, class T2> struct pair;
}

// The STLport red-black tree behind CTweakable's name map: only the header node (the
// end() sentinel, first member) and the heterogeneous lookup used here are declared.
namespace stlp_priv {
struct _Rb_tree_node_base {
    int _M_color;
    _Rb_tree_node_base* _M_parent;
    _Rb_tree_node_base* _M_left;
    _Rb_tree_node_base* _M_right;
};
template <class Pair> struct _Select1st;
template <class Value> struct _MapTraitsT;
template <class Key, class Compare, class Value, class KeyOfValue, class Traits, class Alloc>
class _Rb_tree {
public:
    template <class KT> _Rb_tree_node_base* _M_find(const KT& key) const;
    _Rb_tree_node_base _M_header;
    unsigned int _M_node_count;
};
}

namespace vox {
enum VoxFileAccessMode { VoxFileAccessRead };
enum VoxFileSeekOrigin { VoxFileSeekSet, VoxFileSeekCurrent, VoxFileSeekEnd };

struct VoxIOFunc {
    int (*read)(void* buffer, int size, int count, void* file);
    void* unknown4;
    int (*seek)(void* file, int offset, VoxFileSeekOrigin origin);
    int (*tell)(void* file);
    void* (*open)(const char* path, VoxFileAccessMode mode);
    void (*close)(void* file);
};

class FileSystemInterface {
public:
    static FileSystemInterface* GetInstance();
    static VoxIOFunc m_IOFunc;
};

class VoxEngine {
public:
    static VoxEngine* GetVoxEngine();
    virtual void slot00();
    virtual void slot01();
    virtual void Initialize();              // +8
};
}

namespace glf {
class App;

class Thread {
public:
    static void Sleep(unsigned int milliseconds);
};
}

namespace glitch {

class IDevice;
enum ELOG_LEVEL {};

namespace io {
class IWriteFile;
}

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}

namespace core {
template <class T, memory::E_MEMORY_HINT H> class SAllocator;
typedef std::basic_string<char, std::char_traits<char>, SAllocator<char, memory::EMH_DEFAULT> > stringc;
}

namespace core {
// Powers of ten for the digits after the decimal point.
static const float fast_atof_table[16] = {
    0.0f, 1.0e-1f, 1.0e-2f, 1.0e-3f, 1.0e-4f, 1.0e-5f, 1.0e-6f, 1.0e-7f,
    1.0e-8f, 1.0e-9f, 1.0e-10f, 1.0e-11f, 1.0e-12f, 1.0e-13f, 1.0e-14f, 1.0e-15f};

inline unsigned int strtol10(const char* in, const char** out)
{
    unsigned int value = 0;
    while (true) {
        char c = *in;
        if (c < '0' || c > '9')
            break;
        value = value * 10 + (c - '0');
        ++in;
    }
    if (out)
        *out = in;
    return value;
}

// Parses a decimal number with an optional fraction and exponent, and returns the first character
// after it. A header inline that retail keeps as a WEAK copy in this file; its caller is not matched
// yet, so `used` emits it.
inline __attribute__((used)) const char* fast_atof_move(const char* c, float& out)
{
    bool negative = false;
    if (*c == '-') {
        ++c;
        negative = true;
    }

    float value = (float)strtol10(c, &c);
    if (*c == '.') {
        ++c;
        const char* afterDecimal = c;
        float decimal = (float)strtol10(c, &afterDecimal);
        decimal *= fast_atof_table[afterDecimal - c];
        value += decimal;
        c = afterDecimal;
        if (*c == 'e') {
            ++c;
            bool negativeExponent = *c == '-';
            if (negativeExponent)
                ++c;
            float exponent = (float)strtol10(c, &c);
            if (negativeExponent)
                exponent *= -1.0f;
            value *= powf(10.0f, exponent);
        }
    }

    if (negative)
        value *= -1.0f;
    out = value;
    return c;
}
}

namespace debugger {

// The tweak pages (124 bytes each).
class CTweakable {
public:
    CTweakable(IDevice* device);
    virtual ~CTweakable();
    virtual const char* getInstanceName() const;
    virtual const char* getXML() const;     // return type inferred
    virtual void writeValues(io::IWriteFile* file);
    virtual void onSetValue(const std::string& name);

    void registerVariable(const char* name, float& value);
    void registerVariable(const char* name, int& value);
    void registerVariable(const char* name, bool& value);
    void registerVariable(const char* name, core::stringc& value);

    // A registered variable's entry in the name map.
    struct SMapping {
        unsigned char unknown000[8];
        std::string range;                  // +8
        std::string desc;                   // +32
    };
    typedef std::pair<const std::string, SMapping> MappingValue;
    struct MappingNode : stlp_priv::_Rb_tree_node_base {
        std::string name;                   // +16
        SMapping mapping;                   // +40
    };
    stlp_priv::_Rb_tree<std::string, std::less<std::string>, MappingValue,
                        stlp_priv::_Select1st<MappingValue>, stlp_priv::_MapTraitsT<MappingValue>,
                        std::allocator<MappingValue> > mappings;   // +4

protected:
    unsigned char unknown018[0x54 - 0x18];
    std::string pageName;                   // +0x54
    unsigned char unknown06c[124 - 0x6c];
};

}

struct SEvent {
    struct SMouseInput {
        int X;                              // +8
        int Y;                              // +12
        float Wheel;                        // +16
        int Event;                          // +20
    };

    struct SKeyInput {
        int Key;                            // +8
        int Char;                           // +12
        bool PressedDown;                   // +16
        bool Shift;                         // +17
        bool Control;                       // +18
    };

    int EventType;
    int unknown04;
    union {
        SMouseInput MouseInput;
        SKeyInput KeyInput;
    };
};

class IReferenceCounted {
public:
    bool drop() const;
};

// boost::intrusive_ptr. The objects behind the render target pointers have a vtable and
// the count at +4; materials have the count at +0.
}
namespace boost {
template <class T> inline void intrusive_ptr_add_ref(T* object) { ++object->referenceCount; }
template <class T> inline void intrusive_ptr_release(T* object) { object->drop(); }
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* temporary = px;
        px = other.px;
        other.px = temporary;
    }
    T* get() const { return px; }
    T* operator->() const { return px; }
    operator bool() const { return px != 0; }

    T* px;
};
template <bool B, class T> struct enable_if_c { typedef T type; };
template <class T> struct enable_if_c<false, T> {};
template <class Condition, class T> struct enable_if : enable_if_c<Condition::value, T> {};
}
namespace glitch {
template <class Block> class ISharedMemoryBlockHeader;

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual bool onEvent(const SEvent& event) = 0;
};

namespace os {

class Timer {
public:
    static unsigned int getMicroSeconds();
};

class Printer {
public:
    static void setLogLevel(ELOG_LEVEL level);
};

}

namespace core {

template <class T> struct position2d {
    T X;
    T Y;
};

template <class T> struct vector2d {
    vector2d() : X(0), Y(0) {}
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d& operator=(const vector2d& other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }

    T X;
    T Y;
};

template <class T> struct rect {
    rect() {}
    rect(T left, T top, T right, T bottom) : UpperLeftCorner(left, top), LowerRightCorner(right, bottom) {}

    vector2d<T> UpperLeftCorner;
    vector2d<T> LowerRightCorner;
};

template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X;
    T Y;
    T Z;
};

}

namespace video {

class ITexture {
public:
    virtual void slot0();
    int referenceCount;                     // +4
};
class IRenderBuffer {
public:
    virtual void slot0();
    int referenceCount;                     // +4
};
inline void intrusive_ptr_add_ref(ITexture* object) { ++object->referenceCount; }
inline void intrusive_ptr_release(ITexture* object) { reinterpret_cast<IReferenceCounted*>(object)->drop(); }
inline void intrusive_ptr_add_ref(IRenderBuffer* object) { ++object->referenceCount; }
inline void intrusive_ptr_release(IRenderBuffer* object) { reinterpret_cast<IReferenceCounted*>(object)->drop(); }

struct Size2D {
    Size2D(unsigned int width, unsigned int height) : Width(width), Height(height) {}
    unsigned int Width, Height;
};

class IRenderTarget {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual bool setTarget(int index, const boost::intrusive_ptr<IRenderBuffer>& buffer); // +0x1c
    virtual bool setTarget(int index, const boost::intrusive_ptr<ITexture>& texture, int level, int face); // +0x20
    int referenceCount;                     // +4
};
inline void intrusive_ptr_add_ref(IRenderTarget* object) { ++object->referenceCount; }
inline void intrusive_ptr_release(IRenderTarget* object) { reinterpret_cast<IReferenceCounted*>(object)->drop(); }

struct STextureDesc {
    // The format is left to the caller.
    STextureDesc() : type(0), unknown08(0), unknown0c(0), size(0, 0), depth(1), mipmaps(false),
        unknown1d(true), unknown1e(true) {}
    int type;
    int format;                             // +4
    int unknown08, unknown0c;
    Size2D size;                            // +16
    int depth;                              // +24
    bool mipmaps;                           // +28
    bool unknown1d, unknown1e;
};

enum E_MATERIAL_TYPE { EMT_UNKNOWN };
enum E_SHADER_PARAMETER_TYPE { ESPT_UNKNOWN };

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;
};

class CMaterial;
namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload { enum { value = false }; };
template <> struct SIsValidSetMaterialParamaterOverload<boost::intrusive_ptr<ITexture> > { enum { value = true }; };
template <class Owner, class Header> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T& value);
};
}

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    unsigned char getTechnique() const;

    int referenceCount;                     // +0
    CMaterialRenderer* renderer;            // +4
};
inline void intrusive_ptr_add_ref(CMaterial* object) { ++object->referenceCount; }

class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type);
};

class CTextureManager {
public:
    int unloadAllTexture() const;
    boost::intrusive_ptr<ITexture> addTexture(const char* name, const STextureDesc& desc, bool unknown);

    unsigned char unknown000[116];
    unsigned int flags;                     // +116
};

enum E_ORIENTATION {
    ORIENTATION_90 = 1,
    ORIENTATION_270 = 3
};

struct ScreenSize {
    int Width;
    int Height;
};

class CVertexAttributeMap;

struct SColor {
    SColor(unsigned char a, unsigned char r, unsigned char g, unsigned char b) : A(a), R(r), G(g), B(b) {}

    unsigned char A;
    unsigned char R;
    unsigned char G;
    unsigned char B;
};

class ScreenTarget {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void setViewport(const core::rect<int>& viewport); // +0x0c

    unsigned char unknown4[12 - 4];
    ScreenSize size;                        // +12
};

class IVideoDriver {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void beginScene();
    virtual void endScene();
    virtual void begin2D();
    virtual void end2D();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void draw2DImage(const core::rect<int>& destination, const core::rect<int>& source,
                             const SColor* colors, const core::rect<int>* clip);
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
    virtual boost::intrusive_ptr<IRenderBuffer> createRenderBuffer(const Size2D& size, int format); // +0x60
    virtual void slot25();
    virtual boost::intrusive_ptr<IRenderTarget> createRenderTarget(); // +0x68
    virtual void pushRenderTarget(const boost::intrusive_ptr<IRenderTarget>& target);
    virtual boost::intrusive_ptr<IRenderTarget> popRenderTarget();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void setTextureCreationFlag(int flag, bool enabled); // +0x80
    virtual void flush(int unknown);
    virtual void clearBuffers(int buffers);
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void setClearColor(SColor color);          // +0xbc

    void setMaterial(const boost::intrusive_ptr<CMaterial>& material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap>* map);
    void setViewport(const core::rect<int>& viewport) { targetsEnd[-1]->setViewport(viewport); }
    bool getTextureCreationFlag(unsigned int flag) const { return (features & flag) != 0; }
    void setOrientation(E_ORIENTATION orientation);
    int getFPS() const;
    unsigned int getPrimitiveCountDrawn(unsigned int index) const;
    unsigned int getDrawCallCount() const;
    int getDrawCall2DCount() const;

    unsigned char unknown004[136 - 4];
    unsigned int features;                  // +136
    unsigned char unknown08c[156 - 140];
    unsigned int flags;                     // +156
    unsigned char unknown0a0[204 - 160];
    ScreenTarget** targetsEnd;              // +204
    unsigned char unknown0d0[220 - 208];
    CMaterialRendererManager* materialManager; // +220
    CTextureManager* textureManager;        // +224
    unsigned char unknown0e4[260 - 228];
    int unknown104;                         // +260
};

}

namespace io {

class IReadFile : public IReferenceCounted {
public:
    virtual ~IReadFile();
    virtual void slot08();
    virtual int read(void* destination, unsigned int size); // +12
    virtual void slot10();
    virtual void slot14();
    virtual bool seek(long offset, bool relative); // +24
    virtual void slot1c();
    virtual long getSize() const;           // +32
    virtual long getPos() const;            // +36
};

class IWriteFile : public IReferenceCounted {
};

class IFileSystem {
public:
    virtual ~IFileSystem();
    virtual void slot08();
    virtual IReadFile* createAndOpenFile(const char* name); // +12
    virtual void slot10();
    virtual IWriteFile* createAndWriteFile(const char* name, bool append); // +20
    virtual void slot18();
    virtual void slot1c();
    virtual void slot20();
    virtual void slot24();
    virtual void slot28();
    virtual void slot2c();
    virtual bool changeWorkingDirectoryTo(const char* path); // +0x30
};

}

namespace scene {
class CSceneManager;
}

class DeviceTimer {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual unsigned int getTime();         // +0x0c
};

class IEventReceiver;

class IDevice : public IReferenceCounted {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void closeDevice();             // +0x34
    virtual void setResizable(bool resizable); // +0x38

    void setEventReceiver(IEventReceiver* receiver);
    bool run();

    unsigned char unknown04[16 - 4];
    video::IVideoDriver* videoDriver;       // +16
    unsigned char unknown14[28 - 20];
    scene::CSceneManager* sceneManager;     // +28
    DeviceTimer* timer;                     // +32
    unsigned char unknown24[52 - 36];
    io::IFileSystem* fileSystem;            // +52
};

IDevice* createDeviceEx(glf::App* app);

namespace collada {

class CAnimationStreamingManager {
public:
    static CAnimationStreamingManager* Instance;
    void checkMemoryUsage();

    unsigned char unknown00[24];
    unsigned int memoryBudget;              // +24
};

class CColladaDatabase;

class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

}

}

// Shared header statics. Their dynamic initialisation is part of the file's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

// Both factories are header-inline singletons: getInstance constructs a guarded static on
// first use and registers its destructor. Retail keeps the WEAK getInstance and D1 copies
// in this file and the D0 copies in CGameFactory.cpp. Each view declares one undefined
// key function so that the vtable stays external; the slot order is not claimed.
class CGameFactory : public glitch::collada::CColladaFactory {
public:
    virtual ~CGameFactory() {}
    virtual void* createMaterial();

    static __attribute__((used)) CGameFactory* getInstance()
    {
        static CGameFactory gf;
        return &gf;
    }
};

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    explicit CLightFactory(bool morph);
    virtual ~CLightFactory() {}
    virtual void* createScene(const glitch::collada::CColladaDatabase& database);

    static __attribute__((used)) CLightFactory* getInstance()
    {
        static CLightFactory sLightFactory(false);
        return &sLightFactory;
    }

private:
    bool morph;                             // +4
};

class SpawnPoint {
public:
    static void spawn(int metatype);
};

class WantedLevelManager {
public:
    virtual ~WantedLevelManager();

    void setWantedLevel(int level);
    void forceWantedLevel(int level);

    // A header inline (WEAK in retail; the allocation names WantedLevelManager.h line 111).
    static WantedLevelManager* getInstance()
    {
        if (!sWlm)
            sWlm = new (kWantedLevelManagerHeader, 111, 1) WantedLevelManager();
        return sWlm;
    }

    static WantedLevelManager* sWlm;

    int level;                              // +4

private:
    WantedLevelManager();

    unsigned char unknown08[0x68 - 8];      // sizeof(WantedLevelManager) == 0x68
};

namespace glf {

struct CreationSettings {
    unsigned char unknown00[8];
    int width;                              // +8
    int height;                             // +12
    bool unknown10;                         // +16
    bool unknown11;                         // +17
    bool unknown12;                         // +18
    bool unknown13;                         // +19
    bool unknown14;                         // +20
    bool unknown15;                         // +21
    unsigned char unknown16[32 - 22];
    unsigned char unknown20;                // +32
    unsigned char unknown21;                // +33
    unsigned char unknown22[44 - 34];
    char name[16];                          // +44
};

enum GamepadType {};
enum Orientation { OrientationUnknown };
enum Event { EVENT_NONE };

class Console {
public:
    static void Println(const char* format, ...);
};

struct Cursor {
    unsigned char unknown0[6];
    short x;                                // +6
    short y;                                // +8
};

// A key or button with its current and previous state.
struct ButtonState {
    unsigned short unknown0;
    unsigned char down : 1;                 // +2
    unsigned char previous : 1;
    unsigned char unknown3;

    bool IsDown() const { return down; }
    bool WasDown() const { return previous; }
    bool IsPressed() const { return IsDown() && !WasDown(); }
};

class InputDevice {
public:
    template <class T>
    class InputPrimitiveArray {
    public:
        // Reports the first out-of-range index, then clamps it.
        T& operator[](unsigned int index)
        {
            static bool sCheck = false;
            if (index >= count && !sCheck) {
                Console::Println(kInputDeviceMessage, kInputDeviceHeader, 258, __FUNCTION__,
                                 kInputDeviceCheck);
                sCheck = true;
            }
            if (index > count)
                index = count;
            return data[index];
        }

    private:
        unsigned int count;                 // +0
        T* data;                            // +4
    };
};

class Mouse {
public:
    unsigned char unknown00[0x14];
    InputDevice::InputPrimitiveArray<Cursor> cursors; // +0x14
    unsigned char unknown1c[0x60 - 0x1c];
    ButtonState buttons[3];                 // +0x60
};

// Key numbers count from the first key that this file reads.
enum Key {
    KEY_CLOSE_DEVICE = 0,
    KEY_REPORT_ONLY = 5,
    KEY_NOTHING = 12,
    KEY_REPORT_SCENE = 13,
    KEY_PAUSE = 20,
    KEY_REACH_COMMAND = 28,
    KEY_REWIND_SCRIPTS = 29,
    KEY_RESUME = 30,
    KEY_GO_TO_CHECKPOINT = 31,
    KEY_BACK = 32,
    KEY_MENU = 33
};

class Keyboard {
public:
    unsigned char unknown000[0x128];
    ButtonState keys[34];                   // +0x128
};

class InputManager {
public:
    void EmulateGamepadWin32(GamepadType type);
    Keyboard* GetKeyboard(unsigned int index);
    Mouse* GetMouse(unsigned int index);
};

class App {
public:
    enum CreationFlag {};

    // Virtual slots in retail _ZTV11Application order. The return types of the members that
    // this file does not call are not known.
    App(CreationFlag flag);
    virtual void Init(CreationSettings& settings);      // +0x00
    virtual void Deinit();
    virtual void Run();
    virtual void Destroy();                             // +0x0c
    virtual void HandleEvent(Event event, void* data);
    virtual void Update();                              // +0x14
    virtual void QueryInfo(const char* name, char* buffer, unsigned int& size);
    virtual void BeginProfilerEvent(const char* name);  // +0x1c
    virtual void EndProfilerEvent();                    // +0x20
    virtual void PauseInt();
    virtual void DeviceKeyPress(int key);               // +0x28
    virtual void IntterruptPause();                     // +0x2c
    virtual void ResumeFromInterrupt();                 // +0x30
    virtual void InternalInterrupt(bool resume);        // +0x34
    virtual void AntiPause();
    virtual void SetOrientation(Orientation orientation); // +0x3c
    virtual ~App();                                     // +0x40, +0x44

    InputManager* GetInputMgr();
    void EnableProfilerEvents(bool enable);
    void Present();

private:
    unsigned char unknown00004[0x17998 - 4];
};

}

// Events (retail vtables: D1, D0, getEventID).
class IEvent {
public:
    explicit IEvent(int eventID) : eventID(eventID) {}
    virtual ~IEvent() {}
    virtual int getEventID() const { return eventID; }

private:
    int eventID;                            // +4
};

class EvKeyboard : public IEvent {
public:
    EvKeyboard(int key, int character, bool pressed, bool shift, bool control)
        : IEvent(0), key(key), character(character), pressed(pressed), shift(shift), control(control),
          unknown13(false)
    {
    }

    int key;                                // +8
    int character;                          // +12
    bool pressed;                           // +16
    bool shift;                             // +17
    bool control;                           // +18
    bool unknown13;                         // +19
};

class EvMouseButton : public IEvent {
public:
    EvMouseButton(int button, bool pressed, short x, short y)
        : IEvent(2), button(button), pressed(pressed), x(x), y(y)
    {
    }

    int button;                             // +8
    bool pressed;                           // +12
    short x;                                // +14
    short y;                                // +16
};

class EvMouseWheel : public IEvent {
public:
    explicit EvMouseWheel(int delta) : IEvent(3), delta(delta) {}

    int delta;                              // +8
};

class EventManager {
public:
    void raise(const IEvent& event);
    void updateEvents(glf::InputManager& input);

    static EventManager* s_eventManager;
};

class DebugConsole {
public:
    static DebugConsole* getInstance();
    void draw();
    void draw2D();
    void onKeyboardEvent(glitch::SEvent::SKeyInput input);
};

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double dt);         // +0x08
};

class IDrawable {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void draw();                    // +0x08
    virtual void draw2D();                  // +0x0c
    virtual int getDrawingLayer() const;    // +0x10

    // The draw-list ordering predicate, a header inline that retail keeps as a WEAK copy
    // in this file; its sort caller is not matched yet, so `used` emits it (kept_weak).
    static __attribute__((used)) bool comp(IDrawable* left, IDrawable* right)
    {
        return left->getDrawingLayer() < right->getDrawingLayer();
    }
};

class GameState {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual bool isA(int type);             // +0x2c
};

// Game states: opaque views sized as in retail.
class StateBase {
};

class GSLoading : public StateBase {
public:
    GSLoading();
    static bool isGameLoaded();

private:
    unsigned char storage[16];
};

class GSInGameMenu : public StateBase {
public:
    GSInGameMenu();
    static void switchFadein(bool fade);

private:
    unsigned char storage[20];
};

class GSMoviePlayer : public StateBase {
public:
    GSMoviePlayer();

private:
    unsigned char storage[20];
};

class GSMainMenu : public StateBase {
public:
    GSMainMenu();

private:
    unsigned char storage[20];
};

class GSInterruptLoading : public StateBase {
public:
    GSInterruptLoading();
    static bool IsLoading;

    void setup(glitch::video::IVideoDriver* videoDriver, int resumeData)
    {
        driver = videoDriver;
        progress = resumeData;
    }

private:
    int unknown00[2];
    glitch::video::IVideoDriver* driver;    // +8
    int unknown0c;
    int progress;                           // +16

public:
    bool wasInMainMenu;                     // +20
};

class StateMachine : public IUpdatable, public IDrawable {
public:
    StateMachine();
    ~StateMachine();

    // Header inlines (WEAK copies in retail) that retail calls from this file without
    // inlining them; noinline keeps that.
    static __attribute__((noinline)) StateMachine* getInstance()
    {
        static StateMachine sm;
        return &sm;
    }

    // Each allocates the state through the tagged allocator (the header path and its
    // line numbers, 93 and 87) and hands it to the state machine.
    template <class T> __attribute__((noinline)) T* pushState()
    {
        T* state = new (kStateMachineHeader, 93, 1) T();
        _pushState(state);
        return state;
    }

    template <class T> __attribute__((noinline)) T* switchState()
    {
        T* state = new (kStateMachineHeader, 87, 1) T();
        _switchState(state);
        return state;
    }

    bool isDrawable();
    void _pushState(StateBase* state);
    void _switchState(StateBase* state);
    void popState();

    static bool s_isInMainMenu;

    virtual void slot03();
    virtual void draw();                    // +0x10
    virtual void slot05();
    virtual void pause();                   // +0x18
    virtual void resume();                  // +0x1c

    int getStackSize() const { return stackEnd - stackBegin; }
    GameState* getCurrentState() const { return stackEnd[-1]; }

private:
    int unknown08;
    GameState** stackBegin;                 // +12
    GameState** stackEnd;                   // +16
    unsigned char unknown14[40 - 20];       // sizeof(StateMachine) == 40
};

// ResumeFromInterrupt, its only caller here, would also instantiate it.
template GSInterruptLoading* StateMachine::pushState<GSInterruptLoading>();

// The menu renderer's current state, seen as the map menu.
class MenuFX {
public:
    class State {};
    State* GetCurrentState();
};

namespace Menus {
class Map : public MenuFX::State {
public:
    void EnableConfirmation();
    void DisableConfirmation();
};
}

class MenuManager {
public:
    MenuFX* getMenuFX();
    static MenuManager* getInstance();
    void update(StateMachine* stateMachine);
    int getDepth() const;
    bool isInGameMenu() const;
    void pop(bool animate);
    void popTo(const char* name, bool animate, bool unknown);
    void popAll(bool animate);
    void push(const char* name, bool animate);
    void setup();
    void enableAsianFont(bool enable);
    void preloadGlyphs(bool asian);
    void draw(const StateMachine* stateMachine);
    void drawLowMemory();
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static char* GetDefaultFilename();
    bool LoadAndApply(const char* filename);

private:
    int unknown00[2];
};

class SoundManager : public IUpdatable {
public:
    SoundManager();

    // An inline header member (WEAK in retail; the allocation names SoundManager.h line 396).
    // Retail calls it from this file without inlining it; noinline keeps that.
    static __attribute__((noinline)) SoundManager* getInstance()
    {
        if (!s_soundManager)
            s_soundManager = new (kSoundManagerHeader, 396, 1) SoundManager();
        return s_soundManager;
    }

    void BlockSounds(bool block);
    void stopAllSounds(int mode);
    void playLowFpsMusic(int sound, bool loop);
    void resumeAllSounds();
    void pauseAllSounds();
    void init();
    void unInit();
    void stopLowFpsMusic();
    void setDefaultVolumes();

    static SoundManager* s_soundManager;

    unsigned char unknown004[572 - 4];
    bool paused;                            // +572
    unsigned char unknown23d[740 - 573];    // sizeof(SoundManager) == 0x2e4
};

class ASprite;

class CHudManager {
public:
    void load();
    void disable();
    bool isLocked() const;
    bool isMinimapVisible();

    static CHudManager* s_hudManager;

    unsigned char unknown000[36];
    ASprite* m_sprite;                      // +36
    unsigned char unknown028[233 - 40];
    bool unknown0e9;                        // +233
};

class LevelObject;
class Vehicle;

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    void setup();
    void report() const;
};

class Race {
public:
    LevelObject* getCheckpoint() const;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isSkipButtonVisible() const;
    bool isInCinematic() const;
    LevelObject* getFirstAvailableCheckpoint() const;
    Vehicle* getVehicleToSteal() const;
    void reachRunningCommand(int command);
    void rewindRunningScripts(int count);
    void setup();
    void loadChapterStartupScriptIDs();
    void draw();
};

class AchievementManager {
public:
    void clear();
    void load(const char* filename);
    void init();

    static AchievementManager* s_achievementManager;
};

class WeaponManager {
public:
    void clean();

    static WeaponManager* s_weaponManager;
};

class Mission {
public:
    int getState() const;
};

class StoryManager {
public:
    static StoryManager* getInstance();
    static void tearDown();
    static void setup();
    void draw();

    int unknown00;
    Mission* mission;                       // +4
    Race* race;                             // +8
};

class GS3DStuff {
public:
    static void tearDown();
    static void streamingInit();
    static void setPerformanceType(const char* renderer);
    static void loadPerformanceProfile(const char* path);
    static void flushBufferedLines();
    static void SetCurrentOrientation(glitch::video::E_ORIENTATION orientation);

    static bool b_isAutoOri;
    static int s_perfConfig;
    static int s_orientation;
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();

    static const char* GetDefaultFilename();
    void SampleAndSave(const char* filename);

private:
    int unknown00[2];
};

// The object that Vehicle (first base) and Player (second base) share.
class LevelObject {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void aiSetDestination(LevelObject* destination); // +0x1c
    virtual void slot08();
    virtual void slot09();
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
    virtual glitch::core::vector3d<float> getPosition() const; // +0x5c
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void moveTo(LevelObject* destination); // +0x78
};

class Vehicle : public LevelObject {
public:
    static void RegisterCarSoundsCallbacks();
    static void UnRegisterCarSoundsCallbacks();
};

class SceneAnimationSet {
public:
    static void destroyColladaDatabase();
};

class CControlManager {
public:
    CControlManager();
    ~CControlManager();

private:
    unsigned char storage[40];
};

// The movie player at +0x179d8 is deleted without a virtual destructor.
class MoviePlayer {
public:
    virtual void open(const char* movie);
};

class FileSystemGlf {
public:
    FileSystemGlf();
    virtual ~FileSystemGlf();
};

class AccelerometerGlf : public IUpdatable {
public:
    AccelerometerGlf(glf::InputManager& input);

private:
    unsigned char storage[76];
};

class TouchScreenBase : public IUpdatable {
public:
    void clear();
};

class TouchScreenGlf : public TouchScreenBase {
public:
    TouchScreenGlf(glf::InputManager& input);

private:
    unsigned char storage[476];
};

class FileSystemBase {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual const char* getResourcesPath(); // +0x0c

    static FileSystemBase* s_fileSystemBase;
};

struct Matrix4 {
    float m[16];
    bool definitelyIdentity;
};

class ResumeManager {
public:
    void DeleteBOBuffers();
};

extern ResumeManager CResumeManager;

// Only the members Application reads. Character is the second base (+4).
class PlayerBase {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual bool isInSnipingHUD();          // +0x14
    virtual void slot06();
    virtual void slot07();
    virtual void Stop();                    // +0x20
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual Vehicle* getVehicle() const;    // +0x44
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void moveTo(LevelObject* destination); // +0x64
};

class Player : public PlayerBase, public LevelObject {
public:
    using PlayerBase::moveTo;

    static Player* s_player;

    unsigned char unknown008[0x588 - 8];
    unsigned int flags588;                  // +0x588

    bool hasFlag588(unsigned int flag) const { return (flags588 & flag) == flag; }
};

struct SpriteBounds {
    int left, right, top, bottom;
};

class ASprite {
public:
    const SpriteBounds& GetFrameBoundingRect(int frame) const;
    void PaintFrame(int frame, int x, int y, int flags) const;
    int GetFrameWidth(int frame) const { return GetFrameBoundingRect(frame).right - GetFrameBoundingRect(frame).left; }
    int GetFrameHeight(int frame) const { return GetFrameBoundingRect(frame).bottom - GetFrameBoundingRect(frame).top; }

    class Renderer {
    public:
        void Begin();
        void End();
    };

    static Renderer* s_renderer;
    static Matrix4 s_global_transform;
};

namespace Menus {
class OptionGameSettings {
public:
    static int GetOrientation();
    static void SetOrientation(int orientation);
};
}

class FileManager {
public:
    static void Init();
    static void Destroy();
    const char* _GetDvdName(int index);

    static FileManager* s_mgr;
};

// The tweak pages (glitch::debugger::CTweakable, 124 bytes each).
// Stands in for CTweakable::setRangeDesc(name, range, desc), which GCC specialised in
// retail into a local IPA clone for the constant empty description; its body
// reproduces the clone's code (find the variable, then set its range and description).
void tweakableSetRangeDesc(glitch::debugger::CTweakable* tweakable, const char* name, const char* range);

// The constructors are header inlines (retail binds C1 WEAK, with no C2) that retail
// calls from PostInit without inlining them; noinline keeps that. No page has a key
// function, so the constructors emit the four weak vtables here, as in retail.
// `used` on the destructors only keeps GCC from emitting D2 copies that retail does not have.
class GlobalTweaks : public glitch::debugger::CTweakable {
public:
    __attribute__((noinline)) GlobalTweaks();
    virtual __attribute__((used)) ~GlobalTweaks() {}

    // Spawns the selected debug metatype when the "gDebugSpawn" tweak is set.
    virtual void onSetValue(const std::string& name)
    {
        if (name == kDebugSpawn && gDebugSpawn && gDebugMetatype > 0)
            SpawnPoint::spawn(gDebugMetatype);
    }
};

class PlayerDebugs : public glitch::debugger::CTweakable {
public:
    __attribute__((noinline)) PlayerDebugs();
    virtual __attribute__((used)) ~PlayerDebugs() {}
};

class NPCDebugs : public glitch::debugger::CTweakable {
public:
    __attribute__((noinline)) NPCDebugs();
    virtual __attribute__((used)) ~NPCDebugs() {}
};

class OptimTweaks : public glitch::debugger::CTweakable {
public:
    __attribute__((noinline)) OptimTweaks();
    virtual __attribute__((used)) ~OptimTweaks() {}
    virtual void onSetValue(const std::string& name);
};

extern glitch::core::stringc gDebugPlayerBehavior;
extern glitch::core::stringc gDebugNPCWithID;
extern glitch::core::stringc gDebugNPCBehavior;
extern glitch::core::stringc gDebugActorWithName;
extern glitch::core::stringc gDebugAnimation;

extern GlobalTweaks* gGlobalTweaks;
extern PlayerDebugs* gPlayerDebugs;
extern NPCDebugs* gNPCDebugs;
extern OptimTweaks* gOptimTweaks;

class StringManager {
public:
    StringManager();
    virtual ~StringManager();

    static const char* LANGUAGES[];

    int language;                           // +4
    unsigned char unknown008[424 - 8];
    void loadPack(unsigned int pack);
    void switchPack(unsigned int pack);
    static bool isAsian(int language);
};

class MyProfilerScope {
public:
    MyProfilerScope(const char* name, const char* file, const char* function, unsigned int line);
    ~MyProfilerScope();

private:
    const char* name;                       // +0
    const char* file;                       // +4
    const char* function;                   // +8
    unsigned int line;                      // +12
};

// STLport-style list with the custom allocator: only the sentinel node is stored in
// the object, and push_back is inlined.
struct ListNodeBase {
    ListNodeBase* next;
    ListNodeBase* prev;
};

template <class T>
struct ListNode : ListNodeBase {
    T value;                                // +8
};

template <class T>
struct ListIterator {
    ListNodeBase* node;

    explicit ListIterator(ListNodeBase* n) : node(n) {}
    T operator*() const { return static_cast<ListNode<T>*>(node)->value; }
    ListIterator& operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator==(const ListIterator& other) const { return node == other.node; }
    bool operator!=(const ListIterator& other) const { return !(*this == other); }
};

// STLport's const_iterator, the by-value operand of its iterator comparisons.
struct ConstListIterator {
    ListNodeBase* node;

    template <class T>
    ConstListIterator(const ListIterator<T>& other) : node(other.node) {}
};

template <class T>
inline bool sameNode(const ListIterator<T>& left, ConstListIterator right)
{
    return left.node == right.node;
}

template <class T>
inline bool differentNode(const ListIterator<T>& left, ConstListIterator right)
{
    return left.node != right.node;
}

template <class T>
class AppList {
public:
    // The node base is value-initialized first, as in STLport's _STLP_alloc_proxy.
    AppList() : node() { node.prev = node.next = &node; }

    ~AppList() { clear(); }

    ListIterator<T> begin() { return ListIterator<T>(node.next); }
    ListIterator<T> end() { return ListIterator<T>(&node); }

    void push_back(T value)
    {
        ListNode<T>* added = static_cast<ListNode<T>*>(CustomAlloc(sizeof(ListNode<T>)));
        added->value = value;
        ListNodeBase* previous = node.prev;
        added->next = &node;
        added->prev = previous;
        previous->next = added;
        node.prev = added;
    }

    ListIterator<T> erase(ListIterator<T> position)
    {
        ListNodeBase* next = position.node->next;
        ListNodeBase* previous = position.node->prev;
        previous->next = next;
        next->prev = previous;
        CustomFree(position.node, 0);
        return ListIterator<T>(next);
    }

    AppList(const AppList& other)
    {
        node.next = &node;
        node.prev = &node;
        insert(begin(), other.node.next, const_cast<ListNodeBase*>(&other.node));
    }

    void insert(ListIterator<T> position, const T& value)
    {
        ListNode<T>* added = static_cast<ListNode<T>*>(CustomAlloc(sizeof(ListNode<T>)));
        added->value = value;
        ListNodeBase* next = position.node;
        ListNodeBase* previous = next->prev;
        added->next = next;
        added->prev = previous;
        previous->next = added;
        next->prev = added;
    }

    void insert(ListIterator<T> position, ListNodeBase* first, ListNodeBase* last)
    {
        ListIterator<T> current(first);
        for (; current.node != last; ++current)
            insert(position, static_cast<ListNode<T>*>(current.node)->value);
    }

    bool empty() const { return node.next == &node; }

    // Moves one element of another list in front of `position`.
    void splice(ListIterator<T> position, AppList&, ListIterator<T> element)
    {
        ListIterator<T> next = element;
        ++next;
        if (sameNode(position, element) || sameNode(position, next))
            return;
        transfer(position.node, element.node, next.node);
    }

    void swap(AppList& other)
    {
        if (other.empty()) {
            if (empty())
                return;
            other.takeAll(*this);
        } else if (empty()) {
            takeAll(other);
        } else {
            swapValues(node, other.node);
            swapValues(node.prev->next, other.node.prev->next);
            swapValues(node.next->prev, other.node.next->prev);
        }
    }

    template <class Compare>
    void sort(Compare compare);

    void clear()
    {
        ListNodeBase* end = &node;
        ListNodeBase* current = end->next;
        while (current != end) {
            ListNodeBase* temp = current;
            current = current->next;
            CustomFree(temp, 0);
        }
        node.next = end;
        node.prev = end;
    }

    static void transfer(ListNodeBase* position, ListNodeBase* first, ListNodeBase* last)
    {
        if (position != last) {
            last->prev->next = position;
            first->prev->next = last;
            position->prev->next = first;
            ListNodeBase* previous = position->prev;
            position->prev = last->prev;
            last->prev = first->prev;
            first->prev = previous;
        }
    }

    ListNodeBase node;

private:
    template <class U>
    static void swapValues(U& left, U& right)
    {
        U saved = left;
        left = right;
        right = saved;
    }

    // Moves the nodes of a non-empty list into this empty one.
    void takeAll(AppList& other)
    {
        node.next = other.node.next;
        node.next->prev = &node;
        node.prev = other.node.prev;
        node.prev->next = &node;
        other.node.next = &other.node;
        other.node.prev = &other.node;
    }
};

// STLport's fixed array of copy-constructed elements in raw character storage.
template <class T, int Count>
class CopyArray {
public:
    explicit CopyArray(const T& value)
    {
        for (int i = 0; i < Count; ++i)
            new (reinterpret_cast<T*>(storage + i * sizeof(T))) T(value);
    }

    ~CopyArray()
    {
        T* last = reinterpret_cast<T*>(storage + Count * sizeof(T));
        for (T* element = reinterpret_cast<T*>(storage); element != last; ++element)
            element->~T();
    }

    T& operator[](unsigned int index) { return *reinterpret_cast<T*>(storage + index * sizeof(T)); }

private:
    char storage[Count * sizeof(T)];
};

// STLport's list merge: moves the nodes of `other` into `list`, both sorted.
template <class T, class Compare>
void mergeLists(AppList<T>& list, AppList<T>& other, Compare compare)
{
    ListIterator<T> first1 = list.begin();
    ListIterator<T> last1 = list.end();
    ListIterator<T> first2 = other.begin();
    ListIterator<T> last2 = other.end();
    while (differentNode(first1, last1) && differentNode(first2, last2)) {
        if (compare(*first2, *first1)) {
            ListIterator<T> next = first2;
            ++next;
            AppList<T>::transfer(first1.node, first2.node, next.node);
            first2 = next;
        } else {
            ++first1;
        }
    }
    if (differentNode(first2, last2))
        AppList<T>::transfer(last1.node, first2.node, last2.node);
}

// STLport's list merge sort: up to 64 sorted runs, run i holding 2^i elements. `list` has at
// least two elements.
template <class T, class Compare>
void sortList(AppList<T>& list, Compare compare)
{
    AppList<T> carry;
    const int runs = 64;
    CopyArray<AppList<T>, runs> counter(carry);
    int fill = 0;
    while (!list.empty()) {
        carry.splice(carry.begin(), list, list.begin());
        int i = 0;
        while (i < fill && !counter[i].empty()) {
            mergeLists(counter[i], carry, compare);
            carry.swap(counter[i++]);
        }
        carry.swap(counter[i]);
        if (i == fill) {
            ++fill;
            if (fill >= runs)
                std::__stl_throw_overflow_error(kListSort);
        }
    }

    for (int i = 1; i < fill; ++i)
        mergeLists(counter[i], counter[i - 1], compare);
    list.swap(counter[fill - 1]);
}

template <class T>
template <class Compare>
void AppList<T>::sort(Compare compare)
{
    // Nothing to do for a list of length 0 or 1.
    if (node.next == &node || node.next->next == &node)
        return;
    sortList(*this, compare);
}

class Application : public glf::App, public glitch::IEventReceiver {
public:
    Application();
    virtual bool HandleEvent(glf::Event event, const void* data); // +0x48
    virtual void Init(glf::CreationSettings& settings);
    virtual void Destroy();
    virtual void Update();
    virtual void BeginProfilerEvent(const char* name);
    virtual void EndProfilerEvent();
    virtual void DeviceKeyPress(int key);
    virtual void IntterruptPause();
    virtual void ResumeFromInterrupt();
    virtual void InternalInterrupt(bool resume);
    virtual void SetOrientation(glf::Orientation orientation);
    virtual bool onEvent(const glitch::SEvent& event);
    virtual ~Application();

    static Application* GetInstance();

    void Init(glitch::IDevice* device);
    void InitWin32(glitch::IDevice* device);
    void InitIPhone(glitch::IDevice* device, float unknown0, float unknown1, float unknown2, float unknown3);
    void InitIPhoneFileSystem();
    void PostInit();
    bool UpdateKeys();
    void PostPostInit(glitch::IDevice* device);
    void UpdateAfterMovie();
    void _Update(int dt);
    void _Draw();
    void Quit();
    void Pause();
    void Resume();
    void ExitApplication();
    void startSoundThread();
    void stopSoundThread();
    void suspendGame();
    void resumeGame();
    int IGPGLLIVELanguageSwitch(int unknown, bool allowExtended);
    void GetScreenDimensions(int& width, int& height) const;
    void GetScreenScaleFactors(float& scaleX, float& scaleY) const;
    void getScreenCenter(glitch::core::position2d<int>& center) const;
    void SetDrawAll(bool drawAll);
    void RegisterForUpdate(IUpdatable* updatable);
    void RegisterForIrrlichtEvents(glitch::IEventReceiver* receiver);
    void RegisterForDrawingOnHUD(IDrawable* drawable);
    void RegisterForDrawingInScene(IDrawable* drawable);
    void UnRegisterForIrrlichtEvents(glitch::IEventReceiver* receiver);
    void UnRegisterForDrawingOnHUD(IDrawable* drawable);
    void UnRegisterForDrawingInScene(IDrawable* drawable);
    void UnRegisterForUpdate(IUpdatable* updatable);

    static bool s_isInIGP;
    static bool s_isIGPFinishedRelease;
    static int g_sleepTimer;
    static bool s_isInIGMFirst;
    static bool s_inInterrupt;
    static bool s_isInLoadingAll;

    AppList<IUpdatable*> updatables;                    // +0x1799c
    AppList<IDrawable*> sceneDrawables;                 // +0x179a4
    AppList<IDrawable*> hudDrawables;                   // +0x179ac
    AppList<glitch::IEventReceiver*> eventReceivers;    // +0x179b4
    glitch::IDevice* device;                            // +0x179bc
    int unknown179c0[3];
    FileSystemGlf* fileSystem;                          // +0x179cc
    TouchScreenGlf* touchScreen;                        // +0x179d0
    AccelerometerGlf* accelerometer;                    // +0x179d4
    MoviePlayer* moviePlayer;                           // +0x179d8
    StateMachine* stateMachine;                         // +0x179dc
    StringManager* stringManager;                       // +0x179e0
    CControlManager* controlManager;                    // +0x179e4
    bool flag179e8;                                     // +0x179e8
    int unknown179ec;
    int unknown179f0;                                   // +0x179f0
    unsigned int resumeTime;                            // +0x179f4
    float value179f8;                                   // +0x179f8
    int value179fc;                                     // +0x179fc
    bool drawAll;                                       // +0x17a00
    bool soundNeedsInit;                                // +0x17a01
    bool flag17a02;                                     // +0x17a02
    glitch::IReferenceCounted* object17a04;             // +0x17a04
    bool soundThreadRunning;                            // +0x17a08
    int resumeData;                                     // +0x17a0c
};

// The iPhone initialisation path is stubbed on Android: it writes through a null state
// pointer that the Android build never sets up.
struct IPhoneState {
    bool initialised;
};

// Returned by value; the Android build reports no preferred languages.
struct PreferredLanguages {
    int unknown0;
    int unknown4;
    int unknown8;
};

int isinGLLive()
{
    return 0;
}

void setisinGLLive()
{
}

PreferredLanguages GetPreferredLanguages()
{
    PreferredLanguages languages;
    languages.unknown0 = 0;
    languages.unknown4 = 0;
    languages.unknown8 = 0;
    return languages;
}

bool paintIGP();
bool releaseIGP();
void UpdateMemValues();

void showStatusBar(bool)
{
}

void setPromptOrientation(bool)
{
}

glitch::video::IVideoDriver* GetVideoDriver()
{
    return Application::GetInstance()->device->videoDriver;
}

glitch::video::CTextureManager* GetTextureManager()
{
    return Application::GetInstance()->device->videoDriver->textureManager;
}

int Application::IGPGLLIVELanguageSwitch(int, bool allowExtended)
{
    int language = GetInstance()->stringManager->language;
    if (language > 5 && !allowExtended) {
        language = 0;
    }
    return language;
}

void Application::InitIPhoneFileSystem()
{
}

void Application::InitIPhone(glitch::IDevice*, float, float, float, float)
{
    IPhoneState* state = 0;
    state->initialised = true;
}

MyProfilerScope::MyProfilerScope(const char* scopeName, const char* scopeFile, const char* scopeFunction,
                                 unsigned int scopeLine)
    : name(scopeName), file(scopeFile), function(scopeFunction), line(scopeLine)
{
}

MyProfilerScope::~MyProfilerScope()
{
}

void VoxBeginScope(const char*)
{
}

void VoxEndScope()
{
}

void Application::BeginProfilerEvent(const char*)
{
}

void Application::EndProfilerEvent()
{
}

// vox file callbacks routed through glitch::io::IReadFile. The file system is reached
// through the device at +0x179bc, then +52; its open slot is +12.
void* openWrapper(const char* name, vox::VoxFileAccessMode)
{
    return Application::GetInstance()->device->fileSystem->createAndOpenFile(name);
}

void closeWrapper(void* handle)
{
    static_cast<glitch::io::IReadFile*>(handle)->drop();
}

// Retail forwards the third argument as the byte count.
int readWrapper(void* destination, int, int count, void* handle)
{
    return static_cast<glitch::io::IReadFile*>(handle)->read(destination, count);
}

int seekWrapper(void* handle, int offset, vox::VoxFileSeekOrigin origin)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    switch (origin) {
    case vox::VoxFileSeekSet:
        return file->seek(offset, false);
    case vox::VoxFileSeekCurrent:
        return file->seek(offset, true);
    case vox::VoxFileSeekEnd:
        return file->seek(file->getSize(), false);
    default:
        return file->seek(offset, false);
    }
}

int tellWrapper(void* handle)
{
    return static_cast<glitch::io::IReadFile*>(handle)->getPos();
}

void Application::GetScreenDimensions(int& width, int& height) const
{
    // The size is copied by value, as with WCH's getScreenSize() result.
    const glitch::video::ScreenSize size = device->videoDriver->targetsEnd[-1]->size;
    width = size.Width;
    height = size.Height;
}

// The screen scale factors relative to the 480x320 reference resolution.
void Application::GetScreenScaleFactors(float& scaleX, float& scaleY) const
{
    int width;
    int height;
    GetScreenDimensions(width, height);
    scaleX = width / 480.0f;
    scaleY = height / 320.0f;
}

void Application::getScreenCenter(glitch::core::position2d<int>& center) const
{
    int width;
    int height;
    GetScreenDimensions(width, height);
    center.X = width >> 1;
    center.Y = height >> 1;
}

void Application::SetDrawAll(bool value)
{
    drawAll = value;
}

void Application::SetOrientation(glf::Orientation)
{
}

// The first value seen is only recorded; later changes go to Application::HandleEvent
// (vtable byte offset 0x48) with an empty string.
void SetOrientation(glf::Event orientation)
{
    if (!prevOrientation) {
        prevOrientation = orientation;
        return;
    }
    if (prevOrientation == orientation)
        return;
    prevOrientation = orientation;
    Application::GetInstance()->HandleEvent(orientation, kEmptyText);
}

void Application::suspendGame()
{
    gIsSuspended = true;
}

void Application::resumeGame()
{
    gIsSuspended = false;
}

// AndroidGetSoundFielName (sic, retail spelling).
const char* AndroidGetSoundFielName(int index)
{
    return FileManager::s_mgr->_GetDvdName(index);
}

// Reports which PowerVR family the GL renderer string names.
const char* GetRendererName()
{
    const char* renderer = reinterpret_cast<const char*>(glGetString(0x1F01));
    if (strncmp(rendererMBX, renderer, 11) == 0)
        return rendererMBX;
    return rendererSGX;
}

// Language code to StringManager language index.
int Str2Lang(const char* code)
{
    int language = 0;
    for (int i = 0; StringManager::LANGUAGES[i]; i++) {
        if (strcasecmp(code, StringManager::LANGUAGES[i]) == 0) {
            language = i;
            break;
        }
    }
    return language;
}

void Application::Init(glf::CreationSettings& settings)
{
    strcpy(settings.name, &kGameName[0]);
    settings.unknown10 = true;
    settings.unknown20 = 16;
    settings.unknown21 = 16;
    settings.unknown14 = false;
    settings.unknown13 = false;
    settings.unknown11 = false;
    settings.unknown15 = false;
    settings.width = nativegetDeviceWidth();
    settings.height = 480;

    char* text = new char[200];
    sprintf(text, kScreenWidthFormat, settings.width);
    appDebugLog(logTag, text);
    delete text;

    GetInputMgr()->EmulateGamepadWin32((glf::GamepadType)5);
    glf::App::Init(settings);
}

// Counts the interruption, silences the game and leaves a state to come back to: menus
// close, and an ordinary game state asks for the in-game menu on resume.
void Application::IntterruptPause()
{
    ++TotalInterruptCount;
    appDebugLog(logTag, kInterruptPause1);
    if (gFirstFrame)
        return;

    SoundManager::getInstance()->stopAllSounds(2);
    SoundManager::getInstance()->BlockSounds(true);
    if (StateMachine::getInstance()->getCurrentState()->isA(4) && !StateMachine::getInstance()->getCurrentState()->isA(1)
        && !StateMachine::getInstance()->getCurrentState()->isA(5)) {
        while (MenuManager::getInstance()->getDepth() > 0)
            MenuManager::getInstance()->pop(false);
        InGameMenuA = true;
    } else if (!bIsInCutScene) {
        if (!CHudManager::s_hudManager->unknown0e9 && !StateMachine::getInstance()->getCurrentState()->isA(1)
            && !StateMachine::getInstance()->getCurrentState()->isA(2) && !StateMachine::getInstance()->getCurrentState()->isA(3)
            && !StateMachine::getInstance()->getCurrentState()->isA(4) && !StateMachine::getInstance()->getCurrentState()->isA(5)
            && !StateMachine::getInstance()->getCurrentState()->isA(0)) {
            InGameMenuA = true;
        } else if (StateMachine::getInstance()->getCurrentState()->isA(3)) {
            while (MenuManager::getInstance()->getDepth() > 1)
                MenuManager::getInstance()->pop(false);
            MenuManager::getInstance()->push(kOptionVolumes, false);
        } else if (StateMachine::getInstance()->getCurrentState()->isA(5)) {
            StateMachine::getInstance()->popState();
        }
    }
    resumeData = device->videoDriver->textureManager->unloadAllTexture();
    CResumeManager.DeleteBOBuffers();
    suspendGame();
}

// Pauses the current state, with an autosave when a game is loaded.
void Application::Pause()
{
    stateMachine->pause();
    if (GSLoading::isGameLoaded()) {
        SaveGame save;
        save.SampleAndSave(SaveGame::GetDefaultFilename());
    }
}

void Application::stopSoundThread()
{
    if (soundThreadRunning) {
        SoundManager::getInstance()->stopLowFpsMusic();
        soundThreadRunning = false;
    }
}

// Forwards glitch input events to the registered receivers, the debug console and the
// game event manager.
bool Application::onEvent(const glitch::SEvent& event)
{
    bool handled = false;
    for (ListIterator<glitch::IEventReceiver*> it = eventReceivers.begin(); it != eventReceivers.end(); ++it)
        handled |= (*it)->onEvent(event);

    if (event.EventType == 2) {
        DebugConsole::getInstance()->onKeyboardEvent(event.KeyInput);
        if (event.KeyInput.Key == 98 && event.KeyInput.PressedDown) {
            glitch::video::IVideoDriver* driver = device->videoDriver;
            driver->setTextureCreationFlag(256, !((driver->features >> 8) & 1));
        }
        EventManager::s_eventManager->raise(EvKeyboard(event.KeyInput.Key, event.KeyInput.Char,
                                                       event.KeyInput.PressedDown, event.KeyInput.Shift,
                                                       event.KeyInput.Control));
        handled = true;
    } else if (event.EventType == 1) {
        switch (event.MouseInput.Event) {
        case 2:
        case 5:
            EventManager::s_eventManager->raise(
                EvMouseButton(1, event.MouseInput.Event == 2, event.MouseInput.X, event.MouseInput.Y));
            break;
        case 7:
            EventManager::s_eventManager->raise(EvMouseWheel((int)event.MouseInput.Wheel));
            break;
        }
        handled = true;
    }
    return handled;
}

void Application::UnRegisterForIrrlichtEvents(glitch::IEventReceiver* receiver)
{
    if (receiver) {
        ListIterator<glitch::IEventReceiver*> it = eventReceivers.begin();
        while (eventReceivers.end() != it) {
            ListIterator<glitch::IEventReceiver*> next = it;
            ++next;
            if (receiver == *it)
                eventReceivers.erase(it);
            it = next;
        }
    }
}

void Application::UnRegisterForDrawingOnHUD(IDrawable* drawable)
{
    if (drawable) {
        ListIterator<IDrawable*> it = hudDrawables.begin();
        while (hudDrawables.end() != it) {
            ListIterator<IDrawable*> next = it;
            ++next;
            if (drawable == *it)
                hudDrawables.erase(it);
            it = next;
        }
    }
}

void Application::UnRegisterForDrawingInScene(IDrawable* drawable)
{
    if (drawable) {
        ListIterator<IDrawable*> it = sceneDrawables.begin();
        while (sceneDrawables.end() != it) {
            ListIterator<IDrawable*> next = it;
            ++next;
            if (drawable == *it)
                sceneDrawables.erase(it);
            it = next;
        }
    }
}

void Application::UnRegisterForUpdate(IUpdatable* updatable)
{
    if (updatable) {
        ListIterator<IUpdatable*> it = updatables.begin();
        while (updatables.end() != it) {
            ListIterator<IUpdatable*> next = it;
            ++next;
            if (updatable == *it)
                updatables.erase(it);
            it = next;
        }
    }
}

void Application::RegisterForIrrlichtEvents(glitch::IEventReceiver* receiver)
{
    if (receiver)
        eventReceivers.push_back(receiver);
}

// Retail walks to the end of the list before linking the new node there.
void Application::RegisterForUpdate(IUpdatable* updatable)
{
    if (updatable) {
        ListIterator<IUpdatable*> it(updatables.node.next);
        ListIterator<IUpdatable*> end = updatables.end();
        while (end != it)
            ++it;
        ListNode<IUpdatable*>* added =
            static_cast<ListNode<IUpdatable*>*>(CustomAlloc(sizeof(ListNode<IUpdatable*>)));
        added->value = updatable;
        ListNodeBase* previous = updatables.node.prev;
        added->next = it.node;
        added->prev = previous;
        previous->next = added;
        updatables.node.prev = added;
    }
}

// Initialises the sound manager on first use and marks the sound thread as running.
void Application::startSoundThread()
{
    if (soundNeedsInit) {
        SoundManager::getInstance()->init();
        RegisterForUpdate(SoundManager::getInstance());
        Vehicle::RegisterCarSoundsCallbacks();
        soundNeedsInit = false;
    }
    if (!soundThreadRunning) {
        soundThreadRunning = true;
    }
}

// Ticks the registered updatables, the state machine and the menus, and keeps the
// periodic FPS and memory statistics timers.
void Application::_Update(int dt)
{
    unsigned int start = glitch::os::Timer::getMicroSeconds();
    for (ListIterator<IUpdatable*> it = updatables.begin(); it != updatables.end(); ++it)
        (*it)->update(dt);
    stateMachine->update(dt);
    MenuManager::getInstance()->update(stateMachine);

    glitch::video::IVideoDriver* driver = device->videoDriver;

    static int fps_time = device->timer->getTime();
    int now = device->timer->getTime();
    if (now - fps_time > 2000) {
        fps_time = now;
        if (g_printFps) {
            driver->getFPS();
            driver->getPrimitiveCountDrawn(0);
            driver->getDrawCallCount();
            driver->getDrawCall2DCount();
        }
    }

    static int mem_time = device->timer->getTime();
    now = device->timer->getTime();
    if (now - mem_time > 4000) {
        mem_time = now;
        if (g_printMem)
            PrintMemStats();
    }

    gUpdateTime += glitch::os::Timer::getMicroSeconds() - start;

    char* text = new char[100];
    sprintf(text, kFpsFormat, driver->getFPS());
    delete text;
}

// Saves when needed and tears the game down.
void Application::Quit()
{
    if (GSLoading::isGameLoaded() && StoryManager::getInstance()->mission->getState() != 4) {
        SaveGame save;
        save.SampleAndSave(SaveGame::GetDefaultFilename());
    }

    stopSoundThread();
    SoundManager::getInstance()->unInit();
    AchievementManager::s_achievementManager->clear();

    if (stateMachine) {
        while (stateMachine->getStackSize() > 0)
            stateMachine->popState();
    }

    WeaponManager::s_weaponManager->clean();
    StoryManager::tearDown();
    GS3DStuff::tearDown();

    if (moviePlayer)
        delete moviePlayer;
    moviePlayer = 0;
    delete accelerometer;
    accelerometer = 0;
    delete touchScreen;
    touchScreen = 0;
    delete fileSystem;
    fileSystem = 0;
    delete controlManager;
    controlManager = 0;
    delete stringManager;
    stringManager = 0;

    Vehicle::UnRegisterCarSoundsCallbacks();
    SceneAnimationSet::destroyColladaDatabase();
}

void Application::Destroy()
{
    Quit();
    delete this;
}

void Application::ExitApplication()
{
    SoundManager::getInstance()->stopAllSounds(0);
    appDestroy();
}

extern Application* gApplication;
extern bool bNoScale;
extern bool gAfterPostPostInit;

Application::Application()
    : glf::App(static_cast<glf::App::CreationFlag>(0))
{
    fileSystem = 0;
    touchScreen = 0;
    accelerometer = 0;
    moviePlayer = 0;
    stateMachine = 0;
    controlManager = 0;
    flag179e8 = false;
    value179f8 = 0.0f;
    value179fc = 0;
    drawAll = false;
    soundNeedsInit = true;
    object17a04 = 0;
    soundThreadRunning = false;
    gApplication = this;
    flag17a02 = false;
    resumeData = 0;
    bNoScale = false;
}

void Application::RegisterForDrawingInScene(IDrawable* drawable)
{
    if (drawable)
        sceneDrawables.push_back(drawable);
}

// Reacts to application events: 3 and 4 are orientation changes, 8 restarts the sleep timer and 9 is
// the loss of focus, which pauses a running game into the in-game menu.
bool Application::HandleEvent(glf::Event event, const void* data)
{
    switch (static_cast<unsigned int>(event) & 0xffffff) {
    case 3:
        ScriptManager::getInstance()->isInCinematic();
        if (!gAfterPostPostInit) {
            if (GS3DStuff::b_isAutoOri)
                GS3DStuff::SetCurrentOrientation(glitch::video::ORIENTATION_270);
        } else if (GS3DStuff::b_isAutoOri) {
            GS3DStuff::SetCurrentOrientation(glitch::video::ORIENTATION_270);
            if (MenuManager::getInstance()->isInGameMenu() && s_isInIGMFirst)
                showStatusBar(GS3DStuff::s_orientation == 3);
        }
        break;
    case 4:
        ScriptManager::getInstance()->isInCinematic();
        if (!gAfterPostPostInit) {
            if (GS3DStuff::b_isAutoOri)
                GS3DStuff::SetCurrentOrientation(glitch::video::ORIENTATION_90);
        } else if (GS3DStuff::b_isAutoOri) {
            GS3DStuff::SetCurrentOrientation(glitch::video::ORIENTATION_90);
            if (MenuManager::getInstance()->isInGameMenu() && s_isInIGMFirst)
                showStatusBar(GS3DStuff::s_orientation == 3);
        }
        break;
    case 8:
        g_sleepTimer = 0;
        break;
    case 9:
        if (gAfterPostPostInit) {
            CHudManager* hud = CHudManager::s_hudManager;
            if ((hud->isMinimapVisible() && !hud->isLocked()) || (Player::s_player && Player::s_player->isInSnipingHUD())) {
                SoundManager::getInstance()->pauseAllSounds();
                GSInGameMenu::switchFadein(false);
                StateMachine::getInstance()->pushState<GSInGameMenu>();
            } else if (!StateMachine::s_isInMainMenu && MenuManager::getInstance()->isInGameMenu()
                       && !s_isInIGMFirst) {
                SoundManager::getInstance()->pauseAllSounds();
                GSInGameMenu::switchFadein(true);
                MenuManager::getInstance()->popAll(false);
                StateMachine::getInstance()->pushState<GSInGameMenu>();
            }
            if (s_isInLoadingAll) {
                s_inInterrupt = true;
                g_sleepTimer = 0;
                gIsSuspended = true;
            } else {
                s_inInterrupt = true;
                g_sleepTimer = 1;
            }
        } else {
            s_inInterrupt = true;
            g_sleepTimer = 0;
            gIsSuspended = true;
        }
        break;
    }
    return false;
}

// Handles Android-internal interruptions: resumes the low-FPS music or pauses into the
// in-game menu.
void Application::InternalInterrupt(bool resume)
{
    if (gFirstFrame)
        return;

    appDebugLog(logTag, kInternalInterruptResume);
    if (resume) {
        if (StateMachine::getInstance()->getCurrentState()->isA(3) || StateMachine::getInstance()->getCurrentState()->isA(2)
            || StateMachine::getInstance()->getCurrentState()->isA(4)) {
            appDebugLog(logTag, kInternalInterruptResume1);
            SoundManager::getInstance()->playLowFpsMusic(13, true);
        }
        return;
    }

    SoundManager::getInstance()->BlockSounds(true);
    SoundManager::getInstance()->stopAllSounds(2);
    SoundManager::getInstance()->paused = true;
    if (!CHudManager::s_hudManager->unknown0e9 && !StateMachine::getInstance()->getCurrentState()->isA(1)
        && !StateMachine::getInstance()->getCurrentState()->isA(2) && !StateMachine::getInstance()->getCurrentState()->isA(3)
        && !StateMachine::getInstance()->getCurrentState()->isA(4) && !StateMachine::getInstance()->getCurrentState()->isA(0)
        && !StateMachine::getInstance()->getCurrentState()->isA(5) && !bIsInCutScene
        && !ScriptManager::getInstance()->isSkipButtonVisible())
        Application::GetInstance()->stateMachine->pushState<GSInGameMenu>();
    SoundManager::getInstance()->BlockSounds(false);
}

// Restores sounds and the in-game menu after an OS interruption.
void ResumeStateFromInterrupt()
{
    if (gFirstFrame)
        return;

    SoundManager::getInstance()->resumeAllSounds();
    SoundManager::getInstance()->BlockSounds(false);

    if (InGameMenuA) {
        Application::GetInstance()->stateMachine->pushState<GSInGameMenu>();
        InGameMenuA = false;
        SoundManager::getInstance()->stopAllSounds(0);
        SoundManager::getInstance()->playLowFpsMusic(13, true);
    } else if (StateMachine::getInstance()->getCurrentState()->isA(3)) {
        if (MenuManager::getInstance()->getDepth() > 1)
            MenuManager::getInstance()->pop(false);
        SoundManager::getInstance()->playLowFpsMusic(13, true);
    }

    gSkipSplash = true;
    if (isInIgp)
        IGP_Start();
}

// Handles the Android back (4) and menu (0x52) keys. An ordinary game state opens the in-game menu.
// Otherwise back closes the current menu, asks about leaving the map, or sends the application to the
// background, and menu closes every menu of the loading-type state (4).
void Application::DeviceKeyPress(int key)
{
    if (gFirstFrame)
        return;

    char* text = new char[200];
    sprintf(text, kDeviceKeyInput, key);
    appDebugLog(logTag, text);
    delete text;

    if (key == 0x52) {
        if (StateMachine::getInstance()->getCurrentState()->isA(4)) {
            while (MenuManager::getInstance()->getDepth() > 0)
                MenuManager::getInstance()->pop(false);
            SoundManager::getInstance()->pauseAllSounds();
        } else if (!CHudManager::s_hudManager->unknown0e9 && !StateMachine::getInstance()->getCurrentState()->isA(1)
                   && !StateMachine::getInstance()->getCurrentState()->isA(2)
                   && !StateMachine::getInstance()->getCurrentState()->isA(3)
                   && !StateMachine::getInstance()->getCurrentState()->isA(5)
                   && !StateMachine::getInstance()->getCurrentState()->isA(4)
                   && !StateMachine::getInstance()->getCurrentState()->isA(0)) {
            SoundManager::getInstance()->stopAllSounds(0);
            while (MenuManager::getInstance()->getDepth() > 0)
                MenuManager::getInstance()->pop(false);
            Application::GetInstance()->stateMachine->pushState<GSInGameMenu>();
        } else if (bIsInCutScene || ScriptManager::getInstance()->isSkipButtonVisible()) {
            return;
        }
    } else if (key == 4) {
        if (isInIgp && g_SuspendMainLoop) {
            IGP_End();
            SoundManager::getInstance()->playLowFpsMusic(13, true);
            return;
        }
        if (bIsInCutScene || ScriptManager::getInstance()->isSkipButtonVisible())
            return;
        if (!CHudManager::s_hudManager->unknown0e9 && !StateMachine::getInstance()->getCurrentState()->isA(1)
            && !StateMachine::getInstance()->getCurrentState()->isA(2)
            && !StateMachine::getInstance()->getCurrentState()->isA(3)
            && !StateMachine::getInstance()->getCurrentState()->isA(5)
            && !StateMachine::getInstance()->getCurrentState()->isA(4)
            && !StateMachine::getInstance()->getCurrentState()->isA(0)) {
            SoundManager::getInstance()->stopAllSounds(0);
            while (MenuManager::getInstance()->getDepth() > 0)
                MenuManager::getInstance()->pop(false);
            Application::GetInstance()->stateMachine->pushState<GSInGameMenu>();
        } else if (StateMachine::getInstance()->getCurrentState()->isA(4) && MenuManager::getInstance()->getDepth() > 1) {
            static_cast<Menus::Map*>(MenuManager::getInstance()->getMenuFX()->GetCurrentState())->DisableConfirmation();
            MenuManager::getInstance()->pop(false);
        } else if (StateMachine::getInstance()->getCurrentState()->isA(4) && MenuManager::getInstance()->getDepth() == 1) {
            static_cast<Menus::Map*>(MenuManager::getInstance()->getMenuFX()->GetCurrentState())->EnableConfirmation();
        } else if (StateMachine::getInstance()->getCurrentState()->isA(3) && MenuManager::getInstance()->getDepth() > 1) {
            MenuManager::getInstance()->pop(false);
        } else if (StateMachine::getInstance()->getCurrentState()->isA(2) || StateMachine::getInstance()->getCurrentState()->isA(1)
                   || !StateMachine::getInstance()->getCurrentState()->isA(0)
                   || (StateMachine::getInstance()->getCurrentState()->isA(3) && MenuManager::getInstance()->getDepth() == 1)) {
            nativeSendAppBackground();
        }
    }
}

void Application::Resume()
{
    if (Player::s_player && !Player::s_player->hasFlag588(1) && !CHudManager::s_hudManager->isLocked())
        Player::s_player->Stop();
    resumeTime = device->timer->getTime();
    touchScreen->clear();
    stateMachine->resume();
    CHudManager* hud = CHudManager::s_hudManager;
    if (hud->isMinimapVisible() && !hud->isLocked())
        stateMachine->pushState<GSInGameMenu>();
    else if (MenuManager::getInstance()->isInGameMenu())
        MenuManager::getInstance()->popTo(kMapMenu, false, true);
    else if (StateMachine::s_isInMainMenu)
        StateMachine::getInstance()->switchState<GSMainMenu>();
}

// Parses the "-option" command-line switches for texture streaming, memory tracking,
// the batch files, the bdae file, rotation, the performance profile and the language,
// then creates the Application.
Application* NewApp(int argc, char** argv)
{
    g_loadBatch = true;
    bool trackMem = false;
    for (int i = 0; i < argc; ++i) {
        if (*reinterpret_cast<const signed char*>(argv[i]) != '-')
            continue;
        const char* option = argv[i] + 1;
        if (!strcasecmp(option, textureStreamingOption)) {
            gUseTextureStreaming = true;
        } else if (!strcasecmp(option, kTrackMem)) {
            trackMem = true;
            gTrackMem = true;
        } else if (!strcasecmp(option, saveBatchOption)) {
            g_saveBatch = true;
            g_loadBatch = false;
            g_batchFileName = argv[++i];
        } else if (!strcasecmp(option, loadBatchOption)) {
            g_loadBatch = true;
            g_saveBatch = false;
            if (i + 1 < argc && *reinterpret_cast<const signed char*>(argv[i + 1]) != '-')
                g_batchFileName = argv[++i];
        } else if (!strcasecmp(option, loadBdaeOption)) {
            g_loadBdaeFileName = argv[++i];
        } else if (!strcasecmp(option, rotateOption)) {
            gUseRotatedScreen = true;
        } else if (!strcasecmp(option, highOption)) {
            gIsHighRes = true;
            g_perfConfig = 2;
        } else if (!strcasecmp(option, lowOption)) {
            gIsHighRes = false;
            g_perfConfig = 0;
        } else if (!strcasecmp(option, langOption)) {
            if (i + 1 < argc && *reinterpret_cast<const signed char*>(argv[i + 1]) != '-')
                gLang = Str2Lang(argv[i + 1]);
        }
    }
    if (!trackMem)
        gTrackMem = false;
    return new (kApplicationSource, 3428, 1) Application;
}

extern bool HandlingInterrupt;

// Drops the state's graphics after an OS interruption and shows the interrupt loading state.
void Application::ResumeFromInterrupt()
{
    if (gFirstFrame)
        return;

    HandlingInterrupt = true;
    appDebugLog(logTag, kResumeFromInterrupt1);
    resumeGame();
    StateMachine::getInstance()->getCurrentState()->isA(1);
    device->slot03();
    StateMachine::getInstance()->pushState<GSInterruptLoading>();

    GSInterruptLoading* state = reinterpret_cast<GSInterruptLoading*>(StateMachine::getInstance()->getCurrentState());
    state->setup(device->videoDriver, resumeData);
    state->wasInMainMenu = StateMachine::s_isInMainMenu;
    StateMachine::s_isInMainMenu = false;
}

// Declarations used only by buildBatchMesh. They stay below NewApp: placed above it, they
// change which register holds one zero there.
extern "C" {
void* fopen(const char* path, const char* mode);
int fclose(void* file);
int remove(const char* path);
}

void GlitchFree(void* pointer);

static const char kSunScene[] STRING_SECTION(_ZL9kSunScene) = "sun.bdae";
static const char kSunDummyNode[] STRING_SECTION(_ZL13kSunDummyNode) = "sun_dummy-node";
static const char kReadBinary[] STRING_SECTION(_ZL11kReadBinary) = "rb";

namespace std {
template <class T, class Alloc>
class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            GlitchFree(start);
    }

    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

namespace glitch {
namespace core {

template <class T> struct dimension2d {
    dimension2d(T width, T height) : Width(width), Height(height) {}
    T Width;
    T Height;
};

}
}

// The scene classes that buildBatchMesh works on; unnamed slots are placeholders.
namespace glitch {
namespace scene {

enum E_SCENE_NODE_TYPE { ESNT_LIGHT = 0x7468676c }; // 'lght'

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void setVisible(bool visible);  // +0x48
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child); // +0x5c
    virtual void slot24();
    virtual void slot25();
    virtual void remove();                  // +0x68

    void getSceneNodesFromType(E_SCENE_NODE_TYPE type,
                               std::vector<ISceneNode*, core::SAllocator<ISceneNode*, memory::EMH_DEFAULT> >& nodes);
    ISceneNode* getSceneNodeFromUID(const char* uid);
};

class CDummyTransformationSceneNode : public ISceneNode {
public:
    CDummyTransformationSceneNode(int id);

private:
    unsigned char unknown004[400 - 4];
};

class CLightSceneNode : public ISceneNode {
public:
    CLightSceneNode(bool directional);

private:
    unsigned char unknown004[344 - 4];
};

class CBatchMesh : public IReferenceCounted {
public:
    CBatchMesh(unsigned int segmentCount);
    virtual ~CBatchMesh();
    void quantizeComponents(bool positions, bool normals, video::IVideoDriver* driver);

    int referenceCount;                     // +4

private:
    unsigned char unknown008[124 - 8];
};

class ISegmentCompileCallback {
public:
    virtual ~ISegmentCompileCallback() {}
    virtual void keyFunction();
};

class CSceneManager {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15(int unknown);       // +0x3c
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void compile(ISceneNode* root, ISceneNode* target, int flags, ISegmentCompileCallback* callback,
                         int unknown, const core::vector3d<float>& offset); // +0x58
    virtual void slot23();
    virtual void drawAll(float unknown0, int unknown1); // +0x60

    ISceneNode* rootNode;                   // +4
    unsigned char unknown008[592 - 8];
    bool flag250;                           // +592, cleared while the batch is compiled
};

}

namespace collada {

class CColladaDatabase {
public:
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file,
                                             CColladaFactory* factory);
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file, bool unknown,
                                             CColladaFactory* factory);
};

}
}

// A glitch::collada factory; only its vtable is used here, so the base is not declared.
class CCustomResFactory {
public:
    CCustomResFactory() {}
    virtual void keyFunction();
};

namespace glitch {
namespace collada {

class CResFileManager {
public:
    static CResFileManager* Inst;

    unsigned char unknown00[36];
    CCustomResFactory* factory;             // +36
};

}
}

class CCustomBatchMeshExt : public glitch::scene::CBatchMesh {
public:
    CCustomBatchMeshExt(unsigned int segmentCount)
        : glitch::scene::CBatchMesh(segmentCount), unknown07c(0), unknown080(0), unknown084(0)
    {
    }
    virtual void keyFunction();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void write(glitch::io::IWriteFile* file, glitch::video::IVideoDriver* driver, int unknown0,
                       bool unknown1, bool unknown2); // +0x34

private:
    int unknown07c;
    int unknown080;
    int unknown084;
};

class CCustomBatchGridSceneNode : public glitch::scene::ISceneNode {
public:
    CCustomBatchGridSceneNode(const glitch::core::dimension2d<unsigned int>& cells, unsigned int levels, int id,
                              boost::intrusive_ptr<glitch::scene::CBatchMesh>& mesh);

private:
    unsigned char unknown004[536 - 4];
};

struct SCustomBatchCompileCallback : public glitch::scene::ISegmentCompileCallback {
    SCustomBatchCompileCallback(glitch::scene::CSceneManager* manager);
    // An undefined key function that keeps the vtable external; the slot is not claimed.
    virtual void callbackKeyFunction();

    glitch::scene::CSceneManager* manager;
};

class CStreamTextureManager {
public:
    static CStreamTextureManager* Get();
    void Init();
};

void PostBatchCompilationStep(boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh);

// Builds the static batch file: loads the level scene, hides its lights, attaches the sun,
// compiles everything into a CCustomBatchMeshExt owned by a grid scene node, and writes the
// mesh to g_batchFileName.
void buildBatchMesh()
{
    glitch::IDevice* device = Application::GetInstance()->device;
    glitch::video::IVideoDriver* driver = device->videoDriver;
    glitch::scene::CSceneManager* manager = device->sceneManager;
    SceneNodeManager::getInstance()->setup();
    driver->setTextureCreationFlag(256, true);
    driver->setTextureCreationFlag(16, true);
    driver->textureManager->flags &= ~1u;
    CCustomResFactory* factory = new (kApplicationSource, 737, 1) CCustomResFactory;
    glitch::collada::CResFileManager::Inst->factory = factory;
    CStreamTextureManager::Get()->Init();

    glitch::scene::ISceneNode* scene = glitch::collada::CColladaDatabase::constructScene(
        driver, g_loadBdaeFileName, CGameFactory::getInstance());
    std::vector<glitch::scene::ISceneNode*,
                glitch::core::SAllocator<glitch::scene::ISceneNode*, glitch::memory::EMH_DEFAULT> > lights;
    scene->getSceneNodesFromType(glitch::scene::ESNT_LIGHT, lights);
    for (int i = 0; static_cast<unsigned int>(i) < lights.size(); ++i)
        lights[i]->setVisible(false);

    glitch::scene::ISceneNode* sunAnchor =
        new (kApplicationSource, 760, 1) glitch::scene::CDummyTransformationSceneNode(0);
    glitch::scene::ISceneNode* sunDummy;
    if (gUseDynamicLights) {
        glitch::scene::ISceneNode* sun = glitch::collada::CColladaDatabase::constructScene(
            driver, kSunScene, true, CLightFactory::getInstance());
        glitch::scene::ISceneNode* light = new (kApplicationSource, 766, 1) glitch::scene::CLightSceneNode(true);
        manager->rootNode->addChild(sun);
        manager->rootNode->addChild(light);
        sunDummy = sun->getSceneNodeFromUID(kSunDummyNode);
    } else {
        sunDummy = scene->getSceneNodeFromUID(kSunDummyNode);
    }
    if (sunDummy)
        sunDummy->addChild(sunAnchor);

    boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh(new (kApplicationSource, 787, 1) CCustomBatchMeshExt(48));
    glitch::core::dimension2d<unsigned int> cells(48, 48);
    CCustomBatchGridSceneNode* grid = new (kApplicationSource, 789, 1) CCustomBatchGridSceneNode(cells, 2, -1, mesh);
    manager->rootNode->addChild(grid);
    SCustomBatchCompileCallback callback(manager);
    manager->flag250 = false;
    manager->rootNode->addChild(scene);
    scene->drop();
    manager->compile(manager->rootNode, grid, 0, &callback, 0,
                     glitch::core::vector3d<float>(0.0f, 0.0f, 0.0f));
    PostBatchCompilationStep(mesh);
    manager->flag250 = true;
    scene->remove();
    mesh->quantizeComponents(false, false, driver);
    grid->drop();

    void* existing = fopen(g_batchFileName, kReadBinary);
    if (existing) {
        fclose(existing);
        remove(g_batchFileName);
    }
    glitch::io::IWriteFile* file = device->fileSystem->createAndWriteFile(g_batchFileName, false);
    static_cast<CCustomBatchMeshExt*>(mesh.get())->write(file, driver, 0, true, true);
    file->drop();
}

// The HUD list stays sorted by drawing layer.
void Application::RegisterForDrawingOnHUD(IDrawable* drawable)
{
    if (drawable) {
        hudDrawables.insert(hudDrawables.end(), drawable);
        hudDrawables.sort(&IDrawable::comp);
    }
}

Application::~Application()
{
    delete gGlobalTweaks;
    gGlobalTweaks = 0;
    delete gPlayerDebugs;
    gPlayerDebugs = 0;
    delete gNPCDebugs;
    gNPCDebugs = 0;
    delete gOptimTweaks;
    gOptimTweaks = 0;
    device->drop();
    FileManager::Destroy();
    gOptimTweaks = 0;
    gNPCDebugs = 0;
    if (object17a04)
        object17a04->drop();
}

extern boost::intrusive_ptr<glitch::video::ITexture> g_colorTex;
extern boost::intrusive_ptr<glitch::video::IRenderBuffer> g_depthBuffer;
extern boost::intrusive_ptr<glitch::video::IRenderTarget> g_target;
extern glitch::core::rect<int> g_colorDestRect;
extern glitch::core::rect<int> g_depthDestRect;
extern glitch::core::rect<int> g_sourceRect;
extern boost::intrusive_ptr<glitch::video::CMaterial> g_material;

// Library code. The static initializer registers these destructors for the end of the program.
namespace boost {
template <> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
template <> intrusive_ptr<glitch::video::CMaterialRenderer>::~intrusive_ptr();
}
typedef std::vector<boost::intrusive_ptr<glitch::video::ITexture>,
                    std::allocator<boost::intrusive_ptr<glitch::video::ITexture> > > TextureVector;
namespace std {
template <> TextureVector::~vector();
}

// Miami moves the file system to the resources path. With g_saveBatch set it only
// builds the batch mesh and exits. Otherwise it sets up the video driver, logging and
// the sprite transform, then creates the control and string managers. PostPostInit and
// the vox engine follow before GSMoviePlayer starts.
void Application::Init(glitch::IDevice* newDevice)
{
    device = newDevice;
    newDevice->fileSystem->changeWorkingDirectoryTo(FileSystemBase::s_fileSystemBase->getResourcesPath());
    if (g_saveBatch) {
        buildBatchMesh();
        exit(0);
    }
    glitch::video::IVideoDriver* driver = GetVideoDriver();
    driver->flags &= ~4u;
    driver->setTextureCreationFlag(16, true);
    glitch::os::Printer::setLogLevel(static_cast<glitch::ELOG_LEVEL>(1));
    newDevice->setEventReceiver(this);

    Matrix4 transform;
    memset(transform.m, 0, sizeof(transform.m));
    transform.m[0] = 1.0f;
    transform.m[5] = 1.0f;
    transform.m[10] = 1.0f;
    transform.m[15] = 1.0f;
    transform.definitelyIdentity = false;
    transform.m[12] = -0.375f;
    transform.m[13] = -0.375f;
    memcpy(&ASprite::s_global_transform, &transform, 65);

    controlManager = new (kApplicationSource, 898, 1) CControlManager;
    stateMachine = StateMachine::getInstance();
    stringManager = new (kApplicationSource, 900, 1) StringManager;
    PostPostInit(newDevice);
    vox::VoxEngine::GetVoxEngine()->Initialize();
    stateMachine->switchState<GSMoviePlayer>();
}

void Application::InitWin32(glitch::IDevice* device)
{
    Init(device);
}

void tweakableSetRangeDesc(glitch::debugger::CTweakable* tweakable, const char* name, const char* range)
{
    stlp_priv::_Rb_tree_node_base* node = tweakable->mappings._M_find(name);
    if (node != &tweakable->mappings._M_header) {
        glitch::debugger::CTweakable::MappingNode* found =
            static_cast<glitch::debugger::CTweakable::MappingNode*>(node);
        found->mapping.range = range;
        found->mapping.desc = kEmptyText;
    }
}

// The "Player" tweak page: the player debug switches, the behaviour filter string and
// the auto-destination cancel tunables with their range descriptions.
inline PlayerDebugs::PlayerDebugs()
    : CTweakable(Application::GetInstance()->device)
{
    pageName = kPlayerName;
    registerVariable(kDebugPlayer, gDebugPlayer);
    registerVariable(kDebugTestRay, gDebugTestRay);
    registerVariable(kDebugPathFinding, gDebugPathFinding);
    registerVariable(kDebugPlayerCover, gDebugPlayerCover);
    registerVariable(kDebugPlayerAI, gDebugPlayerAI);
    registerVariable(kDebugPlayerBehavior, gDebugPlayerBehavior);
    registerVariable(kDebugPlayerAnimation, gDebugPlayerAnimation);
    registerVariable(kDebugAutoDestination, gAutoDestinationCancelDebug);
    registerVariable(kCancelDotName, gAutoDestinationCancelDot);
    tweakableSetRangeDesc(this, kCancelDotName, kCancelDotRange);
    registerVariable(kCancelTimerName, gAutoDestinationCancelTimer);
    tweakableSetRangeDesc(this, kCancelTimerName, kCancelTimerRange);
}

// The "NPCs" tweak page: the NPC and guard debug switches, the ID, behaviour and animation
// filter strings, and the progression tunables with their range descriptions. "Animation" and
// "debugNPCAnimation" stay literals: the linker keeps the first inside the second.
inline NPCDebugs::NPCDebugs()
    : CTweakable(Application::GetInstance()->device)
{
    pageName = kNpcsPage;
    registerVariable(kDebugNPCAttackRange, gDebugNPCAttackRange);
    registerVariable(kDebugNPC, gDebugCharacter);
    registerVariable(kDebugPathFinding, gDebugPathFinding);
    registerVariable(kDebugGuard, gDebugGuard);
    registerVariable(kDebugNPCCover, gDebugNPCCover);
    registerVariable(kDebugNPCAI, gDebugNPCAI);
    registerVariable(kDebugOnlyNPCWithID, gDebugOnlyNPCWithID);
    registerVariable(kDebugNPCWithID, gDebugNPCWithID);
    registerVariable(kDebugNPCBehavior, gDebugNPCBehavior);
    registerVariable("debugNPCAnimation", gDebugNPCAnimation);
    registerVariable(kActorName, gDebugActorWithName);
    registerVariable("Animation", gDebugAnimation);
    registerVariable(kToken, gDebugNPCToken);
    registerVariable(kProgressionFrames, gProgressionFrames);
    tweakableSetRangeDesc(this, kProgressionFrames, kProgressionFramesRange);
    registerVariable(kProgressionDistance, gProgressionDistance);
    tweakableSetRangeDesc(this, kProgressionDistance, kProgressionDistanceRange);
}

// A header inline: re-applies the profiler toggle when the "profile" tweak changes.
inline void OptimTweaks::onSetValue(const std::string& name)
{
    if (name == kProfile)
        Application::GetInstance()->EnableProfilerEvents(g_useProfilerScope);
}

// The "optims" tweak page: switches and limits for drawing, streaming, collisions, sounds and
// profiling.
inline OptimTweaks::OptimTweaks()
    : CTweakable(Application::GetInstance()->device)
{
    pageName = kOptimsPage;
    registerVariable(kEnable2D, g_enableDraw2D);
    registerVariable(kEnableViewportConfig, g_enableViewportConfig);
    registerVariable(kViewportConfigIdx, g_viewportConfigIdx);
    tweakableSetRangeDesc(this, kViewportConfigIdx, kRange0To3);
    registerVariable(kFinishSolid, g_finishSolid);
    registerVariable(kSleepLittle, g_sleepLittle);
    registerVariable(kNoTextureStreaming, g_noTextureStreaming);
    registerVariable(kMainThreadSleepEveryFrame, gMainThreadSleepEveryFrame);
    registerVariable(kUseSpawn, gUseSpawn);
    registerVariable(kEnableAi, gEnableAi);
    registerVariable(kDrawSkyboxTexture, g_drawSkyBoxTexture);
    registerVariable(kDrawSkyboxSun, g_drawSkyBoxSun);
    registerVariable(kDrawSkyboxMoon, g_drawSkyBoxMoon);
    registerVariable(kDrawSkyboxEnvmap, g_drawEnvMap);
    registerVariable(kTweakEnableRetroEffect, gTweakEnableRetroEffect);
    registerVariable(kMaxDynamicBatchSegmentSize, gMaxDynamicBatchSegmentSize);
    tweakableSetRangeDesc(this, kMaxDynamicBatchSegmentSize, kMaxDynamicBatchSegmentRange);
    registerVariable(kCreateCollisions, g_createCollisions);
    registerVariable(kCollisionIterations, g_collisionIterations);
    tweakableSetRangeDesc(this, kCollisionIterations, kRange1To500);
    registerVariable(kRegisterSceneNodeResetDelay, gRegisterSceneNodeResetDelay);
    registerVariable(kRegisterLowResSceneNodeResetDelay, gRegisterLowResSceneNodeResetDelay);
    registerVariable(kStreamedTextureCommitDelay, gStreamedTextureCommitDelay);
    registerVariable(kProfile, g_useProfilerScope);
    Application::GetInstance()->EnableProfilerEvents(g_useProfilerScope);
    registerVariable(kDisableGlitchProfilerScopes, gDisableGlitchProfilerScopes);
    registerVariable(kPerfConfig, g_perfConfig);
    registerVariable(kUseSounds, gUseSounds);
    registerVariable(kTweakEnableShadow, gTweakEnableShadow);
    registerVariable(kUseMetro, g_useMetro);
    registerVariable(kDisplayLowRes, gDisplayLowRes);
    registerVariable(kDisplayHiRes, gDisplayHiRes);
    registerVariable(kDrawWaterNear, gDrawWaterNear);
    registerVariable(kDrawWaterFar, gDrawWaterFar);
    registerVariable(kDrawSkybox, gDrawSkybox);
    registerVariable(kPerfFarHighRes, gPhonePerf.farHighRes);
    tweakableSetRangeDesc(this, kPerfFarHighRes, kRange0To100000);
    registerVariable(kPerfFarLowRes, gPhonePerf.farLowRes);
    tweakableSetRangeDesc(this, kPerfFarLowRes, kRange0To100000);
    registerVariable(kRenderTargetWidth, g_renderTargetWidth);
    tweakableSetRangeDesc(this, kRenderTargetWidth, kRange256To1024);
    registerVariable(kRenderTargetHeight, g_renderTargetHeight);
    tweakableSetRangeDesc(this, kRenderTargetHeight, kRange256To768);
    registerVariable(kUseDraw2dOptim, gUseDraw2dOptim);
}

// The "globals" tweak page: the debug globals, with range descriptions for the two
// integer tweaks.
inline GlobalTweaks::GlobalTweaks()
    : CTweakable(Application::GetInstance()->device)
{
    pageName = kGlobalsPage;
    registerVariable(kCollisionFrontDistance, g_collisionFrontDistance);
    registerVariable(kCollisionUpperDistance, g_collisionUpperDistance);
    registerVariable(kAddSleepTime, gAddSleepTime);
    registerVariable(kTrackMem, gTrackMem);
    registerVariable(kDebugBoundingBoxes, gDebugBoundingBoxes);
    registerVariable(kDebugCollision, gDebugCollision);
    registerVariable(kShowPath, g_showPath);
    registerVariable(kPrintFps, g_printFps);
    registerVariable(kPrintMem, g_printMem);
    registerVariable(kPrintSpawnInfo, g_printSpawnInfo);
    registerVariable(kUseLightings, g_useLightings);
    registerVariable(kTexLODBias, g_texLODBias);
    registerVariable(kMaxDynamicBatchSegmentSize, gMaxDynamicBatchSegmentSize);
    tweakableSetRangeDesc(this, kMaxDynamicBatchSegmentSize, kMaxDynamicBatchSegmentRange);
    registerVariable(kTweakWantedLevel, g_tweakWantedLevel);
    registerVariable(kWantedLevel, g_tweakedWantedLevel);
    registerVariable(kTweakPlayerHealth, g_tweakPlayerHealth);
    registerVariable(kTweakedPlayerHealth, g_tweakedPlayerHealth);
    tweakableSetRangeDesc(this, kTweakedPlayerHealth, kTweakedPlayerHealthRange);
    registerVariable(kDebugMetatype, gDebugMetatype);
    registerVariable(kDebugSpawn, gDebugSpawn);
    registerVariable(kPrintPlayingSounds, gPrintPlayingSounds);
    registerVariable(kDisplaySpriteFps, gDebugSpriteFps);
}

// Polls the mouse and the debug keys. Raises the mouse wheel and button events, then handles at most
// one key: pause, resume, back, menu, closing the device, the scene node report, the wanted level, a
// jump to the next checkpoint, and running scripts. Returns whether a key was handled.
bool Application::UpdateKeys()
{
    glf::InputManager* input = GetInputMgr();
    glf::Keyboard* keyboard = input->GetKeyboard(0);
    glf::Mouse* mouse = input->GetMouse(0);
    EventManager* events = EventManager::s_eventManager;

    if (mouse->buttons[2].IsPressed())
        events->raise(EvMouseWheel(1));
    else if (mouse->buttons[1].IsPressed())
        events->raise(EvMouseWheel(-1));

    short x = mouse->cursors[0].x;
    short y = mouse->cursors[0].y;
    if (mouse->buttons[0].IsPressed())
        events->raise(EvMouseButton(1, true, x, y));
    events->updateEvents(*input);

    if (keyboard->keys[glf::KEY_PAUSE].IsPressed()) {
        IntterruptPause();
        return true;
    }
    if (keyboard->keys[glf::KEY_RESUME].IsPressed()) {
        ResumeFromInterrupt();
        return true;
    }
    if (keyboard->keys[glf::KEY_BACK].IsPressed()) {
        DeviceKeyPress(4);
        return true;
    }
    if (keyboard->keys[glf::KEY_MENU].IsPressed()) {
        DeviceKeyPress(0x52);
        return true;
    }
    if (keyboard->keys[glf::KEY_CLOSE_DEVICE].IsPressed()) {
        Application::GetInstance()->device->closeDevice();
        return true;
    }
    if (keyboard->keys[glf::KEY_REPORT_SCENE].IsPressed()) {
        SceneNodeManager::getInstance()->report();
        return true;
    }
    if (keyboard->keys[glf::KEY_NOTHING].IsPressed())
        return true;
    if (keyboard->keys[glf::KEY_BACK].IsPressed()) {
        int level = WantedLevelManager::getInstance()->level + 1;
        if (level <= 5)
            WantedLevelManager::getInstance()->setWantedLevel(level);
        return true;
    }
    if (keyboard->keys[glf::KEY_MENU].IsPressed()) {
        int level = WantedLevelManager::getInstance()->level - 1;
        if (level >= 0)
            WantedLevelManager::getInstance()->forceWantedLevel(level);
        return true;
    }
    if (keyboard->keys[glf::KEY_GO_TO_CHECKPOINT].IsPressed()) {
        LevelObject* checkpoint = ScriptManager::getInstance()->getFirstAvailableCheckpoint();
        Vehicle* vehicle = ScriptManager::getInstance()->getVehicleToSteal();
        Player* player = Player::s_player;
        if (checkpoint && player) {
            if (player->getVehicle()) {
                player->getVehicle()->moveTo(checkpoint);
                player->getVehicle()->aiSetDestination(0);
                GS3DStuff::streamingInit();
            } else {
                player->moveTo(checkpoint);
                player->aiSetDestination(0);
                GS3DStuff::streamingInit();
            }
        } else if (vehicle && player) {
            player->moveTo(vehicle);
            player->aiSetDestination(0);
            GS3DStuff::streamingInit();
        } else if (player->getVehicle()) {
            if (StoryManager::getInstance()->race && StoryManager::getInstance()->race->getCheckpoint()) {
                player->getVehicle()->moveTo(StoryManager::getInstance()->race->getCheckpoint());
                player->getVehicle()->aiSetDestination(0);
                GS3DStuff::streamingInit();
            }
        }
        return true;
    }
    if (keyboard->keys[glf::KEY_REACH_COMMAND].IsPressed()) {
        ScriptManager::getInstance()->reachRunningCommand(0x83);
        return true;
    }
    if (keyboard->keys[glf::KEY_REWIND_SCRIPTS].IsPressed()) {
        ScriptManager::getInstance()->rewindRunningScripts(-1);
        return true;
    }
    return keyboard->keys[glf::KEY_REPORT_ONLY].IsPressed();
}

// Creates the glf file system, accelerometer and touch screen and registers the latter
// two for updates. Then it creates the glitch device, installs the vox file wrappers,
// sets the orientation, loads the performance profile and creates the tweak objects.
void Application::PostInit()
{
    glf::InputManager& input = *GetInputMgr();
    fileSystem = new (kApplicationSource, 3255, 1) FileSystemGlf;
    accelerometer = new (kApplicationSource, 3256, 1) AccelerometerGlf(input);
    touchScreen = new (kApplicationSource, 3257, 1) TouchScreenGlf(input);
    RegisterForUpdate(accelerometer);
    RegisterForUpdate(touchScreen);

    glitch::IDevice* device = glitch::createDeviceEx(this);
    device->videoDriver->setTextureCreationFlag(16, false);
    vox::FileSystemInterface::GetInstance();
    vox::FileSystemInterface::m_IOFunc.open = openWrapper;
    vox::FileSystemInterface::m_IOFunc.close = closeWrapper;
    vox::FileSystemInterface::m_IOFunc.read = readWrapper;
    vox::FileSystemInterface::m_IOFunc.seek = seekWrapper;
    vox::FileSystemInterface::m_IOFunc.tell = tellWrapper;
    InitWin32(device);

    if (gUseRotatedScreen)
        GetVideoDriver()->setOrientation(static_cast<glitch::video::E_ORIENTATION>(3));
    else
        GetVideoDriver()->setOrientation(static_cast<glitch::video::E_ORIENTATION>(0));
    Menus::OptionGameSettings::SetOrientation(Menus::OptionGameSettings::GetOrientation());
    gUseTextureStreaming = true;
    GS3DStuff::setPerformanceType(GetRendererName());
    GS3DStuff::loadPerformanceProfile(performanceProfilePath);
    g_perfConfig = GS3DStuff::s_perfConfig;

    gGlobalTweaks = new (kApplicationSource, 3317, 1) GlobalTweaks;
    gPlayerDebugs = new (kApplicationSource, 3318, 1) PlayerDebugs;
    gNPCDebugs = new (kApplicationSource, 3319, 1) NPCDebugs;
    gOptimTweaks = new (kApplicationSource, 3320, 1) OptimTweaks;
    glitch::collada::CAnimationStreamingManager* streaming = glitch::collada::CAnimationStreamingManager::Instance;
    streaming->memoryBudget = 0x60000;
    streaming->checkMemoryUsage();
    device->setResizable(true);
}

static inline bool canUseRenderTarget(const glitch::video::IVideoDriver* driver)
{
    return g_enableRenderTarget && (driver->flags & 1);
}

// The render target sizes selected by g_viewportConfigIdx, as width and height pairs.
static const int g_viewportConfig[] = {640, 480, 768, 512, 800, 600, 1024, 768, 800, 480};

// A deque iterator; a node holds 32 pointers.
template <class T>
struct DequeIterator {
    DequeIterator(const DequeIterator& other)
        : current(other.current), first(other.first), last(other.last), node(other.node) {}
    int operator-(const DequeIterator& other) const
    {
        return 32 * (node - other.node - 1) + (current - first) + (other.last - other.current);
    }

    T* current;  // +0
    T* first;    // +4
    T* last;     // +8
    T** node;    // +12
};

template <class T>
struct Deque {
    unsigned int size() const
    {
        const DequeIterator<T> begin = start;
        return finish - begin;
    }

    DequeIterator<T> start;   // +0
    DequeIterator<T> finish;  // +16
    T** map;
    unsigned int mapSize;
};
extern Deque<void*> gCollisionSegmentHandles;

// Prints a non-negative value with the digit frames of the HUD sprite. A negative x or y places the
// text 4 pixels from the left or top edge, zero centres it, and a positive one places it 4 pixels
// from the right or bottom edge.
template <class T>
void displayNumberWithHUDSprite(T value, int x, int y, const char* format)
{
    static const int frames[] = {66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76};
    char text[12];
    ASprite* sprite = CHudManager::s_hudManager->m_sprite;
    if (!sprite)
        return;
    T number = value < 0 ? 0 : value;
    if (format)
        sprintf(text, format, number);
    else
        sprintf(text, kIntegerFormat, number);

    // The screen size is fetched into the final position variables.
    int posX;
    int posY;
    Application::GetInstance()->GetScreenDimensions(posX, posY);

    if (y < 0)
        posY = 4;
    else if (y > 0) {
        int height = sprite->GetFrameHeight(frames[0]);
        posY = posY - 4 - height;
    } else
        posY = (posY - sprite->GetFrameHeight(frames[0])) / 2;

    int width = 0;
    for (int i = 0; text[i]; ++i) {
        int frame = (unsigned char)(text[i] - '0') <= 9 ? frames[(signed char)text[i] - '0'] : 76;
        width += sprite->GetFrameWidth(frame);
    }

    if (x < 0)
        posX = 4;
    else if (x > 0)
        posX = posX - 4 - width;
    else
        posX = (posX - width) / 2;

    for (int i = 0; text[i]; ++i) {
        int frame = (unsigned char)(text[i] - '0') <= 9 ? frames[(signed char)text[i] - '0'] : 76;
        sprite->PaintFrame(frame, posX, posY, 0);
        posX += sprite->GetFrameWidth(frame);
    }
}

// Draws one frame. While an interrupt is being loaded, the HUD, the menus and the copy of
// the render target to the screen are skipped.
void Application::_Draw()
{
    if (GSInterruptLoading::IsLoading) {
        unsigned int start = glitch::os::Timer::getMicroSeconds();
        if (!stateMachine->isDrawable())
            return;
        if (gSkipRender > 0) {
            --gSkipRender;
            return;
        }

        glitch::video::IVideoDriver* driver = device->videoDriver;
        glitch::scene::CSceneManager* sceneManager = device->sceneManager;
        driver->unknown104 = 0x60;
        driver->setClearColor(glitch::video::SColor(0, 0, 0, 255));
        if (g_enableViewportConfig && g_enableRenderTarget) {
            driver->pushRenderTarget(g_target);
            g_renderTargetWidth = g_viewportConfig[g_viewportConfigIdx * 2];
            g_renderTargetHeight = g_viewportConfig[g_viewportConfigIdx * 2 + 1];
            driver->setViewport(
                glitch::core::rect<int>(0, 0, g_renderTargetWidth, g_renderTargetHeight));
            g_sourceRect.UpperLeftCorner.X = 0;
            g_sourceRect.UpperLeftCorner.Y = 0;
            g_sourceRect.LowerRightCorner.X = g_renderTargetWidth - 1;
            g_sourceRect.LowerRightCorner.Y = g_renderTargetHeight - 1;
        }
        driver->beginScene();
        driver->clearBuffers(3);
        sceneManager->drawAll(-123456.0f, 0);
        if (drawAll) {
            sceneManager->slot15(0);
            if (g_sleepLittle)
                glf::Thread::Sleep(5);
        }
        ListIterator<IDrawable*> it = sceneDrawables.begin();
        while (sceneDrawables.end() != it) {
            (*it)->draw();
            ++it;
        }
        DebugConsole::getInstance()->draw();
        GS3DStuff::flushBufferedLines();
        driver->endScene();
        driver->flush(0);
        Present();
        int elapsed = glitch::os::Timer::getMicroSeconds() - start;
        gDrawTime += elapsed;
    } else {
        unsigned int start = glitch::os::Timer::getMicroSeconds();
        if (!stateMachine->isDrawable())
            return;
        if (gSkipRender > 0) {
            --gSkipRender;
            return;
        }

        glitch::video::IVideoDriver* driver = device->videoDriver;
        glitch::scene::CSceneManager* sceneManager = device->sceneManager;
        driver->unknown104 = 0x60;
        driver->setClearColor(glitch::video::SColor(0, 0, 0, 255));
        if (g_enableViewportConfig && g_enableRenderTarget) {
            driver->pushRenderTarget(g_target);
            g_renderTargetWidth = g_viewportConfig[g_viewportConfigIdx * 2];
            g_renderTargetHeight = g_viewportConfig[g_viewportConfigIdx * 2 + 1];
            driver->setViewport(
                glitch::core::rect<int>(0, 0, g_renderTargetWidth, g_renderTargetHeight));
            g_sourceRect.UpperLeftCorner.X = 0;
            g_sourceRect.UpperLeftCorner.Y = 0;
            g_sourceRect.LowerRightCorner.X = g_renderTargetWidth - 1;
            g_sourceRect.LowerRightCorner.Y = g_renderTargetHeight - 1;
        }
        driver->beginScene();
        driver->clearBuffers(3);
        sceneManager->drawAll(-123456.0f, 0);
        if (drawAll) {
            sceneManager->slot15(0);
            if (g_sleepLittle)
                glf::Thread::Sleep(5);
        }
        ListIterator<IDrawable*> it = sceneDrawables.begin();
        while (sceneDrawables.end() != it) {
            (*it)->draw();
            ++it;
        }
        DebugConsole::getInstance()->draw();
        GS3DStuff::flushBufferedLines();

        if (g_enableViewportConfig && g_enableRenderTarget) {
            driver->popRenderTarget();
            driver->setMaterial(g_material, g_material ? g_material->getTechnique() : 0xff, 0);
            static const glitch::video::SColor colors[4] = {
                glitch::video::SColor(255, 255, 255, 255), glitch::video::SColor(255, 255, 255, 255),
                glitch::video::SColor(255, 255, 255, 255), glitch::video::SColor(255, 255, 255, 255)};
            driver->clearBuffers(-1);
            driver->begin2D();
            bool enabled = driver->getTextureCreationFlag(0x100);
            driver->setTextureCreationFlag(0x100, false);
            driver->draw2DImage(g_colorDestRect, g_sourceRect, colors, 0);
            driver->setTextureCreationFlag(0x100, enabled);
            driver->end2D();
        }

        if (g_enableDraw2D) {
            ASprite::s_renderer->Begin();
            driver->begin2D();
            DebugConsole::getInstance()->draw2D();
            ListIterator<IDrawable*> hud = hudDrawables.begin();
            while (hud != hudDrawables.end()) {
                (*hud)->draw2D();
                ++hud;
            }
            stateMachine->draw();
            ScriptManager::getInstance()->draw();
            StoryManager::getInstance()->draw();
            if (gDebugSpriteFps) {
                int height = 0;
                Player* player = Player::s_player;
                if (player) {
                    LevelObject* vehicle = player->getVehicle();
                    LevelObject* object = player;
                    if (vehicle)
                        object = vehicle;
                    height = static_cast<int>(object->getPosition().Z);
                }
                displayNumberWithHUDSprite(gAvgUpdate, -1, -1, kFormatHundredths);
                displayNumberWithHUDSprite(gAvgUpdate + gAvgDraw, 0, -1, kFormatHundredths);
                displayNumberWithHUDSprite(gAvgDraw, 1, -1, kFormatHundredths);
                displayNumberWithHUDSprite(driver->getFPS(), -1, 1, kFormatTwoDigits);
                displayNumberWithHUDSprite(driver->getPrimitiveCountDrawn(0), 0, 1, kFormatFiveDigits);
                displayNumberWithHUDSprite(driver->getDrawCallCount(), 1, 1, kFormatTwoDigits);
                displayNumberWithHUDSprite<int>(gCollisionSegmentHandles.size(), -1, 0, kFormatThreeDigits);
                displayNumberWithHUDSprite(height, 1, 0, kFormatFourDigits);
            }
            ASprite::s_renderer->End();
            driver->end2D();
            MenuManager* menuManager = MenuManager::getInstance();
            menuManager->draw(StateMachine::getInstance());
            if (flag17a02) {
                driver->begin2D();
                MenuManager::getInstance()->drawLowMemory();
                driver->end2D();
            }
        }

        driver->endScene();
        driver->flush(0);
        Present();
        int elapsed = glitch::os::Timer::getMicroSeconds() - start;
        gDrawTime += elapsed;
    }
}

static unsigned int s_frameUpdateStart;
static float s_frameTotalUpdateTime;
static unsigned int s_frameUpdateCount;
static float s_frameUpdateTime;

// One frame after the intro movie: finishes a visit to the in-game portal, then updates
// input, the game and the frame statistics, and draws unless the state has changed.
void Application::UpdateAfterMovie()
{
    SoundManager* soundManager = SoundManager::getInstance();
    if (s_isInIGP) {
        if (paintIGP()) {
            s_isInIGP = false;
            s_isIGPFinishedRelease = releaseIGP();
            soundManager->resumeAllSounds();
            soundManager->playLowFpsMusic(13, true);
        }
        return;
    }

    if (!s_isIGPFinishedRelease)
        s_isIGPFinishedRelease = releaseIGP();
    if (gIsSuspended)
        return;
    if (isinGLLive()) {
        flag179e8 = true;
        return;
    }
    if (flag179e8) {
        soundManager->resumeAllSounds();
        soundManager->playLowFpsMusic(13, true);
        flag179e8 = false;
    }

    UpdateMemValues();
    if (gMainThreadSleepEveryFrame > 0)
        glf::Thread::Sleep(gMainThreadSleepEveryFrame);
    glf::App::Update();
    device->run();
    UpdateKeys();
    if (g_perfConfig != GS3DStuff::s_perfConfig) {
        GS3DStuff::s_perfConfig = g_perfConfig;
        GS3DStuff::loadPerformanceProfile(performanceProfilePath);
    }

    glitch::DeviceTimer* timer = device->timer;
    unsigned int now = timer->getTime();
    if (s_frameUpdateStart == 0)
        s_frameUpdateStart = now;
    GameState* state = stateMachine->getCurrentState();
    int dt = now - resumeTime;
    if (dt > 100)
        dt = 100;
    ++gTimerNumFrames;
    gTimer += dt;
    if (gTimer > 1000) {
        float frames = gTimerNumFrames;
        float time = gTimer;
        gAvgUpdate = gUpdateTime / frames / time;
        gAvgDraw = gDrawTime / frames / time;
        gUpdateTime = 0;
        gDrawTime = 0;
        gTimer = 0;
        gTimerNumFrames = 0;
    }
    _Update(dt);

    if (g_sleepTimer != 0) {
        g_sleepTimer += dt;
        if (g_sleepTimer > 4000)
            g_sleepTimer = 0;
    }
    if (state == stateMachine->getCurrentState()) {
        if (g_sleepTimer == 0)
            _Draw();
        if (gAddSleepTime)
            glf::Thread::Sleep(66);
    }

    resumeTime = now;
    s_frameTotalUpdateTime += timer->getTime() - now;
    ++s_frameUpdateCount;
    if (s_frameTotalUpdateTime >= 1500.0f) {
        s_frameUpdateTime = s_frameTotalUpdateTime / s_frameUpdateCount;
        s_frameUpdateCount = 0;
        s_frameUpdateStart = 0;
        s_frameTotalUpdateTime = 0.0f;
    }
    if (!s_isInIGP && !isinGLLive())
        setPromptOrientation(GS3DStuff::s_orientation == 3);
}

// Loads the language pack, the HUD, the scripts, the achievements, the story, the menus and
// the preferences, and creates the off-screen render target when it is enabled.
void Application::PostPostInit(glitch::IDevice*)
{
    int phoneLanguage = nativeDetectPhoneLang();
    char* text = new char[100];
    sprintf(text, kPhoneLanguageFormat, phoneLanguage);
    appDebugLog(logTag, text);
    delete text;
    stringManager->loadPack(phoneLanguage);
    stringManager->switchPack(phoneLanguage);
    CHudManager* hudManager = CHudManager::s_hudManager;
    hudManager->load();
    ScriptManager::getInstance()->setup();
    RegisterForUpdate(reinterpret_cast<IUpdatable*>(EventManager::s_eventManager));
    RegisterForUpdate(reinterpret_cast<IUpdatable*>(hudManager));
    RegisterForDrawingInScene(stateMachine);
    resumeTime = device->timer->getTime();
    srand48(resumeTime);
    unknown179f0 = 60;
    AchievementManager* achievementManager = AchievementManager::s_achievementManager;
    achievementManager->load(kAchievementsPath);
    achievementManager->init();
    FileManager::Init();
    ScriptManager::getInstance()->loadChapterStartupScriptIDs();
    StoryManager::setup();
    MenuManager::getInstance()->setup();
    GetInstance()->startSoundThread();
    GetInstance()->stopSoundThread();
    Preferences preferences;
    if (!preferences.LoadAndApply(Preferences::GetDefaultFilename())) {
        if (gLang == 8)
            gLang = phoneLanguage;
        MenuManager::getInstance()->enableAsianFont(StringManager::isAsian(phoneLanguage));
        MenuManager::getInstance()->preloadGlyphs(true);
        SoundManager::getInstance()->setDefaultVolumes();
    }
    char version[16];
    sprintf(version, "%i.%i.%i\0", 3, 1, 6);
    sendInfoIGP(IGPGLLIVELanguageSwitch(GetInstance()->stringManager->language, false), version);

    glitch::video::IVideoDriver* driver = GetVideoDriver();
    if (canUseRenderTarget(driver)) {
        const glitch::video::ScreenTarget* screen = driver->targetsEnd[-1];
        const int height = screen->size.Height;
        const int width = screen->size.Width;
        glitch::video::Size2D size(1024, 1024);
        const bool mipmaps = (driver->features >> 4) & 1;
        driver->setTextureCreationFlag(16, false);
        glitch::video::STextureDesc desc;
        desc.format = 5;
        desc.size = size;
        g_colorTex = driver->textureManager->addTexture(kColorTargetName, desc, true);
        g_depthBuffer = driver->createRenderBuffer(size, 32);
        driver->setTextureCreationFlag(16, mipmaps);
        g_target = driver->createRenderTarget();
        glitch::video::IRenderTarget* target = g_target.get();
        target->setTarget(0, g_colorTex, 0, 0);
        target->setTarget(1, g_depthBuffer);
        g_colorDestRect = glitch::core::rect<int>(0, 0, width, height);
        g_depthDestRect = glitch::core::rect<int>(0, height - 1, width, height);
        g_sourceRect.UpperLeftCorner.X = 0;
        g_sourceRect.UpperLeftCorner.Y = 0;
        g_sourceRect.LowerRightCorner.X = size.Width;
        g_sourceRect.LowerRightCorner.Y = size.Height;
        g_material = driver->materialManager->createMaterialInstance(
            static_cast<glitch::video::E_MATERIAL_TYPE>(6));
        glitch::video::CMaterial* material = g_material.get();
        material->setParameter(
            material->renderer->getParameterID(static_cast<glitch::video::E_SHADER_PARAMETER_TYPE>(2), 0),
            0, g_colorTex);
    }
}

// One frame of the first-frame and reload state handling.
void Application::Update()
{
    if (!gIsVoxLoaded)
        gIsVoxLoaded = true;

    if (gReload) {
        GetInstance()->stateMachine->switchState<GSLoading>();
        CHudManager::s_hudManager->disable();
        gReload = false;
        s_isInIGP = false;
        return;
    }

    if (gFirstFrame) {
        PostInit();
        gFirstFrame = false;
    }
    UpdateAfterMovie();
}

// ---------------------------------------------------------------------------
// Initialised data of this file, in retail .data order. This file is compiled without -fdata-sections
// (see the top); the macro puts each variable in GCC's default per-object section all the same, so that
// it links at its own address.
#define OWN_DATA_SECTION(mangled) __attribute__((section(".data." #mangled)))

OWN_DATA_SECTION(g_useDebugger) bool g_useDebugger = true;
OWN_DATA_SECTION(g_useLightings) bool g_useLightings = true;
OWN_DATA_SECTION(g_collisionIterations) int g_collisionIterations = 15;
OWN_DATA_SECTION(g_createCollisions) bool g_createCollisions = true;
OWN_DATA_SECTION(g_noTextureStreaming) bool g_noTextureStreaming = true;
OWN_DATA_SECTION(g_enableDraw2D) bool g_enableDraw2D = true;
OWN_DATA_SECTION(g_viewportConfigIdx) int g_viewportConfigIdx = 4;
OWN_DATA_SECTION(gEnableAi) bool gEnableAi = true;
OWN_DATA_SECTION(gDisableGlitchProfilerScopes) bool gDisableGlitchProfilerScopes = true;
OWN_DATA_SECTION(_ZN11Application16s_isInLoadingAllE) bool Application::s_isInLoadingAll = true;
OWN_DATA_SECTION(_ZN11Application22s_isIGPFinishedReleaseE) bool Application::s_isIGPFinishedRelease = true;
OWN_DATA_SECTION(gDisplayLowRes) bool gDisplayLowRes = true;
OWN_DATA_SECTION(gDrawWaterNear) bool gDrawWaterNear = true;
OWN_DATA_SECTION(gDrawWaterFar) bool gDrawWaterFar = true;
OWN_DATA_SECTION(gDrawSkybox) bool gDrawSkybox = true;
OWN_DATA_SECTION(gTweakEnableShadow) bool gTweakEnableShadow = true;
OWN_DATA_SECTION(gDisplayHiRes) bool gDisplayHiRes = true;
OWN_DATA_SECTION(g_texLODBias) float g_texLODBias = -2.0f;
OWN_DATA_SECTION(gLang) int gLang = 8;
OWN_DATA_SECTION(g_printMem) bool g_printMem = true;
OWN_DATA_SECTION(g_perfConfig) int g_perfConfig = -1;
OWN_DATA_SECTION(g_tweakedPlayerHealth) int g_tweakedPlayerHealth = 100;
OWN_DATA_SECTION(g_drawSkyBoxTexture) bool g_drawSkyBoxTexture = true;
OWN_DATA_SECTION(g_drawSkyBoxSun) bool g_drawSkyBoxSun = true;
OWN_DATA_SECTION(g_drawSkyBoxMoon) bool g_drawSkyBoxMoon = true;
OWN_DATA_SECTION(gMaxDynamicBatchSegmentSize) int gMaxDynamicBatchSegmentSize = 96;
OWN_DATA_SECTION(gFirstFrame) bool gFirstFrame = true;
OWN_DATA_SECTION(g_batchFileName) char* g_batchFileName = const_cast<char*>(kBatchFileName);
OWN_DATA_SECTION(g_loadBdaeFileName) char* g_loadBdaeFileName = const_cast<char*>(kLoadBdaeFileName);

// Zero-initialised data of this file, in retail .bss order. Types of variables that no function here uses
// are taken from their size.

bool g_useProfilerScope;
bool g_isInterruptPause;
bool g_sleepLittle;
bool g_enableViewportConfig;
bool g_enableRenderTarget;
bool g_finishSolid;
int g_renderTargetWidth;
int g_renderTargetHeight;
bool gUseRotatedScreen;
bool gAddSleepTime;
bool gIsSuspended;
Application* gApplication;
bool gIsHighRes;
bool Application::s_isInIGP;
bool Application::s_isInIGMFirst;
int Application::g_sleepTimer;
bool Application::s_inInterrupt;
void* g_rt;
int gMainThreadSleepEveryFrame;
bool gDebugSpriteFps;
bool gUseDraw2dOptim;
bool gTweakEnableRetroEffect;
TextureVector g_textures;
bool g_printFps;
int g_perfConfigLowResFar;
int g_perfConfigHightResFar;
bool g_tweakPlayerHealth;
bool g_saveBatch;
bool g_loadBatch;
bool g_drawEnvMap;
bool gPrintPlayingSounds;
bool gDebugSpawn;
OptimTweaks* gOptimTweaks;
GlobalTweaks* gGlobalTweaks;
PlayerDebugs* gPlayerDebugs;
NPCDebugs* gNPCDebugs;
int gTimer;
int gTimerNumFrames;
int gUpdateTime;
int gDrawTime;
float gAvgUpdate;
float gAvgDraw;
boost::intrusive_ptr<glitch::video::IRenderTarget> g_target;
boost::intrusive_ptr<glitch::video::ITexture> g_colorTex;
boost::intrusive_ptr<glitch::video::IRenderBuffer> g_depthBuffer;
glitch::core::rect<int> g_colorDestRect;
glitch::core::rect<int> g_depthDestRect;
glitch::core::rect<int> g_sourceRect;
boost::intrusive_ptr<glitch::video::CMaterial> g_material;
boost::intrusive_ptr<glitch::video::CMaterial> g_blurMat;
boost::intrusive_ptr<glitch::video::CMaterialRenderer> g_blurMatRend;
int gSkipRender;
bool gAfterPostPostInit;
int gPostPostInitTimer;
bool gReload;
bool gIsVoxLoaded;
bool InGameMenuA;
int flashResid;
bool HandlingInterrupt;
int TotalInterruptCount;
bool gReloadMovie;
int prevOrientation;
