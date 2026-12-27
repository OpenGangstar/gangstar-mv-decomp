// Android_app.cpp: one source for the retail translation unit Android_app.cpp
// (STT_FILE #17039), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (AppCallbackFlags.cpp, AppKeyPressed.cpp, AppUpdate.cpp,
// AndroidAccelerometerBridge.cpp, and appTrackBall, JniGetSoundFielName and appInit
// from AndroidPlatformStubs.cpp and AndroidJniForwarders.cpp) and pool work
// (InitGL, from AndroidPlatformGLInfo.cpp) into one file. Functions appear in retail
// address order. Not defined here yet: appPause.
//
// Reconstructed from Miami retail assembly. The app callbacks set the global flags
// read by the main loop, forward key, touch and accelerometer input, and set the
// initial OpenGL ES state.

typedef unsigned int GLenum;
typedef unsigned int GLbitfield;
typedef unsigned char GLboolean;
typedef float GLclampf;

typedef void JNIEnv;
typedef void* jobject;

namespace glf {
enum Event {};
}

// Keeps an initialised global in GCC's default per-object section, so that it links at its own address.
#define OWN_DATA_SECTION(symbol) __attribute__((section(".data." symbol)))

OWN_DATA_SECTION("g_bIntroVideoPlaying") bool g_bIntroVideoPlaying = true;
OWN_DATA_SECTION("g_SuspendMainLoop") bool g_SuspendMainLoop = true;
OWN_DATA_SECTION("g_InterruptState") int g_InterruptState = -1; // no function uses it

int m_bOpenIGM;
int m_bOGLLostContext;
int m_bGamePause; // no function uses it, type inferred
// No function uses the paths, the touch position or the two flags near them.
char g_appPath[1024];
char g_fullPath[1024];
char g_savePath[255];
bool g_toOpenIGM;
int g_xcoord; // type inferred
int g_ycoord; // type inferred
bool ExitInitialised;
bool g_recvSysTouchEvent;
int m_timerForResume;
int mTimeCallbackFinished;
bool mouseLButtHeld; // no function uses it
float mAccelerometerX;
float mAccelerometerY;
float mAccelerometerZ;
int ResumeCount;
bool KepPressed;

extern bool isInIgp;
extern bool gUseSounds;

void AndroidAddTouchEvent(int action, int x, int y, int id, int count);
void IGPAddTouchEvent(int action, int x, int y, int id, int count);
void DeviceKeyPress(int key);
const char* AndroidGetSoundFielName(int index);
void AndroidAddAccEvent(float x, float y, float z);
void SetOrientation(glf::Event event);
void AndroidUpdate();
void IGPupdate();
void Androidmain();

extern bool m_bPauseApp;
void ResumeFromInt();
void PauseDueInt();
void IGP_End();
void OnInternalInterrupt(bool internal);

// Log tags. Retail keeps both in the string pools of other files.
static const char logTag[] __attribute__((section(".rodata._ZL6logTag"))) = "GameLoft";
static const char internalLogTag[] __attribute__((section(".rodata._ZL14internalLogTag"))) = "Gameloft";

// The strings of appResume lie in the pool range of DebugConsole.cpp, before those of appPause.
static const char resumeMessage[]
    __attribute__((section(".rodata._ZL13resumeMessage"))) = "appResume";
static const char resumeFromInterruptMessage[]
    __attribute__((section(".rodata._ZL26resumeFromInterruptMessage"))) = "--- APPRESUME ---";
static const char internalResumeFormat[]
    __attribute__((section(".rodata._ZL20internalResumeFormat"))) = "appResume internal ResumeCount:%d";
// The strings of appPause.
static const char pauseMessage[]
    __attribute__((section(".rodata._ZL12pauseMessage"))) = "--- APPPAUSE ---";
static const char leaveIgpMessage[]
    __attribute__((section(".rodata._ZL15leaveIgpMessage"))) = "--- IGP onning ---";
static const char dangerMessage[]
    __attribute__((section(".rodata._ZL13dangerMessage"))) = "***************DANGER***************";

