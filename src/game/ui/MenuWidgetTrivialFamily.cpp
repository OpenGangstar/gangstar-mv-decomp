// Reconstructed from Miami retail assembly.

class MenuState;

class MenuWidget {
public:
    void Show();
    MenuState* GetListener();

protected:
    void* vtable;          // +0
    void* character;       // +4
    void* renderFX;        // +8
    MenuState* listener;   // +12
    unsigned char unobserved16[4];
};

namespace Widgets {

class Mission : public MenuWidget {
public:
    bool Available() const;

private:
    unsigned char unobserved20[8];
    bool available;  // +28
};

class Arrows : public MenuWidget {
public:
    void ResetCurrentPage();

private:
    int pageCount;    // +20
    int currentPage;  // +24
};

class About : public MenuWidget {
public:
    const char* GetURL() const;

private:
    unsigned char unobserved20[124];
    const char* url;  // +144
};

class BlackTopBar : public MenuWidget {
public:
    void Show();
};

}  // namespace Widgets

MenuState* MenuWidget::GetListener()
{
    return listener;
}

bool Widgets::Mission::Available() const
{
    return available;
}

void Widgets::Arrows::ResetCurrentPage()
{
    currentPage = 0;
}

const char* Widgets::About::GetURL() const
{
    return url;
}

void Widgets::BlackTopBar::Show()
{
    MenuWidget::Show();
}
