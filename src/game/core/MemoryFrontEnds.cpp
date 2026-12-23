// Reconstructed from Miami retail assembly.
// Allocation front ends for the Vox, Glitch and game allocators. Source
// file, tag and hint arguments that the retail build ignores are unnamed.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

void* operator new(unsigned int size, const char* file, int line)
{
    return CustomAlloc(size, file, line, 1);
}
