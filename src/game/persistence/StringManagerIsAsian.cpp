// Reconstructed from Miami retail assembly.
// StringManager::isAsian(int) is a retail external; current pack at +4.

class StringManager {
public:
    virtual ~StringManager();
    static bool isAsian(int language);
    bool isAsian() const;

private:
    unsigned int currentPack; // +4
};

bool StringManager::isAsian() const
{
    return isAsian(currentPack);
}
