/* Android_main.c: one source for the retail translation unit Android_main.c (STT_FILE #17066),
 * verified in got-tools per-TU mode (miami_tu_v1). It merges the former units
 * jni-native-stubs and gl-surface-view-touch and the Android_main.c part of
 * android-jni-forwarders.
 *
 * Reconstructed from Miami retail assembly: the JNI entry points and small Android glue
 * that forward to the app layer. GameGLSurfaceView.nativeOnTouch timestamps a touch and
 * forwards it to appOnTouch; its 256-byte buffer brings in the stack protector. */

typedef void* jobject;
typedef void* jstring;
typedef int jint;
typedef long long jlong;

struct JNINativeInterface {
    void* reserved[167];
    jstring (*NewStringUTF)(const struct JNINativeInterface** env, const char* text); /* +668 */
};
typedef const struct JNINativeInterface* JNIEnv;

struct timeval {
    long tv_sec;
    long tv_usec;
};

int gettimeofday(struct timeval* time, void* zone);
int sprintf(char* buffer, const char* format, ...);
void appOnTouch(int action, int x, int y, int time, int count, int a, int b, int id);

void appDestroy(void);
void appUpdate(void);
void appKeyPressed(int key);
void appKeyReleased(int key);
void appTrackBall(int direction);
void appPause(int unknown0, int unknown1);
void appResume(int unknown0, int unknown1);
const char* JniGetSoundFielName(int sound);
void appInit(void);
int __android_log_write(int priority, const char* tag, const char* text);

extern JNIEnv* mEnv;
extern int width_screen;
extern int mTimeCallbackFinished;
extern int m_bOpenIGM;
extern int g_appAlive;
extern int m_bOGLLostContext;

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeGetJNIEnv(JNIEnv* env, jobject object)
{
    mEnv = env;
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeSetPhone(JNIEnv* env, jobject object,
                                                                        jint width, jint height)
{
    width_screen = width;
}

jint Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeCanInterrupt(JNIEnv* env, jobject object)
{
    return mTimeCallbackFinished;
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeOpenIGM(JNIEnv* env, jobject object)
{
    m_bOpenIGM = 1;
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeKeyUp(JNIEnv* env, jobject object, int key)
{
    appKeyReleased(key);
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeonTrackballEvent(JNIEnv* env, jobject object,
                                                                                int direction)
{
    appTrackBall(direction);
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeKeyDown(JNIEnv* env, jobject object, int key)
{
    appKeyPressed(key);
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameGLSurfaceView_nativeOnTouch(
    JNIEnv* env, jobject object, jint action, jint x, jint y, jlong id, jint a, jint b)
{
    struct timeval now;
    int time;
    char text[256];

    gettimeofday(&now, 0);
    time = now.tv_sec * 1000 + now.tv_usec / 1000;
    sprintf(text,
            "GameGLSurfaceView_nativeOnTouchGameGLSurfaceView_nativeOnTouchGameGLSurfaceView_nativeOnToucht"
            "------------:%d",
            time);
    appOnTouch(action, x, y, time, 1, a, b, id);
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeResume(JNIEnv* env, jobject object,
                                                                      int unknown0, int unknown1)
{
    appResume(unknown0, unknown1);
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativePause(JNIEnv* env, jobject object,
                                                                     int unknown0, int unknown1)
{
    appPause(unknown0, unknown1);
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeDone(JNIEnv* env, jobject object)
{
    appDestroy();
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeRender(JNIEnv* env, jobject object)
{
    appUpdate();
}

jstring Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeGetSoundFileName(JNIEnv* env, jobject object,
                                                                                        jint sound)
{
    return (*mEnv)->NewStringUTF(mEnv, JniGetSoundFielName(sound));
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeInit(JNIEnv* env, jobject object, jint lost)
{
    if (g_appAlive) {
        m_bOGLLostContext = lost;
    } else {
        appInit();
        g_appAlive = 1;
    }
}

void appDebugLog(const char* tag, const char* message)
{
    __android_log_write(4, tag, message);
}
