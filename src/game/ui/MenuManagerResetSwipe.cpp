// MenuManager::resetSwipe, reconstructed from Miami retail assembly.

class MenuManager {
public:
    static void resetSwipe();

    static int s_swipeDistance;
    static int s_swipeDistanceY;
    static int s_swipeCycles;
    static int s_swipeLastPosition;
    static int s_swipeLastPositionY;
};

void MenuManager::resetSwipe()
{
    s_swipeDistance = -1;
    s_swipeDistanceY = -1;
    s_swipeCycles = -1;
    s_swipeLastPosition = -1;
    s_swipeLastPositionY = -1;
}
