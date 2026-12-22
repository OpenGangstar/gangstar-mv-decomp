// Reconstructed from Miami retail assembly.
// Gangster2.nativeAccelerometer: store the raw sample, forward a scaled copy
// to glf and switch the screen orientation on strong tilts.

typedef void JNIEnv;
typedef void* jobject;

namespace glf {
enum Event {};
}

extern float mAccelerometerX;
extern float mAccelerometerY;
extern float mAccelerometerZ;

void AndroidAddAccEvent(float x, float y, float z);
void SetOrientation(glf::Event event);

extern "C" void Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer(
    JNIEnv* env, jobject object, float x, float y, float z)
{
    mAccelerometerX = x / -10.0f;
    mAccelerometerY = y / -10.0f;
    mAccelerometerZ = z / 10.0f - 1.5f;
    AndroidAddAccEvent(x / -12.0f, y / -7.0f, z / -10.0f);

    if (x > 6.0f)
        SetOrientation((glf::Event)3);
    else if (x < -6.0f)
        SetOrientation((glf::Event)4);
}
