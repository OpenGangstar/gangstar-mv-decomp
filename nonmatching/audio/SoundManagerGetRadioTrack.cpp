// Adapted from Gangstar West Coast Hustle. See ../world/WCH-LICENSE.txt.

namespace glitch {
namespace os {

class Randomizer {
public:
    static int rand();
};

} // namespace os
} // namespace glitch

class RadioStationController {
public:
    int selectRandomSong(int station);
    int selectRandomAd();
    int selectRandomJingle(int station);
};

class SoundManager {
public:
    int _getRadioTrack(int station);

private:
    void _resetFrequencies();
};

namespace {

// Only the fields consumed by this method are described here.
struct RadioFrequencyStorage {
    unsigned char unobservedPrefix[580];
    int frequenciesRemaining;
    int* trackFrequencies;
    bool previousJingle;
};

enum { RadioControllerOffset = 604 };

typedef char CheckRadioFrequencyLayout[
    sizeof(int) == 4 && sizeof(int*) == 4 && sizeof(bool) == 1
    && __builtin_offsetof(RadioFrequencyStorage, frequenciesRemaining) == 580
    && __builtin_offsetof(RadioFrequencyStorage, trackFrequencies) == 584
    && __builtin_offsetof(RadioFrequencyStorage, previousJingle) == 588 ? 1 : -1];

} // namespace

int SoundManager::_getRadioTrack(int station)
{
    RadioFrequencyStorage& frequencies = *reinterpret_cast<RadioFrequencyStorage*>(this);

    if (!frequencies.frequenciesRemaining)
        _resetFrequencies();

    int index = glitch::os::Randomizer::rand() % frequencies.frequenciesRemaining;
    int type = frequencies.trackFrequencies[index];
    if (type == 2) {
        if (frequencies.previousJingle) {
            if (frequencies.frequenciesRemaining == 1) {
                _resetFrequencies();
                index = glitch::os::Randomizer::rand() % frequencies.frequenciesRemaining;
                type = frequencies.trackFrequencies[index];
            }
            if (type == 2) {
                ++index;
                if (index >= frequencies.frequenciesRemaining)
                    index = 0;
                type = frequencies.trackFrequencies[index];
            }
            frequencies.previousJingle = false;
        } else {
            frequencies.previousJingle = true;
        }
    }

    --frequencies.frequenciesRemaining;
    for (; index < frequencies.frequenciesRemaining; ++index)
        frequencies.trackFrequencies[index] = frequencies.trackFrequencies[index + 1];

    switch (type) {
    case 0: {
        RadioStationController& radio = *reinterpret_cast<RadioStationController*>(
            reinterpret_cast<unsigned char*>(this) + RadioControllerOffset);
        return radio.selectRandomSong(station);
    }
    case 1: {
        RadioStationController& radio = *reinterpret_cast<RadioStationController*>(
            reinterpret_cast<unsigned char*>(this) + RadioControllerOffset);
        return radio.selectRandomAd();
    }
    default: {
        RadioStationController& radio = *reinterpret_cast<RadioStationController*>(
            reinterpret_cast<unsigned char*>(this) + RadioControllerOffset);
        return radio.selectRandomJingle(station);
    }
    }
}
