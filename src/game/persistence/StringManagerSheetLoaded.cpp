// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/StringManager.cpp:68. See src/game/world/WCH-LICENSE.txt.
// Partial Miami storage view: eight packs of thirteen sheets at +8.

class StringManager {
    unsigned char unmodeledPrefix[8];
    void* packSheets[8][13];

public:
    bool isPackSheetLoaded(unsigned int pack, unsigned int sheet) const;
};

bool StringManager::isPackSheetLoaded(unsigned int pack, unsigned int sheet) const
{
    return packSheets[pack][sheet] != 0;
}
