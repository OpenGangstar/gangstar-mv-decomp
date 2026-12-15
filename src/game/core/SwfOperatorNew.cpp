// Reconstructed from Miami retail assembly.
// gameswf allocation operators forward to gameswf::malloc_internal.

namespace swf {
enum MemHint { MemHintDefault };
}
namespace gameswf {
void* malloc_internal(unsigned int size, swf::MemHint hint, const char* file, int line);
void* malloc_internal(unsigned int size, swf::MemHint hint);
}

void* operator new[](unsigned int size, swf::MemHint hint, const char* file, int line)
{
    return gameswf::malloc_internal(size, hint, file, line);
}

void* operator new(unsigned int size, swf::MemHint hint, const char* file, int line)
{
    return gameswf::malloc_internal(size, hint, file, line);
}

void* operator new[](unsigned int size, swf::MemHint hint)
{
    return gameswf::malloc_internal(size, hint);
}

void* operator new(unsigned int size, swf::MemHint hint)
{
    return gameswf::malloc_internal(size, hint);
}
