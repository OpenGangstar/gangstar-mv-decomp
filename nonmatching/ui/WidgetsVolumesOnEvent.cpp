// Nonmatching fragment for src/game/ui/menus/MenuWidget.cpp (tu-menu-widget); see the note of the
// same name. Add the declarations to the classes named in the comments, then the function.

// class SoundManager:
    int playEx(int sound, const glitch::core::vector3d<float>* position, bool loop, float volume, int flags,
               bool stream, float pitch, void (*callback)());
    // A user-interface sound; unknown636 is set only while playEx runs.
    void play(int sound, bool loop, int flags, bool stream)
    {
        unknown636 = true;
        playEx(sound, 0, loop, 1.0f, flags, stream, 1.0f, 0);
        unknown636 = false;
    }
    void stop(int sound, int instance, float fade);
    void setSfxVolume(float volume);
    void setVfxVolume(float volume);
    void setMusicVolume(float volume);
    unsigned char unknown0[636];
    bool unknown636;

class Preferences {
public:
    Preferences();
    virtual ~Preferences();
    static char* GetDefaultFilename();
    bool SampleAndSave(const char* name);

private:
    void* unknown4;
};

// class MenuManager:
    bool isClearingFocus() const;

static const char volumeButtonName[] = "btnVolume";                                       // 0x5c4c20
static const char volumeSfxPart[] = "barSFX";                                             // 0x5c4c2c
static const char volumeVfxPart[] = "barVFX";                                             // 0x5c4c34
static const char volumeMusicPart[] = "barMusic";                                         // 0x5c4c3c
static const char volumeMuteButtonName[] = "btnMute";                                     // 0x5c4c48

inline const float& minimum(const float& left, const float& right) { return right < left ? right : left; }
inline const float& maximum(const float& left, const float& right) { return left < right ? right : left; }

void Widgets::Volumes::OnEvent(RenderFX::Event& event)
{
    const char* path = event.GetCharacterPath();
    switch (event.type) {
    case 4:
        if (strcmp(event.characterName, volumeButtonName) == 0) {
            gameswf::rect bound;
            event.character->get_bound(&bound);
            float volume = event.position.x / (bound.xMax - bound.xMin) + 1.0f / 19.0f;
            volume = maximum(minimum(volume, 1.0f), 0.0f);
            if (strstr(path, volumeSfxPart))
                SoundManager::getInstance()->play(95, false, 0, true);
            if (strstr(path, volumeVfxPart))
                SoundManager::getInstance()->play(308, false, 0, true);
        } else {
            break;
        }
    case 5:
        if (strcmp(event.characterName, volumeButtonName) == 0) {
            gameswf::rect bound;
            event.character->get_bound(&bound);
            float volume = event.position.x / (bound.xMax - bound.xMin) + 1.0f / 19.0f;
            if (volume > 1.0f)
                volume = 1.0f;
            else if (volume < 0.0f)
                volume = 0.0f;
            if (strstr(path, volumeSfxPart))
                SoundManager::getInstance()->setSfxVolume(volume);
            else if (strstr(path, volumeVfxPart))
                SoundManager::getInstance()->setVfxVolume(volume);
            else if (strstr(path, volumeMusicPart))
                SoundManager::getInstance()->setMusicVolume(volume);
            event.consumed = true;
        }
        break;
    case 1:
    case 6:
        if (!MenuManager::getInstance()->isClearingFocus()) {
            const char* name = event.characterName;
            if (strcmp(name, volumeButtonName) == 0) {
                if (strstr(path, volumeSfxPart))
                    SoundManager::getInstance()->play(95, false, 0, true);
                if (strstr(path, volumeVfxPart)) {
                    SoundManager::getInstance()->stop(308, -1, 0.0f);
                    SoundManager::getInstance()->play(308, false, 0, true);
                }
                MenuManager::getInstance()->clearFocus();
                event.consumed = true;
            } else if (event.type != 1) {
                if (strcmp(name, volumeMuteButtonName) == 0) {
                    if (strstr(path, volumeSfxPart)) {
                        SoundManager::getInstance()->setSfxVolume(0.0f);
                        event.consumed = true;
                    } else if (strstr(path, volumeVfxPart)) {
                        SoundManager::getInstance()->setVfxVolume(0.0f);
                        event.consumed = true;
                    } else if (strstr(path, volumeMusicPart)) {
                        SoundManager::getInstance()->setMusicVolume(0.0f);
                        event.consumed = true;
                    }
                } else if (strcmp(name, leftButtonName) == 0) {
                    SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
                    if (listener)
                        listener->Notify(this, 1);
                    event.consumed = true;
                } else if (strcmp(name, rightButtonName) == 0) {
                    SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
                    if (listener)
                        listener->Notify(this, 2);
                    event.consumed = true;
                }
            }
        }
        break;
    }
    if (event.consumed) {
        Preferences preferences;
        preferences.SampleAndSave(Preferences::GetDefaultFilename());
        UpdateLocalization();
    }
}
