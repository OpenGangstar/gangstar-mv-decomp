// Reconstructed from Miami retail assembly.
// GameGLSurfaceView.nativeOnTouch timestamps a touch and forwards it to
// appOnTouch.

typedef void JNIEnv;
typedef void* jobject;
typedef int jint;
typedef long long jlong;

struct timeval {
    long tv_sec;
    long tv_usec;
};

extern "C" {
int gettimeofday(struct timeval* time, void* zone);
int sprintf(char* buffer, const char* format, ...);
void appOnTouch(int action, int x, int y, int time, int count, int a, int b, int id);
}

extern "C" void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameGLSurfaceView_nativeOnTouch(
    JNIEnv* env, jobject object, jint action, jint x, jint y, jlong id, jint a, jint b)
{
    struct timeval now;
    gettimeofday(&now, 0);
    int time = now.tv_sec * 1000 + now.tv_usec / 1000;

    char text[256];
    sprintf(text,
            "GameGLSurfaceView_nativeOnTouchGameGLSurfaceView_nativeOnTouchGameGLSurfaceView_nativeOnToucht"
            "------------:%d",
            time);
    appOnTouch(action, x, y, time, 1, a, b, id);
}
