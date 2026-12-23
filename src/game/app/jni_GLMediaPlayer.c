// jni_GLMediaPlayer.c: one source for the retail translation unit jni_GLMediaPlayer.c
// (STT_FILE #17160), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// former GLMediaPlayerBridge.cpp unit and the three GLMediaPlayer JNI stubs from
// AndroidPlatformStubs.cpp. Reconstructed from Miami retail assembly.
// Functions appear in retail address order. nativeInit comes first; GCC places the
// anchored .bss objects in order of first use, so it also gives them their retail order.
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
    void* reserved0[21];
    jobject (*NewGlobalRef)(JNIEnv* env, jobject object);                         // 21
    void* reserved22;
    void (*DeleteLocalRef)(JNIEnv* env, jobject object);                          // 23
    void* reserved24[113 - 24];
    jmethodID (*GetStaticMethodID)(JNIEnv* env, jclass clazz, const char* name, const char* signature); // 113
    void* reserved114[129 - 114];
    jint (*CallStaticIntMethod)(JNIEnv* env, jclass clazz, jmethodID method, ...);  // 129
    void* reserved130[141 - 130];
    void (*CallStaticVoidMethod)(JNIEnv* env, jclass clazz, jmethodID method, ...); // 141
    void* reserved142[167 - 142];
    jstring (*NewStringUTF)(JNIEnv* env, const char* text);                       // 167
};

extern JNIEnv* mEnv;

// Cached by nativeInit.
static jclass mClassGLMediaPlayer;
static jmethodID isSoundLoadedID;
static jmethodID isSoundLoadedBigID;
static jmethodID unloadSoundID;
static jmethodID unloadSoundBigID;
static jmethodID loadSoundID;
static jmethodID loadSoundBigID;
static jmethodID playSoundID;
static jmethodID playSoundBigID;
static jmethodID getDeviceWidthID;
static jmethodID pauseSoundID;
static jmethodID pauseSoundBigID;
static jmethodID resumeSoundID;
static jmethodID resumeSoundBigID;
static jmethodID stopSoundID;
static jmethodID stopSoundBigID;
static jmethodID setVolID;
static jmethodID setVolumeBigID;
static jmethodID resetSoundID;
static jmethodID setPitchID;
static jmethodID stopAllID;
static jmethodID pauseAllID;
static jmethodID resumeAllID;
static jmethodID stopAllPoolID;
static jmethodID stopAllBigID;
static jmethodID destroySoundPoolID;
static jmethodID initSoundPoolArrayID;
static jmethodID loadMovie;
static jmethodID isMediaPlaying;
static jmethodID GetDeviceSoundType;
static jmethodID setMusicGain;
static jmethodID setSfxGain;
static jmethodID setVfxGain;
static jmethodID detectPhoneLangID;
static jmethodID GetDeviceTypeID;

// Method signatures that other files' string pools own in retail, as named arrays, each
// in the section -fdata-sections would give it, so that each can be placed on its own.
#define SHARED_SIGNATURE(name) static const char name[] __attribute__((section(".rodata." #name)))
SHARED_SIGNATURE(kIntToVoid) = "(I)V";
SHARED_SIGNATURE(kNoneToInt) = "()I";
SHARED_SIGNATURE(kNoneToVoid) = "()V";

// Caches the player class and its static method IDs.
void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit(JNIEnv* env, jclass clazz)
{
    mClassGLMediaPlayer = (*mEnv)->NewGlobalRef(mEnv, clazz);
    isSoundLoadedID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "isSoundLoaded", "(II)I");
    isSoundLoadedBigID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "isSoundLoadedBig", "(I)I");
    unloadSoundID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "unloadSound", "(II)V");
    unloadSoundBigID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "unloadSoundBig", kIntToVoid);
    loadSoundID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "loadSound", "(II)V");
    loadSoundBigID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "loadSoundBig", kIntToVoid);
    playSoundID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "playSound", "(IIFF)V");
    playSoundBigID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "playSoundBig", "(IFI)V");
    getDeviceWidthID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "getDeviceWidth", kNoneToInt);
    pauseSoundID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "pauseSound", "(II)V");
    pauseSoundBigID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "pauseSoundBig", kIntToVoid);
    resumeSoundID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "resumeSound", "(II)V");
    resumeSoundBigID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "resumeSoundBig", kIntToVoid);
    stopSoundID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "stopSound", "(II)V");
    stopSoundBigID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "stopSoundBig", kIntToVoid);
    setVolID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "setVolume", "(IIF)V");
    setVolumeBigID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "setVolumeBig", "(IF)V");
    resetSoundID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "resetSound", kIntToVoid);
    setPitchID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "setPitch", "(IIF)V");
    stopAllID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "stopAllSounds", kNoneToVoid);
    pauseAllID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "pauseAllSounds", kNoneToVoid);
    resumeAllID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "resumeAllSounds", kNoneToVoid);
    stopAllPoolID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "stopAllPool", kIntToVoid);
    stopAllBigID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "stopAllBig", kIntToVoid);
    destroySoundPoolID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "destroySoundPool", kNoneToVoid);
    initSoundPoolArrayID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "initSoundPoolArray", kNoneToVoid);
    loadMovie = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "loadMovie", "(Ljava/lang/String;)I");
    isMediaPlaying = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "isMediaPlaying", "(I)I");
    GetDeviceSoundType = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "GetDeviceSoundType", kNoneToInt);
    setMusicGain = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "setMusicGain", "(F)V");
    setSfxGain = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "setSfxGain", "(F)V");
    setVfxGain = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "setVfxGain", "(F)V");
    detectPhoneLangID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "detectPhoneLang", kNoneToInt);
    GetDeviceTypeID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLMediaPlayer, "GetDeviceType", kNoneToInt);
}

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

void nativeUnloadSound(int sound, int pool)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, unloadSoundID, sound, pool);
}

void nativeUnloadSoundBig(int sound)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGLMediaPlayer, unloadSoundBigID, sound);
}

int nativeIsSoundLoaded(int sound, int pool)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGLMediaPlayer, isSoundLoadedID, sound, pool);
}

int nativeIsSoundLoadedBig(int sound)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGLMediaPlayer, isSoundLoadedBigID, sound);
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
