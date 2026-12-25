// SoundManager.cpp: Miami translation unit (retail file symbol index 16751).
// Reconstructed from the Miami retail assembly. Parts are adapted from
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/SoundManager.cpp (MIT, see src/game/world/WCH-LICENSE.txt):
// the radio track selection, isRestrictedSfx, endCutscene, playPriorityAudio and the
// member accessors keep the WCH shapes; every body follows the Miami code.
// The class views are partial: only the fields the matched functions touch.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
}

namespace os {
class Randomizer {
public:
    static int rand();
};
}
}

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

namespace vox {

struct HandleState {
    HandleState() : id(-1), unknown10(0), unknown14(0), unknown18(0), unknown1c(0), unknown20(0) {}

    long long id;                           // +0x08 in the handle
    int unknown10;
    int unknown14;
    int unknown18;
    int unknown1c;
    int unknown20;
};

class DataHandle : private HandleState {
public:
    DataHandle() {}
    DataHandle(const DataHandle& other);
    virtual ~DataHandle();
    DataHandle& operator=(const DataHandle& other);
};

enum PriorityBankBehavior {
    PRIORITY_BANK_BEHAVIOR_0,
    PRIORITY_BANK_BEHAVIOR_1,
    PRIORITY_BANK_BEHAVIOR_2
};

class VoxEngine {
public:
    static VoxEngine* GetVoxEngine();
    void DestroyVoxEngine();
    float GetGroupGain(int group);
    void SetGroupGain(unsigned int group, float gain, float time);
    void Set3DListenerPosition(float x, float y, float z);
    void Set3DListenerOrientation(float atX, float atY, float atZ, float upX, float upY, float upZ);
    void Set3DGeneralParameteri(int parameter, int value);
    void Set3DGeneralParameterf(int parameter, float value);
    void SetPriorityBank(int bank, int priority, int voices, PriorityBankBehavior behavior);
    void SetPriorityBankId(DataHandle& handle, int bank);
    bool IsReady(DataHandle& handle);
};

class VoxUtils {
public:
    static DataHandle LoadDataSourceFromFile(const char* path, int mode, int group);
};

}

struct timeval {
    long tv_sec;
    long tv_usec;
};

extern "C" {
int gettimeofday(timeval* tv, void* tz);
int sprintf(char* buffer, const char* format, ...);
unsigned int strlen(const char* text);
char* strcpy(char* destination, const char* source);
char* strstr(const char* haystack, const char* needle);
int strcmp(const char* left, const char* right);
int memcmp(const void* left, const void* right, unsigned int size);
void* memcpy(void* destination, const void* source, unsigned int size);
void appDebugLog(const char* tag, const char* format, ...);

void nativeLoadSound(int sound, int priority);
void nativeStopSound(int sound, int pool);
void nativePlaySound(int sound, int loop, float volume, float pitch);
void nativeSetPitch(int sound, int channel, float pitch);
void nativePlaySoundBig(int sound, float volume, int loop);
void nativeStopSoundBig(int sound);
void nativeResumeSoundBig(int sound);
void nativePauseSoundBig(int sound);
bool nativeIsMediaPlaying(int sound);
void nativeStopAllSounds();
void nativePauseAllSounds();
void nativeResumeAllSounds();
int nativeSetMusicGain(float gain);
int nativeSetSfxGain(float gain);
int nativeSetVfxGain(float gain);
}

void* CustomAlloc(unsigned int size, const char* source, int line, int category);
void CustomFree(void* pointer, int flags);

inline void* operator new[](unsigned int size, const char* source, int line, int category)
{
    return CustomAlloc(size, source, line, category);
}

// STLport string, reduced to what this file uses.
namespace stlp_priv {
template <class C, class A> class _String_base {
public:
    void _M_deallocate_block();
    void _M_throw_out_of_range() const;

    bool usesStaticBuffer() const { return endOfStorage == buffers.staticBuffer + 16; }
    const C* _M_Start() const { return usesStaticBuffer() ? buffers.staticBuffer : buffers.dynamicBuffer; }
    const C* _M_Finish() const { return finish; }

    union {
        C* dynamicBuffer;
        C staticBuffer[16];
    } buffers;
    C* finish;                              // +0x10
    C* endOfStorage;                        // +0x14
};
}

namespace std {
template <class T> class allocator {
public:
    allocator() {}
    ~allocator() {}
};
template <class T> struct char_traits {
    static int compare(const T* left, const T* right, unsigned int size) { return memcmp(left, right, size); }
};

template <class T> inline const T& min(const T& a, const T& b) { return b < a ? b : a; }

template <class C, class Traits = char_traits<C>, class Alloc = allocator<C> >
class basic_string : private stlp_priv::_String_base<C, Alloc> {
public:
    basic_string(const C* text, const Alloc& allocator = Alloc());
    ~basic_string() { this->_M_deallocate_block(); }

