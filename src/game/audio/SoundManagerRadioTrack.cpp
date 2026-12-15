// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/SoundManager.cpp:377. See src/game/world/WCH-LICENSE.txt.
// The radio track selection keeps the WCH algorithm. BlockSounds and
// getPlaylist are Miami-only accessors read from the retail assembly.
// Partial Miami receiver view only.

namespace glitch { namespace os {
class Randomizer {
public:
    static int rand();
};
} }

class RadioStationController {
public:
    int selectRandomAd();
    int selectRandomSong(int station);
    int selectRandomJingle(int station);
};

class SoundManager {
public:
    void BlockSounds(bool blocked);
    int getPlaylist() const;
    int _getRadioTrack(int station);

private:
    void _resetFrequencies();

    unsigned char unobserved0[568];
    int playlist; // 568
    bool paused; // 572
    bool soundsBlocked; // 573
    unsigned char unobserved574[6];
    int frequenciesRemaining; // 580
    int* trackFrequencies; // 584
    bool previousJingle; // 588
    unsigned char unobserved589[15];
    RadioStationController radio; // 604
};

void SoundManager::BlockSounds(bool blocked)
{
    soundsBlocked = blocked;
}

int SoundManager::getPlaylist() const
{
    return playlist;
}

int SoundManager::_getRadioTrack(int station)
{
    if (!frequenciesRemaining)
        _resetFrequencies();
    int index = glitch::os::Randomizer::rand() % frequenciesRemaining;
    int type = trackFrequencies[index];
    if (type == 2) {
        if (previousJingle) {
            if (frequenciesRemaining == 1) {
                _resetFrequencies();
                index = glitch::os::Randomizer::rand() % frequenciesRemaining;
                type = trackFrequencies[index];
            }
            if (type == 2) {
                ++index;
                if (index >= frequenciesRemaining)
                    index = 0;
                type = trackFrequencies[index];
            }
            previousJingle = false;
        } else {
            previousJingle = true;
        }
    }
    --frequenciesRemaining;
    for (int i = index; i < frequenciesRemaining; ++i)
        trackFrequencies[i] = trackFrequencies[i + 1];
    switch (type) {
    case 0:
        return radio.selectRandomSong(station);
    case 1:
        return radio.selectRandomAd();
    default:
        return radio.selectRandomJingle(station);
    }
}