extern "C" {

int sprintf(char* buffer, const char* format, ...);
void appDebugLog(const char* tag, const char* format, ...);
int nativeGetDeviceSoundType();
void nativeExit();
void nativeLoadMovie(const char* name);

void glDisable(GLenum capability);
void glDepthMask(GLboolean flag);
void glDepthFunc(GLenum function);
void glClearDepthf(GLclampf depth);
void glClearColor(GLclampf red, GLclampf green, GLclampf blue, GLclampf alpha);
void glClear(GLbitfield mask);

enum {
    GL_LEQUAL = 0x0203,
    GL_DEPTH_TEST = 0x0b71,
    GL_BLEND = 0x0be2,
    GL_TEXTURE_2D = 0x0de1,
    GL_DEPTH_BUFFER_BIT = 0x0100,
    GL_COLOR_BUFFER_BIT = 0x4000
};

void appDestroy()
{
    ExitInitialised = true;
}

void appTrackBall(int)
{
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_MyVideoView_nativeSetOnVideoCompletion()
{
    g_bIntroVideoPlaying = false;
    g_SuspendMainLoop = false;
}

void appKeyReleased(int)
{
    KepPressed = false;
}

const char* JniGetSoundFielName(int index)
{
    return AndroidGetSoundFielName(index);
}

// Refreshes the sound switch and forwards the first key press.
void appKeyPressed(int key)
{
    if (nativeGetDeviceSoundType() == 0 || nativeGetDeviceSoundType() == 1)
        gUseSounds = false;
    else
        gUseSounds = true;
    if (!KepPressed)
        DeviceKeyPress(key);
    KepPressed = true;
}

// Java activity callback. Type 1 is a resume of the activity, type 2 one after an interrupt inside the game.
void appResume(int type, int count)
{
    appDebugLog(logTag, resumeMessage);
    if (nativeGetDeviceSoundType() == 0 || nativeGetDeviceSoundType() == 1)
        gUseSounds = false;
    else
        gUseSounds = true;

    if (count == 1 && type == 2) {
        if (ResumeCount > 0)
            OnInternalInterrupt(true);
    } else if (type == 1) {
        int resumes = ResumeCount;
        if (count > 1 || resumes > 0) {
            appDebugLog(logTag, resumeFromInterruptMessage);
            ResumeFromInt();
        }
        ResumeCount++;
        m_bPauseApp = false;
        m_timerForResume = 3;
    } else if (type == 2) {
        char* text = new char[100];
        sprintf(text, internalResumeFormat, ResumeCount);
        appDebugLog(internalLogTag, text);
        delete text;
        if (ResumeCount > 0)
            OnInternalInterrupt(false);
    }
}

// Inferred. The level is never written, so GCC removes the test in appPause() after the branches were
// estimated, and retail cannot show it.
static int s_pauseTraceLevel = 0;

// Java activity callback. Type 1 pauses the game and leaves the IGP screen, type 2 only logs.
void appPause(int type, int count)
{
    gUseSounds = true;
    switch (type) {
    case 1:
        if (count > 1 || ResumeCount > 0) {
            appDebugLog(logTag, pauseMessage);
            PauseDueInt();
            if (isInIgp) {
                IGP_End();
                appDebugLog(logTag, leaveIgpMessage);
                isInIgp = true;
            }
            m_bPauseApp = true;
        }
        break;
    case 2:
        appDebugLog(logTag, dangerMessage);
        break;
    case 0:  // Inferred case: only its share of the estimate is visible in retail.
        if (s_pauseTraceLevel > 0)
            appDebugLog(logTag, "appPause");
        break;
    }
}

void appOnTouch(int action, int x, int y, int, int count, int, int, int id)
{
    if (isInIgp)
        IGPAddTouchEvent(action, x, y, id, count);
    else
        AndroidAddTouchEvent(action, x, y, id, count);
}

// Stores the raw sample, forwards a scaled copy to glf and switches the screen
// orientation on strong tilts.
void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer(
    JNIEnv* env, jobject object, float x, float y, float z)
{
    mAccelerometerX = x / -10.0f;
    mAccelerometerY = y / -10.0f;
    mAccelerometerZ = z / 10.0f - 1.5f;
    AndroidAddAccEvent(x / -12.0f, y / -7.0f, z / -10.0f);

    if (x > 6.0f)
        SetOrientation((glf::Event)3);
    else if (x < -6.0f)
        SetOrientation((glf::Event)4);
}

// Per-frame entry from the Android renderer.
int appUpdate()
{
    if (ExitInitialised) {
        nativeExit();
        return 0;
    }
    if (g_SuspendMainLoop) {
        if (g_bIntroVideoPlaying) {
            nativeLoadMovie("intro.m4v");
            g_bIntroVideoPlaying = false;
        }
        if (isInIgp)
            IGPupdate();
    } else {
        AndroidUpdate();
    }
    return 1;
}

void InitGL()
{
    glDisable(GL_DEPTH_TEST);
    glDepthMask(1);
    glDepthFunc(GL_LEQUAL);
    glClearDepthf(1.0f);
    glClearColor(0.0f, 0.0f, 0.0f, 0.0f);
    glDisable(GL_BLEND);
    glDisable(GL_TEXTURE_2D);
    glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);
}

void appInit()
{
    InitGL();
    Androidmain();
}

}