    unsigned int size() const { return this->_M_Finish() - this->_M_Start(); }

    int compare(unsigned int position, unsigned int count, const basic_string& other,
                unsigned int otherPosition, unsigned int otherCount) const
    {
        if (position > size() || otherPosition > other.size())
            this->_M_throw_out_of_range();
        return _M_compare(this->_M_Start() + position,
                          this->_M_Start() + position + min(count, size() - position),
                          other._M_Start() + otherPosition,
                          other._M_Start() + otherPosition + min(otherCount, other.size() - otherPosition));
    }

private:
    // The tests are written with returns and with >= because the block order and the two separate length
    // tests of getPlaylistIndexFromString depend on it.
    static int _M_compare(const C* first1, const C* last1, const C* first2, const C* last2)
    {
        const int length1 = last1 - first1;
        const int length2 = last2 - first2;
        const int result = Traits::compare(first1, first2, min(length1, length2));
        if (result != 0)
            return result;
        if (length1 >= length2)
            return length1 > length2 ? 1 : 0;
        return -1;
    }
};
typedef basic_string<char> string;

// The members come from the library; the declaration also keeps them out of the early inliner.
extern template class basic_string<char>;
}

template <class T> class GameAllocator {};

// STLport container, reduced to what this file uses.
namespace std {
template <class T, class Alloc> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }

    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
    void resize(unsigned int size, const T& value = T());

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

extern bool gUseSounds;
extern float musicGain;
extern float sfxGain;
extern float vfxGain;
extern bool volumeChanged;
extern short SOUND_FILES_PRIORITY[];
extern float SOUND_PITCH[];
extern int currentScriptSound;
extern bool currentScriptSoundCompleted;
extern int Sound_Lengths[];
extern int SOUND_STARTED_TIME[];
extern const char* playlists[];

// Strings that retail keeps at separate places of this file's .rodata. The
// playlist names stay literals: they form the file's one literal pool.
static const char kSourcePath[] = "..\\..\\..\\project_vs2008/..\\sources\\IO\\Audio\\SoundManager.cpp";
static const char kGameloftTag[] = "----Gameloft----";
static const char kStopRadioMessage[] = "-----stopRadio------";
static const char kStopRadioFormat[] = "stopRadio :%d %d %d ";
static const char kPlayRadioMessage[] = "-----playRadio------";
static const char kMusicPrefix[] = "m_";
static const char kSfxPrefix[] = "sfx_";
static const char kCinematicPrefix[] = "cin_";
static const char kInterfacePrefix[] = "int_";
static const char kVfxPrefix[] = "vfx_";
// Retail shares these three with other files' string pools.
static const char kLogTag[] = "GameLoft";
static const char kFloatFormat[] = "%f";
static const char kRootFolder[] = "";

#define CLAMP_VOLUME(v) ((v) > 1.0f ? 1.0f : ((v) < 0.0f ? 0.0f : (v)))

enum {
    LowFpsMusicSound = 13
};

class FileManager {
public:
    const char* _GetDvdName(int id);
    int _GetResIdsFromDvdFolder(const char* folder, int* ids, int count);

    static FileManager* s_mgr;
};

class Player {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual bool isInVehicleWithRadio();    // +0x44

    static Player* s_player;
};

class CSound {
public:
    enum { Finished = 4 };

    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void Stop(float fadeMilliseconds);                                 // +0x0c
    virtual void slot04();
    virtual void slot05();
    virtual void setPosition(const glitch::core::vector3d<float>& position);   // +0x18
    virtual void slot07();
    virtual void SetVolume(float volume);                                      // +0x20
    virtual void slot09();
    virtual void setVelocity(const glitch::core::vector3d<float>& velocity);   // +0x28

    int GetStatus();
};

typedef CSound* SoundChannels[4];

class LowFpsMusic {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void setVolume(float volume);   // +32
};

class RadioStationController {
public:
    RadioStationController();
    ~RadioStationController();
    int selectRandomAd();
    int selectRandomSong(int station);
    int selectRandomJingle(int station);

private:
    int unobserved[7];
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(int time);
};

struct LoopingSound {
    int sound;                              // +0
    int length;                             // +4
    int startTime;                          // +8
};

struct LoopingList {
    LoopingList() : first(0), last(0), capacity(0) {}
    ~LoopingList()
    {
        if (first)
            CustomFree(first, 0);
    }

    LoopingSound** begin() { return first; }
    LoopingSound** end() { return last; }

    LoopingSound** first;
    LoopingSound** last;
    LoopingSound** capacity;
};

template <class T> void SafeDeleteArray(T*& array)
{
    if (array)
        delete[] array;
    array = 0;
}

