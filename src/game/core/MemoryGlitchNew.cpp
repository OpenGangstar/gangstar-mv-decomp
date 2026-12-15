// Reconstructed from Miami retail assembly.
// Glitch placement-style operator new forms forward to GlitchAlloc.

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT, EMH_FORCE_32BIT = 0x7fffffff };
}
}

void* GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint, int tag, const char* file, int line);

void* operator new[](unsigned int size, int hint, int tag, const char* file, int line)
{
    return GlitchAlloc(size, static_cast<glitch::memory::E_MEMORY_HINT>(hint), tag, file, line);
}

void* operator new(unsigned int size, int hint, int tag, const char* file, int line)
{
    return GlitchAlloc(size, static_cast<glitch::memory::E_MEMORY_HINT>(hint), tag, file, line);
}
