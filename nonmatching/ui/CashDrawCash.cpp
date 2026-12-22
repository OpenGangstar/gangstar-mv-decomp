// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Cash.cpp (Cash::drawCash). See src/game/world/WCH-LICENSE.txt.
// Miami drops the unused frame-table argument, derives digit frames from the
// first digit frame (+48) and measures glyphs with an inline
// GetFrameBoundingRect width. Cash frames: '$' +92, ',' +96, '.' +100;
// alignedLeft +116.

extern "C" unsigned int strlen(const char* text);

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
    const int* GetFrameBoundingRect(int frame) const;
    int GetFrameWidth(int frame) const
    {
        return GetFrameBoundingRect(frame)[1] - GetFrameBoundingRect(frame)[0];
    }
};

class StringManager {
public:
    const char* formatAmount(int amount, bool showSign, bool showCurrency) const;
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() { return stringManager; }

private:
    unsigned char unobserved0[0x179e0];
    StringManager* stringManager;  // +0x179e0
};

class Cash {
public:
    void drawCash(int amount, int& x, int y) const;

private:
    unsigned char unobserved0[44];
    ASprite* sprite;     // +44
    int firstFrame;      // +48
    unsigned char unobserved52[40];
    int dollarFrame;     // +92
    int commaFrame;      // +96
    int periodFrame;     // +100
    unsigned char unobserved104[12];
    bool alignedLeft;    // +116
};

void Cash::drawCash(int amount, int& x, int y) const
{
    const signed char* text = reinterpret_cast<const signed char*>(
        Application::GetInstance()->GetStringManager()->formatAmount(amount, false, true));
    int length = strlen(reinterpret_cast<const char*>(text));
    int frames[32];
    int extraWidth = 0;
    int frameCount = 0;

    for (int i = 0; i < length; ++i) {
        frames[frameCount] = -1;
        if (static_cast<unsigned char>(text[i] - '0') <= 9) {
            frames[frameCount++] = firstFrame + (text[i] - '0');
        } else {
            switch (text[i]) {
            case '$':
                frames[frameCount++] = dollarFrame;
                extraWidth += sprite->GetFrameWidth(dollarFrame);
                break;
            case ',':
                frames[frameCount++] = commaFrame;
                extraWidth += sprite->GetFrameWidth(commaFrame);
                break;
            case '.':
                frames[frameCount++] = periodFrame;
                extraWidth += sprite->GetFrameWidth(periodFrame);
                break;
            case ' ':
                frames[frameCount++] = -1;
                extraWidth += 8;
                break;
            }
        }
    }

    if (!alignedLeft)
        x -= extraWidth;
    for (int i = 0; i < frameCount; ++i) {
        int frame = frames[i];
        if (frame != -1) {
            sprite->PaintFrame(frame, x, y, 0);
            x += sprite->GetFrameWidth(frame);
        } else {
            x += 8;
        }
    }
}
