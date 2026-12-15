// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp:214. See src/game/world/WCH-LICENSE.txt.
// Miami has 23 text slots (WCH 17); identifiers start at +192, strings at +284.

class MenuManager {
public:
    enum eText { TextCount = 23 };

    int getTextId(eText slot) const;
    const char* getText(eText slot) const;

private:
    unsigned char unobserved0[192];
    int textIds[TextCount];       // +192
    const char* texts[TextCount];  // +284
};

int MenuManager::getTextId(eText slot) const
{
    if (static_cast<unsigned int>(slot) < TextCount)
        return textIds[slot];
    return -1;
}

const char* MenuManager::getText(eText slot) const
{
    if (static_cast<unsigned int>(slot) < TextCount)
        return texts[slot];
    return 0;
}
