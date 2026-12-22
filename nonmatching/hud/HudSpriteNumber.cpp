// Reconstructed from Miami retail assembly.
// displayNumberWithHUDSprite<T> prints a (non-negative) value with the HUD
// sprite's digit frames (66..75; any other character uses frame 76). A
// negative x/y places the text 4 pixels from the left/top edge, zero
// centres it, a positive value places it 4 pixels from the right/bottom
// edge.

extern "C" int sprintf(char* buffer, const char* format, ...);

struct SpriteBounds {
    int left, right, top, bottom;
};

class ASprite {
public:
    const SpriteBounds& GetFrameBoundingRect(int frame) const;
    void PaintFrame(int frame, int x, int y, int flags) const;
    int GetFrameWidth(int frame) const { return GetFrameBoundingRect(frame).right - GetFrameBoundingRect(frame).left; }
    int GetFrameHeight(int frame) const { return GetFrameBoundingRect(frame).bottom - GetFrameBoundingRect(frame).top; }
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    unsigned char unobserved0[36];
    ASprite* m_sprite;  // +36
};

template <class T>
void displayNumberWithHUDSprite(T value, int x, int y, const char* format)
{
    static const int frames[] = {66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76};
    char text[12];
    ASprite* sprite = CHudManager::s_hudManager->m_sprite;
    if (!sprite)
        return;
    T number = value < 0 ? 0 : value;
    if (format)
        sprintf(text, format, number);
    else
        sprintf(text, "%i", number);

    // The screen size is fetched into the final position variables.
    int posX;
    int posY;
    Application::GetInstance()->GetScreenDimensions(posX, posY);

    if (y < 0)
        posY = 4;
    else if (y == 0)
        posY = (posY - sprite->GetFrameHeight(frames[0])) / 2;
    else {
        int height = sprite->GetFrameHeight(frames[0]);
        posY = posY - 4 - height;
    }

    int width = 0;
    for (int i = 0; text[i]; ++i) {
        int frame = (unsigned char)(text[i] - '0') <= 9 ? frames[(signed char)text[i] - '0'] : 76;
        width += sprite->GetFrameWidth(frame);
    }

    if (x < 0)
        posX = 4;
    else if (x != 0)
        posX = posX - 4 - width;
    else
        posX = (posX - width) / 2;

    for (int i = 0; text[i]; ++i) {
        int frame = (unsigned char)(text[i] - '0') <= 9 ? frames[(signed char)text[i] - '0'] : 76;
        sprite->PaintFrame(frame, posX, posY, 0);
        posX += sprite->GetFrameWidth(frame);
    }
}

template void displayNumberWithHUDSprite<int>(int value, int x, int y, const char* format);
template void displayNumberWithHUDSprite<unsigned int>(unsigned int value, int x, int y, const char* format);
template void displayNumberWithHUDSprite<float>(float value, int x, int y, const char* format);
