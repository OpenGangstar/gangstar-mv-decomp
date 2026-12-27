/* Android_main.c: one source for the retail translation unit Android_main.c (STT_FILE #17066),
 * verified in got-tools per-TU mode (miami_tu_v1). It merges the former units
 * jni-native-stubs and gl-surface-view-touch and the Android_main.c part of
 * android-jni-forwarders.
 *
 * Each native* and VZPurchase_* callback calls a cached static Java method of the Gangster2
 * activity. The jclass/jmethodID cache is a block of file statics in .bss (retail 0xaab9e8,
 * 84 bytes) that Gangster2.nativeInit fills; it comes first so that GCC lays out the block and
 * the method-name strings in the order it uses them. The window size is a second pair of
 * file statics, initialized in .data (retail 0x67c758).
 *
 * Reconstructed from Miami retail assembly: the JNI entry points and small Android glue
 * that forward to the app layer. GameGLSurfaceView.nativeOnTouch timestamps a touch and
 * forwards it to appOnTouch; its 256-byte buffer brings in the stack protector. */

typedef void* jobject;
typedef jobject jclass;
typedef jobject jstring;
typedef jobject jbyteArray;
typedef void* jmethodID;
typedef int jint;
typedef jint jsize;
typedef signed char jbyte;
typedef unsigned char jboolean;
typedef long long jlong;

struct JNINativeInterface;
typedef const struct JNINativeInterface* JNIEnv;

struct JNINativeInterface {
    void* reserved0[21];
    jobject (*NewGlobalRef)(JNIEnv*, jobject); /* 21 */
    void* reserved1[1];
    void (*DeleteLocalRef)(JNIEnv*, jobject); /* 23 */
    void* reserved2[89];
    jmethodID (*GetStaticMethodID)(JNIEnv*, jclass, const char*, const char*); /* 113 */
    jobject (*CallStaticObjectMethod)(JNIEnv*, jclass, jmethodID, ...); /* 114 */
    void* reserved3[14];
    jint (*CallStaticIntMethod)(JNIEnv*, jclass, jmethodID, ...); /* 129 */
    void* reserved4[11];
    void (*CallStaticVoidMethod)(JNIEnv*, jclass, jmethodID, ...); /* 141 */
    void* reserved5[25];
    jstring (*NewStringUTF)(JNIEnv*, const char*); /* 167 */
    void* reserved6[1];
    const char* (*GetStringUTFChars)(JNIEnv*, jstring, jboolean*); /* 169 */
    void* reserved6b[1];
    jsize (*GetArrayLength)(JNIEnv*, jbyteArray); /* 171 */
    void* reserved7[28];
    void (*GetByteArrayRegion)(JNIEnv*, jbyteArray, jsize, jsize, jbyte*); /* 200 */
};

struct timeval {
    long tv_sec;
    long tv_usec;
};

void* malloc(unsigned int size);
char* strdup(const char* string);
int gettimeofday(struct timeval* time, void* zone);
int sprintf(char* buffer, const char* format, ...);
void appOnTouch(int action, int x, int y, int time, int count, int a, int b, int id);

void get_info(char* device, char* firmware, char* language, char* version);

void appDestroy(void);
void appUpdate(void);
void appKeyPressed(int key);
void appKeyReleased(int key);
void appTrackBall(int direction);
void appPause(int unknown0, int unknown1);
void appResume(int unknown0, int unknown1);
const char* JniGetSoundFielName(int sound);
void appInit(void);
int nativegetDeviceWidth(void);
void glViewport(int x, int y, int width, int height);
int __android_log_write(int priority, const char* tag, const char* text);

extern int mTimeCallbackFinished;
extern int m_bOpenIGM;
extern int m_bOGLLostContext;

static int s_windowWidth = 480;
static int s_windowHeight = 854;

