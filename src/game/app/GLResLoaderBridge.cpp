// Reconstructed from Miami retail assembly.
// GLResLoader JNI bridge: nativeInit caches the Java class and the static
// resource-loading method IDs.

typedef void* jobject;
typedef void* jclass;
typedef void* jmethodID;

struct JNINativeInterface;
typedef const JNINativeInterface* JNIEnv;

struct JNINativeInterface {
    void* reserved0[21];
    jobject (*NewGlobalRef)(JNIEnv* env, jobject object);                         // 21
    void* reserved22[113 - 22];
    jmethodID (*GetStaticMethodID)(JNIEnv* env, jclass clazz, const char* name,
                                   const char* signature);                          // 113
};

extern JNIEnv* mEnv;

static jclass mClassGLResLoader __attribute__((used));
static jmethodID getResFullID __attribute__((used));
static jmethodID getResBytesID __attribute__((used));
static jmethodID getResLengthID __attribute__((used));

// Shared with the GLMediaPlayer string pool in retail.
static const char stringToIntSignature[] = "(Ljava/lang/String;)I";

extern "C" void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLResLoader_nativeInit(JNIEnv* env, jclass clazz)
{
    mClassGLResLoader = (jclass)(*mEnv)->NewGlobalRef(mEnv, clazz);
    getResFullID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLResLoader, "getResourceFull",
                                              "(Ljava/lang/String;)[B");
    getResBytesID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLResLoader, "getResourceBytes",
                                               "(Ljava/lang/String;II)[B");
    getResLengthID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLResLoader, "getResourceLength",
                                                stringToIntSignature);
}
