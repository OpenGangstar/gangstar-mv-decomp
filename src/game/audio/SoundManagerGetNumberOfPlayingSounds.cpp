// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/SoundManager.cpp. MIT notice in src/game/rendering/WCH-LICENSE.txt.

class CSound {
public:
    enum { Finished = 4 };
    int GetStatus();
};

// Partial Miami receiver view for this translation unit.
class SoundManager {
public:
    int getNumberOfPlayingSounds();

private:
    unsigned char beforeSoundSlots[0x1c];
    CSound* (*soundSlots)[4];
    unsigned char beforeFlags[0x230 - 0x20];
    unsigned int flags;
    unsigned char beforeSoundCount[0x254 - 0x234];
    int soundCount;
};

int SoundManager::getNumberOfPlayingSounds()
{
    int count = 0;
    if (flags & 2) {
        for (int id = 0; id < soundCount; ++id) {
            for (int channel = 0; channel < 4; ++channel) {
                CSound* sound = soundSlots[id][channel];
                if (sound && sound->GetStatus() != CSound::Finished)
                    ++count;
            }
        }
    }
    return count;
}
