// Reconstructed from Miami retail assembly.
// Partial Miami ABI view; offsets are observed in the Miami bodies.
struct ThrowState {
    unsigned char unknown0[8];
    int timer; // +8
};

class CControlManager {
public:
    bool isInTransition();
    int getThrowTimer();

private:
    unsigned char unknown0[4];
    ThrowState* throwState; // +4 (also the first control handler slot)
    unsigned char unknown8[20];
    int transitionState;    // +28
};

bool CControlManager::isInTransition()
{
    return transitionState != 3;
}

int CControlManager::getThrowTimer()
{
    return throwState->timer;
}