class SoundManager : public IUpdatable {
public:
    struct SoundInfo {
        SoundInfo() : type(0), channel(-1), unknown08(0) { loaded = false; }
        ~SoundInfo() {}

        unsigned int type;                  // +0
        int channel;                        // +4
        int unknown08;
        bool loaded;                        // +12
        vox::DataHandle handle;             // +16
    };

    virtual void update(int time);
    virtual ~SoundManager();

    static SoundManager* getInstance();
    static SoundManager* s_soundManager;
    static int s_soundsPlaying;
    static const int s_playFreqs[3];

    SoundManager();
    void clear();
    void setLowFpsMusicVolume(float volume);
    void BlockSounds(bool blocked);
    void useIPodRadio();
    void useBuiltInRadio();
    bool canUseIPod() const;
    int getPlaylistCount() const;
    int getPlaylist() const;
    void setPlaylist(int playlist);
    int getNumberOfAllocatedSounds();
    static glitch::core::vector3d<float> convertVisual3DToSound3D(const glitch::core::vector3d<float>& position);
    int _getSoundId(int resourceId);
    int _getResId(int soundId);
    void _resetFrequencies();
    void setVolume(int sound, int channel, float volume);
    float getMusicVolume() const;
    float getSfxVolume() const;
    float getVfxVolume() const;
    void setVelocity(int sound, int channel, const glitch::core::vector3d<float>& velocity);
    void setSourcePos(int sound, int channel, const glitch::core::vector3d<float>& position);
    bool isRestrictedSfx(int id) const;
    void beginCutscene();
    void endCutscene();
    void _cleanupLowFpsMusic();
    void stopLowFpsMusic();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int priority);
    void playLowFpsMusic(int sound, bool loop);
    void stopRadio();
    void setPitch(int sound, int channel, float pitch);
    void setJustSfxVolume(float volume);
    void setInterfaceVolume(float volume);
    float getJustSfxVolume() const;
    float getInterfaceVolume() const;
    void setVfxVolume(float volume);
    void setSfxVolume(float volume);
    void setMusicVolume(float volume);
    void setDefaultVolumes();
    bool isSoundPlaying(int sound);
    bool isSoundPlaying(int resourceId, int channel);
    bool isLowFpsMusicPlaying() const;
    int _getRadioTrack(int station);
    void playRadio(int station);
    void changeRadioStation(int station);
    void lastRadioStation();
    void nextRadioStation();
    vox::DataHandle _getDataHandle(int id, bool preload);
    int getNumberOfPlayingSounds();
    void update(double dt);
    void setListenerPos(const glitch::core::vector3d<float>& position, const glitch::core::vector3d<float>& at,
                        const glitch::core::vector3d<float>& up);
    void getPlaylistName(int index, char* name) const;
    int getPlaylistIndexFromString(const char* name) const;
    void stopAllMusic();
    void stop(int sound, int channel, float fade);
    void resumeAllSounds();
    void resume(int sound);
    void resumeLowFpsMusic();
    void pauseAllSounds();
    void pause(int sound);
    void pauseLowFpsMusic();
    void init();
    void stopAllSounds(int fade);
    void unInit();
    void toggleSound();
    static void setPitchCallback(int sound, int channel, float pitch);
    static void setVolumeCallback(int sound, int channel, float volume);
    static void stopSoundCallback(int sound, int channel);
    static bool isSoundPlayingCallback(int resourceId, int channel);
    int playEx(int sound, const glitch::core::vector3d<float>* position, bool loop, float volume, int priority,
               bool restricted, float pitch, void (*onEnd)());
    int playPriorityAudio(int id, bool loop);
    static int playSoundCallback(int sound, bool loop, float volume, float pitch);

private:
    int unknown04;
    LoopingList looping;                    // +8
    int time;                               // +20
    vox::DataHandle* dataHandles;           // +24
    SoundChannels* channels;                // +28
    LowFpsMusic* lowFpsMusic;               // +32
    int unknown24;                          // +36
    unsigned char unknown028[552 - 40];
    int bigSound;                           // +552
    int radioStation;                       // +556
    unsigned int flags;                     // +560: 1 radio, 2 initialised, 16 cutscene, 32 playlist
    float unknown234;
    int playlist;                           // +568
    bool paused;                            // +572
    bool soundsBlocked;                     // +573
    unsigned char unknown23e[576 - 574];
    int frequencyReset;                     // +576
    int frequenciesRemaining;               // +580
    int* frequencies;                       // +584
    bool previousJingle;                    // +588
    SoundInfo* soundInfos;                  // +592
    int soundCount;                         // +596
    int resourceIdBase;                     // +600
    RadioStationController radio;           // +604
    int radioStationCount;                  // +632
    bool unknown27c;                        // +636
    bool unknown27d;                        // +637
    int musicTrackCount;                    // +640
    int musicTracks[24];                    // +644: first and last sound of each track list
};

