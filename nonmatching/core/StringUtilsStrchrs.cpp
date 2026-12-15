// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/StringManager.cpp:141. See src/game/world/WCH-LICENSE.txt.

extern "C" unsigned int strlen(const char*);

char* strchrs(char* text, const char* characters)
{
    const int textLength = strlen(text);
    const int characterCount = strlen(characters);
    for (int i = 0; i < textLength; ++i, ++text) {
        for (int j = 0; j < characterCount; ++j) {
            if (*text == characters[j])
                return text;
        }
    }
    return 0;
}