/* Keeps an initialised global in GCC's default per-object section, so that it links at its own address. */
#define OWN_DATA_SECTION(symbol) __attribute__((section(".data." symbol)))
OWN_DATA_SECTION("width_screen") int width_screen = -1;
OWN_DATA_SECTION("mIsDemo") jboolean mIsDemo = 1; /* no function uses it, type inferred */

int g_appAlive = 0;
JNIEnv* mEnv = 0;
static jclass mClassGangster2;
static jmethodID mMethodSendAppToBackground;
static jmethodID mMethodOpenGLive;
static jmethodID mMethodNotifyTrophy;
static jmethodID mMethodExit;
static jmethodID mMethodIsWifiAlive;
static jmethodID mMethodOpenBrowser;
static jmethodID mMethodUnlockDemo;
static jmethodID mMethodLockDemo;
static jmethodID mMethodDisableLaunchGame;
static jmethodID mMethodIncreaseLaunchTimes;
static jmethodID mMethodVZIsInProgress;
static jmethodID mMethodVZIsErrorOcurred;
static jmethodID mMethodVZRequestLogin;
static jmethodID mMethodVZRequestPurchaseGame;
static jmethodID mMethodVZGetGamePrice;
static jmethodID mMethodVZGetGameName;
static jmethodID mMethodVZGetLastServerMsg;
static jmethodID mMethodVZInitMobileNetwork;
static jmethodID mMethodVZIsMobileNetworkReady;
static jmethodID mMethodVZRestoreNetworkState;

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit(JNIEnv* env, jclass clazz)
{
    mClassGangster2 = (jclass)(*mEnv)->NewGlobalRef(mEnv, clazz);
    mMethodSendAppToBackground = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "sendAppToBackground", "()V");
    mMethodOpenGLive = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "OpenGLive", "(I)V");
    mMethodNotifyTrophy = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "NotifyTrophy", "(I)V");
    mMethodExit = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "Exit", "()V");
    mMethodIsWifiAlive = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "isWifiAlive", "()I");
    mMethodOpenBrowser = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "openBrowser", "(Ljava/lang/String;)V");
    mMethodUnlockDemo = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "unlockDemo", "()I");
    mMethodLockDemo = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "lockDemo", "()V");
    mMethodDisableLaunchGame = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "DisableLaunchGame", "()I");
    mMethodIncreaseLaunchTimes = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "IncreaseLaunchTimes", "()V");
    mMethodVZIsInProgress = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "VZIsInProgress", "()I");
    mMethodVZIsErrorOcurred = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "VZIsErrorOcurred", "()I");
    mMethodVZRequestLogin = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "VZRequestLogin", "()V");
    mMethodVZRequestPurchaseGame = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "VZRequestPurchaseGame", "()V");
    mMethodVZGetGamePrice = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "VZGetGamePrice", "()[B");
    mMethodVZGetGameName = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "VZGetGameName", "()[B");
    mMethodVZGetLastServerMsg = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "VZGetLastServerMsg", "()[B");
    mMethodVZInitMobileNetwork = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "VZInitMobileNetwork", "()V");
    mMethodVZIsMobileNetworkReady = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "VZIsMobileNetworkReady", "()I");
    mMethodVZRestoreNetworkState = (*mEnv)->GetStaticMethodID(mEnv, mClassGangster2, "VZRestoreNetworkState", "()V");
}

void nativeSendAppBackground(void)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGangster2, mMethodSendAppToBackground);
}

void nativeOpenGLive(int screen)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGangster2, mMethodOpenGLive, screen);
}

void NotifyTrophy(int trophy)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGangster2, mMethodNotifyTrophy, trophy);
}

int nativeIsWifiAlive(void)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGangster2, mMethodIsWifiAlive);
}

void nativeOpenBrowser(const char* url)
{
    jstring text = (*mEnv)->NewStringUTF(mEnv, url);
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGangster2, mMethodOpenBrowser, text);
    (*mEnv)->DeleteLocalRef(mEnv, text);
}

int nativeUnlockDemo(void)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGangster2, mMethodUnlockDemo);
}

void nativeLockDemo(void)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGangster2, mMethodLockDemo);
}

