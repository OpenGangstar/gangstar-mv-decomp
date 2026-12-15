// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/StringManager.cpp:73. See src/game/world/WCH-LICENSE.txt.
// Partial Miami storage view: current pack at +4 and eight packs of
// thirteen sheets at +8. Miami strips accents from pack 1 strings.

char* removeAccent(char* text);

class StringManager {
public:
    virtual ~StringManager();
    int loadPack(unsigned int pack);
    int loadPackSheet(unsigned int pack, unsigned int sheet);
    bool isPackLoaded(unsigned int pack) const;
    bool isPackSheetLoaded(unsigned int pack, unsigned int sheet) const;
    int getNumberOfLoadedPack() const;
    bool switchPack(unsigned int pack);
    void unloadPack(unsigned int pack);
    void unloadPackSheet(unsigned int pack, unsigned int sheet);
    const char* getString(int id) const;

private:
    unsigned int currentPack;  // +4
    void* packSheets[8][13];   // +8
};

int StringManager::getNumberOfLoadedPack() const
{
    int count = 0;
    for (unsigned int pack = 0; pack < 8; ++pack)
        count += isPackLoaded(pack);
    return count;
}

bool StringManager::switchPack(unsigned int pack)
{
    if (isPackLoaded(pack)) {
        currentPack = pack;
        return true;
    }
    return false;
}

void StringManager::unloadPack(unsigned int pack)
{
    if (isPackLoaded(pack)) {
        for (unsigned int sheet = 0; sheet < 13; ++sheet)
            unloadPackSheet(pack, sheet);
    }
}

const char* StringManager::getString(int id) const
{
    const unsigned int sheet = (static_cast<unsigned int>(id) >> 12) & 15u;
    const int index = id & 0xfff;
    if (!isPackSheetLoaded(currentPack, sheet))
        const_cast<StringManager*>(this)->loadPackSheet(currentPack, sheet);
    if (currentPack == 1)
        return removeAccent(static_cast<char* const*>(packSheets[currentPack][sheet])[index]);
    return static_cast<char* const*>(packSheets[currentPack][sheet])[index];
}

int StringManager::loadPack(unsigned int pack)
{
    if (!isPackLoaded(pack))
        loadPackSheet(pack, 0);
    return 0;
}