void soundEndCallback();

void SoundManager::clear()
{
    delete this;
    s_soundManager = 0;
}

void SoundManager::setLowFpsMusicVolume(float volume)
{
    if (gUseSounds && (flags & 2) && lowFpsMusic)
        lowFpsMusic->setVolume(volume);
}

void SoundManager::BlockSounds(bool blocked)
{
    soundsBlocked = blocked;
}

void SoundManager::useIPodRadio()
{
}

void SoundManager::useBuiltInRadio()
{
    playlist = -2;
    flags &= ~32u;
}

bool SoundManager::canUseIPod() const
{
    return gUseSounds;
}

int SoundManager::getPlaylistCount() const
{
    return 4;
}

int SoundManager::getPlaylist() const
{
    return playlist;
}

void SoundManager::setPlaylist(int value)
{
    if (value >= -1) {
        flags |= 32;
        playlist = value;
    } else {
        flags &= ~32u;
        playlist = -2;
    }
}

int SoundManager::getNumberOfAllocatedSounds()
{
    int count = 0;
    for (int id = 0; id < soundCount; ++id)
        for (int channel = 0; channel < 4; ++channel)
            if (channels[id][channel])
                ++count;
    return count;
}

glitch::core::vector3d<float> SoundManager::convertVisual3DToSound3D(const glitch::core::vector3d<float>& position)
{
    return position;
}

int SoundManager::_getSoundId(int resourceId)
{
    int soundId = resourceId - resourceIdBase;
    if (soundId >= 0 && soundId < soundCount)
        return soundId;
    return -1;
}

int SoundManager::_getResId(int soundId)
{
    return soundId + resourceIdBase;
}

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
    frequenciesRemaining = frequencyReset;
}

void SoundManager::setVolume(int sound, int channel, float volume)
{
    if (gUseSounds && (flags & 2)) {
        int id = _getSoundId(sound);
        CSound* source = channels[id][channel];
        if (source)
            source->SetVolume(volume);
    }
}

float SoundManager::getMusicVolume() const
{
    if (gUseSounds)
        return musicGain;
    return 0.0f;
}

float SoundManager::getSfxVolume() const
{
    if (gUseSounds)
        return sfxGain;
    return 0.0f;
}

float SoundManager::getVfxVolume() const
{
    if (gUseSounds)
        return vfxGain;
    return 0.0f;
}

void SoundManager::setVelocity(int sound, int channel, const glitch::core::vector3d<float>& velocity)
{
    if (gUseSounds && (flags & 2)) {
        int id = _getSoundId(sound);
        CSound* source = channels[id][channel];
        if (source)
            source->setVelocity(velocity);
    }
}

void SoundManager::setSourcePos(int sound, int channel, const glitch::core::vector3d<float>& position)
{
    if (gUseSounds && (flags & 2)) {
        int id = _getSoundId(sound);
        CSound* source = channels[id][channel];
        if (source)
            source->setPosition(position);
    }
}

// The Miami identifier list and its order were read from the retail
// comparison chain (GCC emits each adjacent source pair in swapped order).
bool SoundManager::isRestrictedSfx(int id) const
{
    return id == 115 || id == 299 || id == 288 || id == 282 ||
           id == 1641 || id == 1642 || id == 1643 || id == 1644 ||
           id == 1645 || id == 1646 || id == 1647 || id == 1648 ||
           id == 1649 || id == 1650 || id == 1651 || id == 1652 ||
           id == 1693 || id == 1694 || id == 1695 || id == 1696 ||
           id == 1697 || id == 1699 || id == 1700 || id == 1701 ||
           id == 1702 || id == 1703 || id == 1704 || id == 1705 ||
           id == 1706 || id == 1707 || id == 1708 || id == 1709 ||
           id == 1710 || id == 1711 || id == 1712 || id == 1713 ||
           id == 1714 || id == 1715 || id == 1716 || id == 1717 ||
           id == 1718 || id == 1719 || id == 1721 || id == 1722 ||
           id == 1725 || id == 1726 || id == 1727 || id == 1729 ||
           id == 1731 || id == 1732 || id == 1733;
}

void SoundManager::beginCutscene()
{
    if (!gUseSounds)
        return;

    ++s_soundsPlaying;
    if (flags & 16)
        return;

    flags |= 16;
    for (int id = 0; id < soundCount; ++id) {
        if ((soundInfos[id].type & 0x400000) || isRestrictedSfx(id)) {
            for (int channel = 0; channel < 4; ++channel)
                if (channels[id][channel])
                    channels[id][channel]->SetVolume(0.0f);
        }
    }
}

