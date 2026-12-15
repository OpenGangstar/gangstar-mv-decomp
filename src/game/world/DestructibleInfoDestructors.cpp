// Reconstructed from Miami retail assembly.
// Separate unit: the linked verifier binds Deinit as an external call.

class DestructibleInfo {
public:
    ~DestructibleInfo();
    void Deinit();
};

DestructibleInfo::~DestructibleInfo()
{
    Deinit();
}
