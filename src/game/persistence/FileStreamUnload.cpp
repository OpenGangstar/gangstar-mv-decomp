// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/FileStream.cpp:38. See src/game/world/WCH-LICENSE.txt.
// Miami frees through CustomFree(void*, int) instead of operator delete.

void CustomFree(void* memory, int pool);

class FileStream {
public:
    static void Unload(void* memory);
};

void FileStream::Unload(void* memory)
{
    CustomFree(memory, 0);
}
