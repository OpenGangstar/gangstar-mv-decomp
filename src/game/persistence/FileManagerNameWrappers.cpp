// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/FileManager.cpp:70. See src/game/world/WCH-LICENSE.txt.

extern "C" __SIZE_TYPE__ strlen(const char*);

class FileManager {
public:
    static void StringToShortName(char* text, int length);
    static void StringToBaseName(char* text, int length);
    static void StringToBaseName(char* text);
    static void StringToShortName(char* text);
};

void FileManager::StringToBaseName(char* text)
{
    StringToBaseName(text, strlen(text));
}

void FileManager::StringToShortName(char* text)
{
    StringToShortName(text, strlen(text));
}
