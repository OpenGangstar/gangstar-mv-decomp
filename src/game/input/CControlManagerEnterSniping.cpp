// Reconstructed from Miami retail assembly. Sniping is entered through the
// deferred CControlManager::enter path with mode 3.

class CControlManager {
public:
    void enter(int mode);
    void enterSniping(bool changeCamera);

private:
    unsigned char unobserved0[26];
    bool changeCamera;  // +26
    bool sniping;       // +27
};

void CControlManager::enterSniping(bool camera)
{
    changeCamera = camera;
    sniping = true;
    enter(3);
}