int nativeDisableLaunchGame(void)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGangster2, mMethodDisableLaunchGame);
}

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

void nativeIncreaseLaunchTimes(void)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGangster2, mMethodIncreaseLaunchTimes);
}

void VZPurchase_requestLogin(void)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGangster2, mMethodVZRequestLogin);
}

void VZPurchase_requestPurchaseGame(void)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGangster2, mMethodVZRequestPurchaseGame);
}

void VZPurchase_InitMobileNetwork(void)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGangster2, mMethodVZInitMobileNetwork);
}

void VZPurchase_RestoreNetworkState(void)
{
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGangster2, mMethodVZRestoreNetworkState);
}

signed char VZPurchase_IsMobileNetworkReady(void)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGangster2, mMethodVZIsMobileNetworkReady);
}

signed char VZPurchase_isErrorOcurred(void)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGangster2, mMethodVZIsErrorOcurred);
}

signed char VZPurchase_isInProgress(void)
{
    return (*mEnv)->CallStaticIntMethod(mEnv, mClassGangster2, mMethodVZIsInProgress);
}

char* VZPurchase_getLastServerMsg(void)
{
    jbyteArray bytes = (jbyteArray)(*mEnv)->CallStaticObjectMethod(mEnv, mClassGangster2, mMethodVZGetLastServerMsg);
    jsize length = (*mEnv)->GetArrayLength(mEnv, bytes);
    char* text = (char*)malloc(length + 1);
    (*mEnv)->GetByteArrayRegion(mEnv, bytes, 0, length, (jbyte*)text);
    text[length] = 0;
    (*mEnv)->DeleteLocalRef(mEnv, bytes);
    return text;
}

char* VZPurchase_getGameName(void)
{
    jbyteArray bytes = (jbyteArray)(*mEnv)->CallStaticObjectMethod(mEnv, mClassGangster2, mMethodVZGetGameName);
    jsize length = (*mEnv)->GetArrayLength(mEnv, bytes);
    char* text = (char*)malloc(length + 1);
    (*mEnv)->GetByteArrayRegion(mEnv, bytes, 0, length, (jbyte*)text);
    text[length] = 0;
    (*mEnv)->DeleteLocalRef(mEnv, bytes);
    return text;
}

char* VZPurchase_getGamePrice(void)
{
    jbyteArray bytes = (jbyteArray)(*mEnv)->CallStaticObjectMethod(mEnv, mClassGangster2, mMethodVZGetGamePrice);
    jsize length = (*mEnv)->GetArrayLength(mEnv, bytes);
    char* text = (char*)malloc(length + 1);
    (*mEnv)->GetByteArrayRegion(mEnv, bytes, 0, length, (jbyte*)text);
    text[length] = 0;
    (*mEnv)->DeleteLocalRef(mEnv, bytes);
    return text;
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

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeResize(JNIEnv* env, jobject object,
                                                                          jint width, jint height)
{
    s_windowWidth = width;
    s_windowHeight = height;
    glViewport(0, 0, nativegetDeviceWidth(), 480);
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

void nativeExit(void)
{
    appDebugLog("Gangstar2", "Native Exit Triggered");
    (*mEnv)->CallStaticVoidMethod(mEnv, mClassGangster2, mMethodExit);
}

/* Out of retail address order: GCC expands callers of external functions last to first, and
 * retail pools this string before nativeExit's two. */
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

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeGetInfo(
    JNIEnv* env, jobject object, jstring device, jstring firmware, jstring language, jstring version)
{
    char* deviceText = strdup((*env)->GetStringUTFChars(env, device, 0));
    char* firmwareText = strdup((*env)->GetStringUTFChars(env, firmware, 0));
    char* languageText = strdup((*env)->GetStringUTFChars(env, language, 0));
    char* versionText = strdup((*env)->GetStringUTFChars(env, version, 0));
    get_info(deviceText, firmwareText, languageText, versionText);
}
