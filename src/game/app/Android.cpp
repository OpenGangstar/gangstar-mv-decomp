// Android.cpp: one source for the retail translation unit Android.cpp (STT_FILE #15773),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It holds ExecCommand, moved from
// AndroidPlatformStubs.cpp. Reconstructed from Miami retail assembly: the Android build
// leaves command execution as a constant stub.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

int ExecCommand(const char*)
{
    return -1;
}
