// Widgets::Volumes::Show and Hide. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami drops the low-FPS music preview and the iPod initialisation.

class RenderFX {
public:
    void SetVisible(const char* name, bool visible);
};

class SoundManager {
public:
    static SoundManager* getInstance();
    bool canUseIPod() const;
    void useIPodRadio();
    void useBuiltInRadio();
    void setPlaylist(int playlist);
};

class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent();
    virtual void UpdateLocalization();  // 24

protected:
    void* character;     // 4
    RenderFX* renderFX;  // 8
    void* listener;      // 12
    bool visible;        // 16
    bool enabled;        // 17
};

namespace Widgets {

class Volumes : public MenuWidget {
public:
    virtual ~Volumes();
    virtual void Show();
    virtual void Hide(bool animate);

    static int s_playlist;

private:
    int selectedPlaylist;  // 20
};

static const char volumesPlaylistPath[] = "widgetVolumes.playlist";

void Volumes::Show()
{
    MenuWidget::Show();
    selectedPlaylist = s_playlist;
    renderFX->SetVisible(volumesPlaylistPath, SoundManager::getInstance()->canUseIPod());
    UpdateLocalization();
}

void Volumes::Hide(bool animate)
{
    if (selectedPlaylist != s_playlist) {
        if (s_playlist == -2) {
            SoundManager::getInstance()->useBuiltInRadio();
        } else {
            SoundManager::getInstance()->useIPodRadio();
            SoundManager::getInstance()->setPlaylist(s_playlist);
        }
    }
    MenuWidget::Hide(animate);
}

}  // namespace Widgets
