// Logs.cpp: one source for the retail translation unit Logs.cpp (STT_FILE #990), verified in
// got-tools per-TU mode (miami_tu_v1). It replaces the former unit logs-stubs.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/core/Logs.cpp:18. See src/game/world/WCH-LICENSE.txt.
// Logging is compiled out of the retail build.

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

class Logs {
public:
    static void error(const char*);
    static void warning(const char*);
    static void info(const char*);
    static void debug(const char*);
    static void trace(const char*, const char*);
    static void newPointer(void*, const char*, const char*, int);

    static bool s_newSession;
};

bool Logs::s_newSession = true;

void Logs::error(const char*) {}
void Logs::warning(const char*) {}
void Logs::info(const char*) {}
void Logs::debug(const char*) {}
void Logs::trace(const char*, const char*) {}
void Logs::newPointer(void*, const char*, const char*, int) {}
