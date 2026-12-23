// Reconstructed from Miami retail assembly.
// GLResLoader JNI bridge: nativeInit caches the Java class and the static
// resource-loading method IDs.
// Retail's static names are C++-mangled (_ZL17mClassGLResLoader...), so the
// original was compiled as C++. The tools allow no -x flag, so this file is
// built as C; the .bss block is placed as one section and names don't matter.

typedef void* jobject;
typedef void* jclass;
typedef void* jmethodID;

struct JNINativeInterface;
typedef const struct JNINativeInterface* JNIEnv;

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

// Retail keeps one copy of this signature, in DebugConsole.cpp's .rodata
// (0x5c5f80); its own section lets it be placed there.
static const char stringToIntSignature[]
    __attribute__((section(".rodata._ZL20stringToIntSignature"))) = "(Ljava/lang/String;)I";

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLResLoader_nativeInit(JNIEnv* env, jclass clazz)
{
    mClassGLResLoader = (jclass)(*mEnv)->NewGlobalRef(mEnv, clazz);
    getResFullID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLResLoader, "getResourceFull",
                                              "(Ljava/lang/String;)[B");
    getResBytesID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLResLoader, "getResourceBytes",
                                               "(Ljava/lang/String;II)[B");
    getResLengthID = (*mEnv)->GetStaticMethodID(mEnv, mClassGLResLoader, "getResourceLength",
                                                stringToIntSignature);
}
