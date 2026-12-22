// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: zone identity fields +68..+80, ambient sound
// handles +88/+92.

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int sound, int channel, float fadeTime);
};

class EnvZone {
public:
    bool operator==(const EnvZone& other) const;
    void Deactivate(int fadeTime);

private:
    unsigned char unknown0[68];
    int fieldA;        // +68
    int fieldB;        // +72
    int fieldC;        // +76
    int type;          // +80
    int unknown84;
    int ambientSound;  // +88
    int ambientChannel; // +92
};

bool EnvZone::operator==(const EnvZone& other) const
{
    return type == other.type && fieldA == other.fieldA && fieldB == other.fieldB
        && fieldC == other.fieldC;
}

void EnvZone::Deactivate(int fadeTime)
{
    if (ambientSound >= 0 && ambientChannel >= 0) {
        SoundManager::getInstance()->stop(ambientSound, ambientChannel, (float)fadeTime);
        ambientChannel = -1;
        ambientSound = -1;
    }
}
