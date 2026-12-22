// Reconstructed from Miami retail assembly.
// Application::suspendGame and Application::resumeGame.

extern bool gIsSuspended;

class Application {
public:
    void suspendGame();
    void resumeGame();
};

void Application::suspendGame()
{
    gIsSuspended = true;
}

void Application::resumeGame()
{
    gIsSuspended = false;
}
