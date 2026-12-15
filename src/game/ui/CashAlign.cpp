// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Cash.cpp:104. See src/game/world/WCH-LICENSE.txt.
// Miami offsets: x +108, left-aligned flag +116.

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
};

class Cash {
public:
    void AlignRight();
    void AlignLeft();

private:
    void align(bool left)
    {
        alignedLeft = left;
        int width;
        int height;
        Application::GetInstance()->GetScreenDimensions(width, height);
        x = width - x;
    }

    unsigned char unobserved0[108];
    int x;             // +108
    unsigned char unobserved112[4];
    bool alignedLeft;  // +116
};

void Cash::AlignRight()
{
    align(false);
}

void Cash::AlignLeft()
{
    align(true);
}
