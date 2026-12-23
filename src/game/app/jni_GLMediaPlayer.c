// jni_GLMediaPlayer.c: one source for the retail translation unit jni_GLMediaPlayer.c
// (STT_FILE #17160), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// former GLMediaPlayerBridge.cpp unit and the three GLMediaPlayer JNI stubs from
// AndroidPlatformStubs.cpp. Reconstructed from Miami retail assembly. The JNI nativeInit
// entry point (0x3738d4), which caches the class and method IDs below, is not matched yet
// and is left out.
//
// Functions appear in retail address order except the four sound-loaded/unload helpers,
// which come first. GCC places the anchored .bss objects in order of first use, and retail
// lays them out in declaration order (nativeInit's order); with nativeInit absent, using
// isSoundLoadedID, isSoundLoadedBigID, unloadSoundID and unloadSoundBigID first restores it.
//
// GLMediaPlayer JNI bridge: native sound, movie and device queries that call
// static Java methods through the cached class and method IDs.

typedef void* jobject;
typedef void* jclass;
typedef void* jstring;
typedef void* jmethodID;
typedef int jint;

struct JNINativeInterface;
typedef const struct JNINativeInterface* JNIEnv;

struct JNINativeInterface {
    void* reserved0[23];
    void (*DeleteLocalRef)(JNIEnv* env, jobject object);                          // 23
    void* reserved24[129 - 24];
    jint (*CallStaticIntMethod)(JNIEnv* env, jclass clazz, jmethodID method, ...);  // 129
    void* reserved130[141 - 130];
    void (*CallStaticVoidMethod)(JNIEnv* env, jclass clazz, jmethodID method, ...); // 141
    void* reserved142[167 - 142];
    jstring (*NewStringUTF)(JNIEnv* env, const char* text);                       // 167
};

extern JNIEnv* mEnv;

// Cached by the GLMediaPlayer nativeInit entry point.
static jclass mClassGLMediaPlayer __attribute__((used));
static jmethodID isSoundLoadedID __attribute__((used));
static jmethodID isSoundLoadedBigID __attribute__((used));
static jmethodID unloadSoundID __attribute__((used));
static jmethodID unloadSoundBigID __attribute__((used));
static jmethodID loadSoundID __attribute__((used));
static jmethodID loadSoundBigID __attribute__((used));
static jmethodID playSoundID __attribute__((used));
static jmethodID playSoundBigID __attribute__((used));
static jmethodID getDeviceWidthID __attribute__((used));
static jmethodID pauseSoundID __attribute__((used));
static jmethodID pauseSoundBigID __attribute__((used));
static jmethodID resumeSoundID __attribute__((used));
static jmethodID resumeSoundBigID __attribute__((used));
static jmethodID stopSoundID __attribute__((used));
static jmethodID stopSoundBigID __attribute__((used));
static jmethodID setVolID __attribute__((used));
static jmethodID setVolumeBigID __attribute__((used));
static jmethodID resetSoundID __attribute__((used));
static jmethodID setPitchID __attribute__((used));
static jmethodID stopAllID __attribute__((used));
static jmethodID pauseAllID __attribute__((used));
static jmethodID resumeAllID __attribute__((used));
static jmethodID stopAllPoolID __attribute__((used));
static jmethodID stopAllBigID __attribute__((used));
static jmethodID destroySoundPoolID __attribute__((used));
static jmethodID initSoundPoolArrayID __attribute__((used));
static jmethodID loadMovie __attribute__((used));
static jmethodID isMediaPlaying __attribute__((used));
static jmethodID GetDeviceSoundType __attribute__((used));
static jmethodID setMusicGain __attribute__((used));
static jmethodID setSfxGain __attribute__((used));
static jmethodID setVfxGain __attribute__((used));
static jmethodID detectPhoneLangID __attribute__((used));
static jmethodID GetDeviceTypeID __attribute__((used));

int Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeGetTotalSounds(JNIEnv* env, jobject thiz)
{
    return 1736;
}

int Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeGetTotalSoundsOfSameInstance(JNIEnv* env, jobject thiz)
{
    return 1;
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeSetStopOnMusic(JNIEnv* env, jobject thiz)
{
}

int nativeIsSoundLoaded(int sound, int pool)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGLMediaPlayer, isSoundLoadedID, sound, pool);
}

int nativeIsSoundLoadedBig(int sound)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGLMediaPlayer, isSoundLoadedBigID, sound);
}

void nativeUnloadSound(int sound, int pool)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, unloadSoundID, sound, pool);
}

void nativeUnloadSoundBig(int sound)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, unloadSoundBigID, sound);
}

void nativeLoadSound(int sound, int pool)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, loadSoundID, sound, pool);
}

void nativeLoadSoundBig(int sound)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, loadSoundBigID, sound);
}

void nativePlaySound(int sound, int loop, float volume, float pitch)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, playSoundID, sound, loop, (double)volume, (double)pitch);
}

void nativePlaySoundBig(int sound, float volume, int loop)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, playSoundBigID, sound, (double)volume, loop);
}

int nativegetDeviceWidth(void)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGLMediaPlayer, getDeviceWidthID);
}

void nativePauseSound(int sound, int pool)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, pauseSoundID, sound, pool);
}

void nativePauseSoundBig(int sound)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, pauseSoundBigID, sound);
}

void nativeResumeSound(int sound, int pool)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, resumeSoundID, sound, pool);
}

void nativeResumeSoundBig(int sound)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, resumeSoundBigID, sound);
}

void nativeStopSound(int sound, int pool)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, stopSoundID, sound, pool);
}

void nativeStopSoundBig(int sound)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, stopSoundBigID, sound);
}

void nativeSetVolume(int sound, int channel, float volume)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, setVolID, sound, channel, (double)volume);
}

void nativeSetVolumeBig(int sound, float volume)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, setVolumeBigID, sound, (double)volume);
}

void nativeResetSound(int sound)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, resetSoundID, sound);
}

void nativeSetPitch(int sound, int channel, float pitch)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, setPitchID, sound, channel, (double)pitch);
}

void nativeStopAllSounds(void)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, stopAllID);
}

void nativePauseAllSounds(void)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, pauseAllID);
}

void nativeResumeAllSounds(void)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, resumeAllID);
}

void nativeStopAllSoundPool(int pool)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, stopAllPoolID, pool);
}

void nativeStopAllBigSound(int pool)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, stopAllBigID, pool);
}

void nativeDestroySoundPool(void)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, destroySoundPoolID);
}

void nativeInitSoundPoolArray(void)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, initSoundPoolArrayID);
}

int nativeLoadMovie(const char* name)
{
    jstring path = (*mEnv)->NewStringUTF(mEnv, name);
    int result = (*mEnv)->CallStaticIntMethod(mEnv, mClassGLMediaPlayer, loadMovie, path);
    (*mEnv)->DeleteLocalRef(mEnv, path);
    return result;
}

int nativeIsMediaPlaying(int sound)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGLMediaPlayer, isMediaPlaying, sound);
}

int nativeGetDeviceSoundType(void)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGLMediaPlayer, GetDeviceSoundType);
}

int nativeSetMusicGain(float gain)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGLMediaPlayer, setMusicGain, (double)gain);
}

int nativeSetSfxGain(float gain)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGLMediaPlayer, setSfxGain, (double)gain);
}

int nativeSetVfxGain(float gain)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGLMediaPlayer, setVfxGain, (double)gain);
}

int nativeDetectPhoneLang(void)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGLMediaPlayer, detectPhoneLangID);
}

int nativeGetDeviceType(void)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGLMediaPlayer, GetDeviceTypeID);
}
