// Reconstructed from Miami retail assembly.
// Small Android glue that forwards to the app layer. The JNI entry points that
// lived here moved to the Android_main.c TU unit.


extern "C" {

int nativeOpenGLive(int mode);

// JniGetSoundFielName and appInit are defined in Android_app.cpp (their
// retail TU).

}

int CreateGLLive(int mode)
{
    return nativeOpenGLive(mode);
}
