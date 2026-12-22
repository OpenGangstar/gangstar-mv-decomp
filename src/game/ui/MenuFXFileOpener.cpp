// file_opener: the gameswf file-opener callback registered by MenuFX's host
// setup. Reconstructed from Miami retail assembly. `used` keeps the
// otherwise unreferenced file-local definition in this isolated unit.

namespace swf {
enum MemHint { MemHintDefault = 0 };
}

void* operator new(unsigned int size, swf::MemHint hint);

namespace gameswf {
class tu_file {
public:
    tu_file(const char* name, const char* mode);

private:
    unsigned char storage[40];
};
}  // namespace gameswf

static gameswf::tu_file* __attribute__((used)) file_opener(const char* url)
{
    return new (swf::MemHintDefault) gameswf::tu_file(url, "rb");
}
