// Exact but blocked fragment for src/game/ui/menus/MenuWidget.cpp (tu-menu-widget); see the note of the
// same name. Add the declarations to the classes named in the comments, then the function.

// extern "C":
char* strcpy(char* destination, const char* source);
unsigned int strlen(const char* text);

// class gameswf::tu_string:
    int size() const
    {
        return m_heap.m_all_ones == -1 ? m_heap.m_size - 1 : m_local.m_size - 1;
    }
    int utf8_length() const { return utf8_char_count(c_str(), size()); }
    tu_string utf8_substring(int start, int end) const;
    static int utf8_char_count(const char* text, int length);

// class SoundManager:
    float getSfxVolume() const;
    float getVfxVolume() const;
    float getMusicVolume() const;
    void getPlaylistName(int playlist, char* name) const;

static const char volumesSfxText[] = "widgetVolumes.txtSFX";                              // 0x5c46b4
static const char volumesSfxSlider[] = "widgetVolumes.barSFX.btnVolume";                  // 0x5c46cc
static const char volumesSfxMute[] = "widgetVolumes.barSFX.btnMute";                      // 0x5c46ec
static const char volumesSfxValue[] = "widgetVolumes.barSFX.txtVolume";                   // 0x5c470c
static const char volumesVfxText[] = "widgetVolumes.txtVFX";                              // 0x5c472c
static const char volumesVfxSlider[] = "widgetVolumes.barVFX.btnVolume";                  // 0x5c4744
static const char volumesVfxMute[] = "widgetVolumes.barVFX.btnMute";                      // 0x5c4764
static const char volumesVfxValue[] = "widgetVolumes.barVFX.txtVolume";                   // 0x5c4784
static const char volumesMusicText[] = "widgetVolumes.txtMusic";                          // 0x5c47a4
static const char volumesMusicSlider[] = "widgetVolumes.barMusic.btnVolume";              // 0x5c47bc
static const char volumesMusicMute[] = "widgetVolumes.barMusic.btnMute";                  // 0x5c47e0
static const char volumesMusicValue[] = "widgetVolumes.barMusic.txtVolume";               // 0x5c4800
static const char volumesPlaylistTitle[] = "widgetVolumes.playlist.txtTitle";             // 0x5c4824
static const char volumesPlaylistFormat[] = "<font face=\"fontall\">%s</font>";           // 0x5c4844
static const char volumesPlaylistValue[] = "widgetVolumes.playlist.txtValue";             // 0x5c4864
static const char muteOn[] = "on";                                                        // 0x5cb6d0
static const char muteOff[] = "off";                                                      // 0x5cc658
static const char numberFormat[] = "%d";                                                  // 0x5d9ed8

void Widgets::Volumes::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    SoundManager::getInstance()->getSfxVolume();
    const float sfx = SoundManager::getInstance()->getSfxVolume();
    const float vfx = SoundManager::getInstance()->getVfxVolume();
    const float music = SoundManager::getInstance()->getMusicVolume();

    renderFX->SetText(volumesSfxText, strings->getString(0x1019), true);
    renderFX->GotoFrame(volumesSfxSlider, static_cast<int>(sfx * 19.0f), false);
    renderFX->GotoFrame(volumesSfxMute, sfx ? muteOn : muteOff, false);
    renderFX->FormatText(volumesSfxValue, numberFormat, static_cast<int>(sfx * 100.0f));

    renderFX->SetText(volumesVfxText, strings->getString(0x101a), true);
    renderFX->GotoFrame(volumesVfxSlider, static_cast<int>(vfx * 19.0f), false);
    renderFX->GotoFrame(volumesVfxMute, vfx ? muteOn : muteOff, false);
    renderFX->FormatText(volumesVfxValue, numberFormat, static_cast<int>(vfx * 100.0f));

    renderFX->SetText(volumesMusicText, strings->getString(0x1018), true);
    renderFX->GotoFrame(volumesMusicSlider, static_cast<int>(music * 19.0f), false);
    renderFX->GotoFrame(volumesMusicMute, music ? muteOn : muteOff, false);
    renderFX->FormatText(volumesMusicValue, numberFormat, static_cast<int>(music * 100.0f));

    renderFX->SetText(volumesPlaylistTitle, strings->getString(0x101b), true);
    char formatted[256];
    char playlistName[128];
    if (s_playlist == -2) {
        strcpy(playlistName, strings->getString(0x101c));
    } else if (s_playlist == -1) {
        strcpy(playlistName, strings->getString(0x101d));
    } else {
        SoundManager::getInstance()->getPlaylistName(s_playlist, playlistName);
        const gameswf::tu_string name(playlistName);
        if (name.utf8_length() > 20) {
            const gameswf::tu_string shortened = name.utf8_substring(0, 17);
            strcpy(playlistName, shortened.c_str());
            int end = strlen(playlistName);
            if (playlistName[end - 1] == ' ')
                --end;
            playlistName[end++] = '.';
            playlistName[end++] = '.';
            playlistName[end++] = '.';
            playlistName[end] = 0;
        }
    }
    sprintf(formatted, volumesPlaylistFormat, playlistName);
    renderFX->SetText(volumesPlaylistValue, formatted, true);
}
