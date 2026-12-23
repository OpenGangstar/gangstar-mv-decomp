// thread.cpp: Miami translation unit (retail file symbol index 38254), verified in
// per-TU mode (miami_tu_v1). Reconstructed from Miami retail assembly.
// glf's checked placement new (iConfig.hpp, header inline, so weak in
// retail): it asserts that the requested size fits the buffer, once per
// process unless the assert handler returns 1 ("ignore"), then returns the
// buffer. The ignore flag is the function-local static isIgnoreAssert.
// The function is marked used so this unit emits it.

namespace glf {
int Assert(const char* file, int line, const char* expression, ...);
}

inline __attribute__((used)) void* operator new(unsigned int size, void* buffer, unsigned int maxSize)
{
    static bool isIgnoreAssert = false;
    if (!isIgnoreAssert && size > maxSize) {
        if (glf::Assert("..\\..\\..\\lib\\glf\\projects\\msvc/..\\..\\source/iConfig.hpp", 110, "s <= maxSize") == 1)
            isIgnoreAssert = true;
    }
    return buffer;
}
