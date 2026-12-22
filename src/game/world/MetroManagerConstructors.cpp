// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: path vector +0 and a flag +12; registers itself as
// the singleton instance.

class MetroManager {
public:
    MetroManager();

    static MetroManager* m_instance;

private:
    void* start;        // +0
    void* finish;       // +4
    void* endOfStorage; // +8
    bool active;        // +12
};

MetroManager::MetroManager() : start(0), finish(0), endOfStorage(0), active(false)
{
    m_instance = this;
}
