// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/StringManager.cpp:63. See src/game/world/WCH-LICENSE.txt.
// Partial Miami storage view: eight packs of thirteen sheets at +8.
// isAsian(int) is reconstructed from Miami retail: languages 5..7.

class StringManager {
public:
    bool isPackLoaded(unsigned int pack) const;
    static bool isAsian(int language);

private:
    unsigned int unknown0;    // +0
    unsigned int currentPack; // +4
    void* packSheets[8][13];  // +8
};

bool StringManager::isAsian(int language)
{
    return language >= 5 && language <= 7;
}

bool StringManager::isPackLoaded(unsigned int pack) const
{
    return packSheets[pack][0] != 0;
}