// Ends one cutscene level. The last one restores the muted sounds; a radio track that is no longer
// wanted is stopped instead.
void SoundManager::endCutscene()
{
    if (!gUseSounds)
        return;
    if (!(flags & 16))
        return;
    --s_soundsPlaying;
    if (s_soundsPlaying != 0)
        return;

    flags &= ~16u;
    for (int id = 0; id < soundCount; ++id) {
        if (soundInfos[id].type & 0x400000) {
            if (id == bigSound) {
                if (!(flags & 1) && soundInfos[id].channel >= 0) {
                    if (channels[id][soundInfos[id].channel])
                        channels[id][soundInfos[id].channel]->Stop(0);
                } else if (soundInfos[id].channel != -1) {
                    if (channels[id][soundInfos[id].channel])
                        channels[id][soundInfos[id].channel]->SetVolume(1.0f);
                }
            } else {
                for (int channel = 0; channel < 4; ++channel)
                    if (channels[id][channel])
                        channels[id][channel]->SetVolume(1.0f);
            }
        } else if (isRestrictedSfx(id)) {
            for (int channel = 0; channel < 4; ++channel)
                if (channels[id][channel])
                    channels[id][channel]->SetVolume(1.0f);
        }
    }
}

void SoundManager::_cleanupLowFpsMusic()
{
    if (gUseSounds)
        nativeStopSoundBig(LowFpsMusicSound);
}

void SoundManager::stopLowFpsMusic()
{
    if (gUseSounds)
        nativeStopSoundBig(LowFpsMusicSound);
}

void SoundManager::fireAndForget(int sound, const glitch::core::vector3d<float>*, bool, int)
{
    if (gUseSounds)
        nativePlaySoundBig(sound, 50.0f, 0);
}

void SoundManager::playLowFpsMusic(int sound, bool loop)
{
    if (!gUseSounds || soundsBlocked)
        return;

    char text[100] = "";
    sprintf(text, kFloatFormat, musicGain);
    nativePlaySoundBig(sound, 85.0f, loop);
}

void SoundManager::stopRadio()
{
    if (!gUseSounds)
        return;

    if (flags & 1) {
        nativeStopSoundBig(bigSound);
        flags &= ~1;
        appDebugLog(kGameloftTag, kStopRadioMessage);
    }

    char* text = new char[200];
    sprintf(text, kStopRadioFormat, flags & 1, 1, bigSound);
    appDebugLog(kLogTag, text);
    delete text;
}

void SoundManager::setPitch(int sound, int, float pitch)
{
    if (gUseSounds && SOUND_FILES_PRIORITY[sound]) {
        SOUND_PITCH[sound] = pitch;
        nativeSetPitch(sound, 0, pitch);
    }
}

void SoundManager::setJustSfxVolume(float volume)
{
    if (gUseSounds) {
        vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
        if (volume > 1.0f)
            volume = 1.0f;
        else if (volume < 0.0f)
            volume = 0.0f;
        engine->SetGroupGain(4, volume, 0.0f);
    }
}

void SoundManager::setInterfaceVolume(float volume)
{
    if (gUseSounds) {
        vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
        if (volume > 1.0f)
            volume = 1.0f;
        else if (volume < 0.0f)
            volume = 0.0f;
        engine->SetGroupGain(256, volume, 0.0f);
    }
}

float SoundManager::getJustSfxVolume() const
{
    if (gUseSounds)
        return vox::VoxEngine::GetVoxEngine()->GetGroupGain(2);
    return 0.0f;
}

float SoundManager::getInterfaceVolume() const
{
    if (gUseSounds)
        return vox::VoxEngine::GetVoxEngine()->GetGroupGain(8);
    return 0.0f;
}

void SoundManager::setVfxVolume(float volume)
{
    if (!gUseSounds)
        return;

    float gain = CLAMP_VOLUME(volume);
    vfxGain = gain;
    nativeSetVfxGain(gain * 0.85);
    vox::VoxEngine::GetVoxEngine()->SetGroupGain(16, CLAMP_VOLUME(volume), 0.0f);
}

void SoundManager::setSfxVolume(float volume)
{
    if (!gUseSounds)
        return;

    float gain = CLAMP_VOLUME(volume);
    sfxGain = gain;
    nativeSetSfxGain(gain);
    vox::VoxEngine::GetVoxEngine()->SetGroupGain(4, gain, 0.0f);
    vox::VoxEngine::GetVoxEngine()->SetGroupGain(256, CLAMP_VOLUME(volume), 0.0f);
}

void SoundManager::setMusicVolume(float volume)
{
    if (!gUseSounds)
        return;

    float gain;
    if (volume > 1.0f)
        gain = 1.0f;
    else if (volume < 0.0f)
        gain = 0.0f;
    else
        gain = volume;
    musicGain = gain;
    nativeSetMusicGain(gain);

    if (nativeIsMediaPlaying(13))
        nativePlaySoundBig(13, musicGain * 85.0f, 1);
    else if (nativeIsMediaPlaying(12))
        nativePlaySoundBig(12, musicGain * 85.0f, 1);

    volumeChanged = true;

    char text[100] = "";
    sprintf(text, kFloatFormat, volume);

    vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
    if (volume > 1.0f)
        volume = 1.0f;
    else if (volume < 0.0f)
        volume = 0.0f;
    engine->SetGroupGain(2, volume, 0.0f);
}

