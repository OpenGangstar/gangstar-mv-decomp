// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/StringManager.cpp and StringManager.h.
// MIT notice retained in src/game/rendering/WCH-LICENSE.txt.
// Partial Miami storage view for this method. No StringManager instances are created here.
class StringManager {
    unsigned char unmodeledPrefix[8];
    void* packSheets[8][13];

    bool isPackSheetLoaded(unsigned int pack, unsigned int sheet) const;

public:
    void unloadPackSheet(unsigned int pack, unsigned int sheet);
};

void StringManager::unloadPackSheet(unsigned int pack, unsigned int sheet)
{
    if (isPackSheetLoaded(pack, sheet)) {
        char** strings = static_cast<char**>(packSheets[pack][sheet]);
        for (int index = 0; strings[index]; ++index) {
            delete[] strings[index];
            strings[index] = 0;
        }
        strings = static_cast<char**>(packSheets[pack][sheet]);
        delete[] strings;
        packSheets[pack][sheet] = 0;
    }
}
