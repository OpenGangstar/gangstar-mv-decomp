// Reconstructed from Miami retail assembly.
// Small JNI entry points of the Android bridge.

typedef void* jobject;
typedef void* jclass;
typedef void* jstring;
typedef int jint;

struct JNINativeInterface;
typedef const JNINativeInterface* JNIEnv;

struct JNINativeInterface {
    void* reserved[167];
    jstring (*NewStringUTF)(JNIEnv* env, const char* text);   // +668
};

extern JNIEnv* mEnv;
extern int width_screen;
extern int mTimeCallbackFinished;
extern int m_bOpenIGM;
extern int g_appAlive;
extern int m_bOGLLostContext;

extern "C" {
const char* JniGetSoundFielName(int sound);
void appInit();

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeGetJNIEnv(JNIEnv* env, jobject)
{
    mEnv = env;
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeSetPhone(JNIEnv*, jobject, jint width,
                                                                        jint)
{
    width_screen = width;
}

jint Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeCanInterrupt(JNIEnv*, jobject)
{
    return mTimeCallbackFinished;
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeOpenIGM(JNIEnv*, jobject)
{
    m_bOpenIGM = 1;
}

jstring Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeGetSoundFileName(JNIEnv*, jobject,
                                                                                        jint sound)
{
    return (*mEnv)->NewStringUTF(mEnv, JniGetSoundFielName(sound));
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeInit(JNIEnv*, jobject, jint lost)
{
    if (g_appAlive) {
        m_bOGLLostContext = lost;
    } else {
        appInit();
        g_appAlive = 1;
    }
}
}
