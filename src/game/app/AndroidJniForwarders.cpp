// Reconstructed from Miami retail assembly.
// JNI entry points and small Android glue that forward to the app layer.

typedef struct JNIEnv JNIEnv;
typedef void* jobject;

const char* AndroidGetSoundFielName(int index);
void Androidmain();

extern "C" {

void appDestroy();
void appUpdate();
void appKeyPressed(int key);
void appKeyReleased(int key);
void appTrackBall(int direction);
void appPause(int unknown0, int unknown1);
void appResume(int unknown0, int unknown1);
void InitGL();
int nativeOpenGLive(int mode);

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeDone(JNIEnv*, jobject)
{
    appDestroy();
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeRender(JNIEnv*, jobject)
{
    appUpdate();
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeKeyDown(JNIEnv*, jobject, int key)
{
    appKeyPressed(key);
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeKeyUp(JNIEnv*, jobject, int key)
{
    appKeyReleased(key);
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeonTrackballEvent(JNIEnv*, jobject, int direction)
{
    appTrackBall(direction);
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativePause(JNIEnv*, jobject, int unknown0, int unknown1)
{
    appPause(unknown0, unknown1);
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeResume(JNIEnv*, jobject, int unknown0, int unknown1)
{
    appResume(unknown0, unknown1);
}

const char* JniGetSoundFielName(int index)
{
    return AndroidGetSoundFielName(index);
}

void appInit()
{
    InitGL();
    Androidmain();
}

}

int CreateGLLive(int mode)
{
    return nativeOpenGLive(mode);
}
