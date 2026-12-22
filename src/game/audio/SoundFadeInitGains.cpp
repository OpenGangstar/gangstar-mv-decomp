// Reconstructed from Miami retail assembly.
// SoundFade::InitFadeGains builds the sine fade-in curve shared by all fades.

extern "C" float sinf(float value);

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new[](unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

class SoundFade {
public:
    static void InitFadeGains(int frames);

    static int s_nbFadeFrames;
    static float* s_fadeGains;
};

void SoundFade::InitFadeGains(int frames)
{
    s_nbFadeFrames = frames;
    int count = frames + 2;
    float step = 3.14159274f / (float)(frames + 1);
    s_fadeGains = new ("..\\..\\..\\project_vs2008/..\\sources\\IO\\Audio\\CarSounds.cpp", 263, 2) float[count];

    float angle = -1.57079637f;
    for (int i = 0; i < count; ++i) {
        s_fadeGains[i] = (sinf(angle) + 1.0f) * 0.5f;
        angle += step;
    }
}