void SoundManager::setDefaultVolumes()
{
    if (gUseSounds) {
        setMusicVolume(0.5f);
        setSfxVolume(0.5f);
        setVfxVolume(0.5f);
    }
}

bool SoundManager::isSoundPlaying(int sound)
{
    return gUseSounds && nativeIsMediaPlaying(sound);
}

bool SoundManager::isLowFpsMusicPlaying() const
{
    return gUseSounds && nativeIsMediaPlaying(LowFpsMusicSound);
}

int SoundManager::_getRadioTrack(int station)
{
    if (!frequenciesRemaining)
        _resetFrequencies();
    int index = glitch::os::Randomizer::rand() % frequenciesRemaining;
    int type = frequencies[index];
    if (type == 2) {
        if (previousJingle) {
            if (frequenciesRemaining == 1) {
                _resetFrequencies();
                index = glitch::os::Randomizer::rand() % frequenciesRemaining;
                type = frequencies[index];
            }
            if (type == 2) {
                ++index;
                if (index >= frequenciesRemaining)
                    index = 0;
                type = frequencies[index];
            }
            previousJingle = false;
        } else {
            previousJingle = true;
        }
    }
    --frequenciesRemaining;
    for (int i = index; i < frequenciesRemaining; ++i)
        frequencies[i] = frequencies[i + 1];
    switch (type) {
    case 0:
        return radio.selectRandomSong(station);
    case 1:
        return radio.selectRandomAd();
    default:
        return radio.selectRandomJingle(station);
    }
}

void SoundManager::playRadio(int station)
{
    if (!gUseSounds)
        return;

    if (flags & 1) {
        nativeStopSoundBig(bigSound);
        flags &= ~1;
        appDebugLog(kGameloftTag, kStopRadioMessage);
    }

    paused = false;
    if (station == -1)
        station = radioStation;
    else
        radioStation = station;
    bigSound = _getRadioTrack(station);
    nativePlaySoundBig(bigSound, 85.0f, 0);
    flags |= 1;
    appDebugLog(kGameloftTag, kPlayRadioMessage);
}

void SoundManager::changeRadioStation(int station)
{
    if (gUseSounds && (flags & 1)) {
        nativeStopSoundBig(bigSound);
        bigSound = 298;
        nativePlaySoundBig(298, 85.0f, 0);
        radioStation = station;
        playRadio(station);
    }
}

void SoundManager::lastRadioStation()
{
    if (gUseSounds) {
        int station = radioStation - 1;
        if (station < 0)
            station = radioStationCount - 1;
        changeRadioStation(station);
    }
}

void SoundManager::nextRadioStation()
{
    if (gUseSounds && (flags & 1)) {
        int station = radioStation + 1;
        if (station >= radioStationCount)
            station = 0;
        changeRadioStation(station);
    }
}

vox::DataHandle SoundManager::_getDataHandle(int id, bool preload)
{
    int resId = _getResId(id);
    const char* name = FileManager::s_mgr->_GetDvdName(resId);
    int group;
    if (strstr(name, kMusicPrefix) && !strstr(name, kSfxPrefix)) {
        soundInfos[id].type = 0x400000;
        group = 1;
    } else if (strstr(name, kCinematicPrefix)) {
        soundInfos[id].type = 0x800000;
        group = 4;
    } else if (strstr(name, kInterfacePrefix)) {
        soundInfos[id].type = 0;
        group = 8;
    } else {
        soundInfos[id].type = 0;
        group = 2;
    }

    vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
    if (preload && !soundInfos[id].loaded) {
        soundInfos[id].handle = vox::VoxUtils::LoadDataSourceFromFile(name, 1, group);
        if (engine->IsReady(soundInfos[id].handle))
            soundInfos[id].loaded = true;
    }
    if (soundInfos[id].loaded)
        return soundInfos[id].handle;
    return vox::VoxUtils::LoadDataSourceFromFile(name, 1, group);
}

int SoundManager::getNumberOfPlayingSounds()
{
    int count = 0;
    if (flags & 2) {
        for (int id = 0; id < soundCount; ++id) {
            for (int channel = 0; channel < 4; ++channel) {
                CSound* sound = channels[id][channel];
                if (sound && sound->GetStatus() != CSound::Finished)
                    ++count;
            }
        }
    }
    return count;
}

