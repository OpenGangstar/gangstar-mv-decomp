// Reconstructed from Miami retail assembly.
// Small Android glue that forwards to the app layer. The JNI entry points that
// lived here moved to the Android_main.c TU unit.

const char* AndroidGetSoundFielName(int index);
void Androidmain();

extern "C" {

void InitGL();
int nativeOpenGLive(int mode);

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
