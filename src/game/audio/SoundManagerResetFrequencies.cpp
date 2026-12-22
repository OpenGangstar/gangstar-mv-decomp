// Reconstructed from Miami retail assembly.
// SoundManager::_resetFrequencies fills the frequency table with the class
// index of each sound slot.

class SoundManager {
public:
    void _resetFrequencies();

    static int s_playFreqs[3];

private:
    unsigned char unknown000[576];
    int frequencyReset;                     // +576
    int frequencyCurrent;                   // +580
    int* frequencies;                       // +584
};

void SoundManager::_resetFrequencies()
{
    int i = 0;
    int end = s_playFreqs[0];
    for (; i < end; ++i)
        frequencies[i] = 0;
    end += s_playFreqs[1];
    for (; i < end; ++i)
        frequencies[i] = 1;
    end += s_playFreqs[2];
    for (; i < end; ++i)
        frequencies[i] = 2;
    frequencyCurrent = frequencyReset;
}