void SoundManager::update(double dt)
{
    if (!gUseSounds)
        return;

    timeval tv;
    gettimeofday(&tv, 0);
    time = (tv.tv_sec * 1000000 + tv.tv_usec) / 1000;

    for (LoopingSound** it = looping.begin(); it != looping.end(); ++it) {
        if ((*it)->length + (*it)->startTime < time) {
            nativeStopSound((*it)->sound, 0);
            int sound = (*it)->sound;
            nativePlaySound(sound, SOUND_FILES_PRIORITY[sound], 50.0f, SOUND_PITCH[sound]);
            (*it)->startTime = time;
        }
    }

    if (currentScriptSound != -1
        && Sound_Lengths[currentScriptSound] + SOUND_STARTED_TIME[currentScriptSound] < time) {
        currentScriptSoundCompleted = true;
        currentScriptSound = -1;
        // Retail indexes with the value it has just stored.
        SOUND_STARTED_TIME[currentScriptSound] = -1;
    }

    if ((flags & 1) && !(flags & 0xa0) && !isSoundPlaying(bigSound) && !paused
        && Player::s_player->isInVehicleWithRadio())
        playRadio(radioStation);
}

void SoundManager::setListenerPos(const glitch::core::vector3d<float>& position,
                                  const glitch::core::vector3d<float>& at,
                                  const glitch::core::vector3d<float>& up)
{
    vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
    engine->Set3DListenerPosition(position.X, position.Y, position.Z);
    engine->Set3DListenerOrientation(at.X, at.Y, at.Z, up.X, up.Y, up.Z);
}

void SoundManager::getPlaylistName(int index, char* name) const
{
    if (index < -1) {
        strcpy(name, "GANGSTAR_NONE");
    } else if (index == -1) {
        strcpy(name, "GANGSTAR_ALL_SONGS");
    } else {
        const char* playlist = playlists[index];
        if (strlen(playlist) > 127) {
            memcpy(name, playlist, 127);
            name[127] = 0;
        } else {
            strcpy(name, playlist);
        }
    }
}

void SoundManager::stopAllMusic()
{
    if (gUseSounds)
        nativeStopAllSounds();
}

void SoundManager::resumeAllSounds()
{
    nativeResumeAllSounds();
    paused = false;
}

void SoundManager::resume(int sound)
{
    if (gUseSounds)
        nativeResumeSoundBig(sound);
}

void SoundManager::resumeLowFpsMusic()
{
    if (gUseSounds)
        nativeResumeSoundBig(LowFpsMusicSound);
}

void SoundManager::pauseAllSounds()
{
    if (gUseSounds) {
        if (bigSound > 0)
            stop(bigSound, -1, 0.0f);
        paused = true;
        nativePauseAllSounds();
        while (looping.first != looping.last)
            stop((*looping.first)->sound, 0, 0.0f);
    }
}

void SoundManager::pause(int sound)
{
    if (gUseSounds)
        nativePauseSoundBig(sound);
}

void SoundManager::pauseLowFpsMusic()
{
    if (gUseSounds)
        nativePauseSoundBig(LowFpsMusicSound);
}

void SoundManager::init()
{
    if (flags & 2)
        return;
    flags |= 2;

    vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
    engine->Set3DGeneralParameteri(2, 4);
    engine->Set3DGeneralParameterf(0, 1.1f);
    engine->SetPriorityBank(1, -1000, 10, vox::PRIORITY_BANK_BEHAVIOR_2);

    for (int i = 0; i < soundCount; i++) {
        int resId = _getResId(i);
        const char* name = FileManager::s_mgr->_GetDvdName(resId);
        if (strstr(name, kSfxPrefix) || strstr(name, kVfxPrefix)) {
            vox::DataHandle handle = _getDataHandle(i, true);
            switch (i) {
            case 207:
            case 208:
            case 242:
            case 243:
            case 244:
            case 245:
            case 258:
            case 259:
                engine->SetPriorityBankId(handle, 1);
                break;
            }
        }
        for (int channel = 0; channel < 4; channel++)
            channels[i][channel] = 0;
    }
}

// Playlists are compared by their first 127 characters, the most getPlaylistName returns.
int SoundManager::getPlaylistIndexFromString(const char* name) const
{
    if (strcmp(name, "GANGSTAR_NONE") == 0)
        return -2;
    if (strcmp(name, "GANGSTAR_ALL_SONGS") == 0)
        return -1;
    std::string wanted(name);
    int index = -2;
    for (int i = 0; i < 4; ++i) {
        std::string playlist(playlists[i]);
        if (wanted.compare(0, 127, playlist, 0, 127) == 0) {
            index = i;
            break;
        }
    }
    return index;
}

void SoundManager::unInit()
{
    if (flags & 2) {
        stopAllSounds(0);
        for (int id = 0; id < soundCount; ++id)
            for (int channel = 0; channel < 4; ++channel)
                if (channels[id][channel])
                    channels[id][channel] = 0;
        _cleanupLowFpsMusic();
        flags &= ~2u;
    }
}

