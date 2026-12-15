// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/SceneNodeManager.cpp:79. See src/game/world/WCH-LICENSE.txt.
// NONMATCHING near match (attempt C5); see SceneNodeManagerCrc.md.

extern "C" unsigned int strlen(const char* text);

class SceneNodeManager {
public:
    unsigned int crc(const char* name) const;

private:
    unsigned char unknown0[36];
    unsigned int crcTable[256]; // +36
};

unsigned int SceneNodeManager::crc(const char* name) const
{
    unsigned int result = 0;
    const int length = strlen(name);
    if (length > 0) {
        // Miami walks the name with a pointer up to name + length.
        const unsigned char* text = reinterpret_cast<const unsigned char*>(name);
        const unsigned char* end = text + length;
        unsigned int value = ~0u;
        do {
            value = (value >> 8) ^ crcTable[(value & 0xffu) ^ *text];
        } while (++text != end);
        result = ~value;
    }
    return result;
}
