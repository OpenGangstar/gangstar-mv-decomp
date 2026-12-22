// SoundManager::playPriorityAudio(), Miami reconstruction.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/SoundManager.cpp:431. See src/game/world/WCH-LICENSE.txt.

namespace glitch { namespace core {
template<class T> class vector3d;
} }

void soundEndCallback();

class SoundManager {
public:
    static SoundManager* getInstance();
    int playPriorityAudio(int id, bool loop); // a member in Miami (WCH: static)

    void beginCutscene();
    int playEx(int id, const glitch::core::vector3d<float>* position, bool loop, float volume,
               int priority, bool restricted, float pitch, void (*onEnd)());
};

int SoundManager::playPriorityAudio(int id, bool loop)
{
    getInstance()->beginCutscene();
    return getInstance()->playEx(id, 0, loop, 1.0f, 0, true, 1.0f, soundEndCallback);
}