void SoundManager::toggleSound()
{
    if (gUseSounds) {
        if (flags & 2)
            unInit();
        else
            init();
    }
}

SoundManager::~SoundManager()
{
    unInit();
    delete[] channels;
    channels = 0;
    SafeDeleteArray(dataHandles);
    SafeDeleteArray(soundInfos);
    delete[] frequencies;
    frequencies = 0;
    vox::VoxEngine::GetVoxEngine()->DestroyVoxEngine();
}

// Allocates the per-sound tables, then loads the sounds of priority 2 and the 15 sounds from
// 1718 on.
SoundManager::SoundManager()
    : lowFpsMusic(0),
      bigSound(-1),
      radioStation(0),
      flags(0),
      unknown234(0.0f),
      playlist(-2),
      frequencyReset(s_playFreqs[0] + s_playFreqs[1] + s_playFreqs[2]),
      frequenciesRemaining(frequencyReset),
      frequencies(new (kSourcePath, 7146, 2) int[frequencyReset]),
      previousJingle(false),
      soundCount(0),
      resourceIdBase(-1),
      unknown27c(false),
      unknown27d(false)
{
    _resetFrequencies();
    unknown24 = 0;
    soundCount = FileManager::s_mgr->_GetResIdsFromDvdFolder(kRootFolder, 0, 0);
    dataHandles = new (kSourcePath, 7163, 2) vox::DataHandle[soundCount];
    channels = new (kSourcePath, 7164, 2) SoundChannels[soundCount];
    soundInfos = new (kSourcePath, 7166, 2) SoundInfo[soundCount];

    std::vector<int, GameAllocator<int> > ids;
    ids.resize(soundCount);
    FileManager::s_mgr->_GetResIdsFromDvdFolder(kRootFolder, &ids[0], ids.size());
    resourceIdBase = ids[0];
    time = -1;

    musicTracks[0] = 1613;
    musicTracks[1] = 1616;
    musicTracks[2] = 1617;
    musicTracks[3] = 1630;
    musicTracks[4] = 1631;
    musicTracks[5] = 1634;
    musicTracks[6] = 1635;
    musicTracks[7] = 1640;
    musicTracks[8] = 1641;
    musicTracks[9] = 1652;
    musicTracks[10] = 1653;
    musicTracks[11] = 1664;
    musicTracks[12] = 1665;
    musicTracks[13] = 1678;
    musicTracks[14] = 1679;
    musicTracks[15] = 1692;
    musicTracks[16] = 1693;
    musicTracks[17] = 1705;
    musicTracks[18] = 1706;
    musicTracks[19] = 1717;
    musicTracks[20] = 1718;
    musicTracks[21] = 1733;
    musicTracks[22] = 1734;
    musicTracks[23] = 1736;
    musicTrackCount = 10;

    for (int i = 0; i < 1737; ++i) {
        if (SOUND_FILES_PRIORITY[i] == 2)
            nativeLoadSound(i, 2);
    }
    for (int i = 1718; i < 1733; ++i)
        nativeLoadSound(i, SOUND_FILES_PRIORITY[i]);
    paused = false;
    soundsBlocked = false;
}

void soundEndCallback()
{
    if (SoundManager::s_soundsPlaying > 0)
        SoundManager::getInstance()->endCutscene();
}

void SoundManager::setPitchCallback(int sound, int channel, float pitch)
{
    if (gUseSounds && channel >= 0)
        getInstance()->setPitch(sound, channel, pitch);
}

void SoundManager::setVolumeCallback(int sound, int channel, float volume)
{
    if (gUseSounds && channel >= 0)
        getInstance()->setVolume(sound, channel, volume * 0.01f * getInstance()->getSfxVolume());
}

void SoundManager::stopSoundCallback(int sound, int channel)
{
    if (gUseSounds && channel >= 0) {
        getInstance()->setVolume(sound, channel, 0.0f);
        getInstance()->stop(sound, channel, 0.0f);
    }
}

bool SoundManager::isSoundPlayingCallback(int resourceId, int channel)
{
    if (channel >= 0)
        return getInstance()->isSoundPlaying(resourceId, channel);
    return false;
}

int SoundManager::playPriorityAudio(int id, bool loop)
{
    getInstance()->beginCutscene();
    return getInstance()->playEx(id, 0, loop, 1.0f, 0, true, 1.0f, soundEndCallback);
}

int SoundManager::playSoundCallback(int sound, bool loop, float volume, float pitch)
{
    if (!gUseSounds)
        return -1;
    return getInstance()->playEx(sound, 0, loop, volume * 0.01f * getInstance()->getSfxVolume(), 0, true, pitch, 0);
}
