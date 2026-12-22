// Reconstructed from Miami retail assembly.
// fs_open_func is MenuManager.cpp's file-open callback: it opens a
// glitch CGlfReadFile on the name. The mode argument is unused. The
// allocation is tagged with MenuManager.cpp's path and line 1436.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace glitch { namespace io {
class CGlfReadFile {
public:
    explicit CGlfReadFile(const char* name);
    unsigned char unknown0[44];
};
} }

glitch::io::CGlfReadFile* fs_open_func(const char* name, const char*)
{
    return new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Menus\\MenuManager.cpp", 1436, 1)
        glitch::io::CGlfReadFile(name);
}
