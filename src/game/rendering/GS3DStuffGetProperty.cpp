// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/GS3DStuff.cpp:1076. See src/game/world/WCH-LICENSE.txt.

extern "C" {
char* strstr(const char*, const char*);
char* strchr(const char*, int);
unsigned int strlen(const char*);
void* memcpy(void*, const void*, unsigned int);
}

class GS3DStuff {
public:
    static bool getProperty(const void* properties, const char* name, char* output);
};

bool GS3DStuff::getProperty(const void* properties, const char* name, char* output)
{
    if (!properties) return false;
    const char* text = *static_cast<const char* const*>(properties);
    const char* found = strstr(text, name);
    if (!found) return false;
    const char* end = strchr(found, ';');
    if (!end) {
        end = strchr(found, '\n');
        if (!end) end = text + strlen(text);
    }
    const char* value = strchr(found, '=') + 1;
    int length = end - value;
    memcpy(output, value, length);
    output[length + 1] = 0;
    return true;
}
