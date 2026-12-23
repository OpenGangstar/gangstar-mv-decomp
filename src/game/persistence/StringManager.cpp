// StringManager.cpp: one source for the retail translation unit StringManager.cpp
// (STT_FILE #15944), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (StringManagerPacks.cpp, StringManagerPackQueries.cpp,
// StringManagerIsAsian.cpp, StringManagerSheetLoaded.cpp,
// StringManagerUnloadPackSheet.cpp, ../core/StringUtils.cpp and
// ../core/RemoveAccent.cpp) and pool work from StringManagerHelpers.cpp,
// StringManagerIsURL.cpp, StringManagerConstructors.cpp and
// StringManagerDestructors.cpp on one class view. Functions appear in retail address
// order. ~StringManager is the key function, so the StringManager vtable is emitted
// here, as in retail. Not defined here yet: formatAmount and loadPackSheet
// (see StringManagerFormatAndLoad.md in nonmatching/persistence).
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/StringManager.cpp and StringManager.h. MIT notice retained in
// src/game/world/WCH-LICENSE.txt. Miami differences are reconstructed from Miami
// retail assembly: isAsian(int) covers languages 5..7, pack 1 strings have their
// accents stripped, and removeAccent replaces UTF-8 upper-case accented letters (lead
// byte 0xC3) with their plain ASCII letter in place, comparing signed bytes.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

extern "C" {
unsigned int strlen(const char*);
int strcmp(const char* left, const char* right);
char* strcat(char* destination, const char* source);
char* strcpy(char* destination, const char* source);
char* strstr(const char* haystack, const char* needle);
void* memset(void* destination, int value, unsigned int size);
}

char* removeAccent(char* str);

class StringManager {
public:
    StringManager();
    virtual ~StringManager();

    const char* getFontName() const;
    static bool isAsian(int language);
    bool isAsian() const;
    bool isPackLoaded(unsigned int pack) const;
    bool isPackSheetLoaded(unsigned int pack, unsigned int sheet) const;
    int getNumberOfLoadedPack() const;
    bool switchPack(unsigned int pack);
    static void formatURL(const char* text, char* output);
    static bool isURL(const char* text);
    static int GetLanguagePackId(const char* language);
    int loadPack(unsigned int pack);
    int loadPackSheet(unsigned int pack, unsigned int sheet);
    void unloadPack(unsigned int pack);
    void unloadPackSheet(unsigned int pack, unsigned int sheet);
    const char* getString(int id) const;

private:
    unsigned int currentPack;  // +4, also the language
    void* packSheets[8][13];   // +8
};

// Retail merged these literals with the rest of the TU's strings, so each one is a
// named array with its own section, placed at its retail address.
static const char kFontJapanese[] = "font_japanese.ttf";
static const char kFontKorean[] = "font_korean.ttf";
static const char kFontLatin[] = "font_latin.ttf";
static const char kFontChinese[] = "font_chinese.ttf";
static const char kUrlFontOpen[] = "<font color=\"#2040FF\">";
static const char kFontClose[] = "</font>";
static const char kHttp[] = "http://";

// The language codes; retail pools some of them into the tails of other files' strings.
static const char kEnglish[] = "en";
static const char kFrench[] = "fr";
static const char kSpanish[] = "es";
static const char kGerman[] = "de";
static const char kItalian[] = "it";
static const char kJapanese[] = "ja";
static const char kChinese[] = "zh";
static const char kKorean[] = "ko";

const char* StringManager::getFontName() const
{
    if (currentPack == 5)
        return kFontJapanese;
    if (currentPack == 6)
        return kFontKorean;
    const char* latin = kFontLatin;
    if (currentPack == 7)
        return kFontChinese;
    return latin;
}

bool StringManager::isAsian(int language)
{
    return language >= 5 && language <= 7;
}

bool StringManager::isAsian() const
{
    return isAsian(currentPack);
}

bool StringManager::isPackLoaded(unsigned int pack) const
{
    return packSheets[pack][0] != 0;
}

bool StringManager::isPackSheetLoaded(unsigned int pack, unsigned int sheet) const
{
    return packSheets[pack][sheet] != 0;
}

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

// Wraps the text in the link colour tag.
void StringManager::formatURL(const char* text, char* output)
{
    strcpy(output, kUrlFontOpen);
    strcat(output, text);
    strcat(output, kFontClose);
}

bool StringManager::isURL(const char* text)
{
    return strstr(text, kHttp) != 0;
}

void strRev(char* text)
{
    char* end = text + strlen(text) - 1;
    char* start = text;
    while (start < end) {
        const char value = *start;
        *start++ = *end;
        *end-- = value;
    }
}

char* strchrs(char* text, const char* characters)
{
    const int textLength = strlen(text);
    const int characterCount = strlen(characters);
    for (int i = 0; i < textLength; ++i) {
        for (int j = 0; j < characterCount; ++j) {
            if (text[i] == characters[j])
                return &text[i];
        }
    }
    return 0;
}

// The constructor marks no pack as current and clears the 416-byte sheet table.
StringManager::StringManager()
    : currentPack(-1)
{
    memset(packSheets, 0, sizeof(packSheets));
}

char* removeAccent(char* str)
{
    signed char* text = reinterpret_cast<signed char*>(str);
    for (int i = 0; text[i] != 0 && text[i + 1] != 0; i++) {
        if (text[i] == -61 && text[i + 1] == -126) {  // A circumflex
            text[i] = 'A';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -128) {  // A grave
            text[i] = 'A';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -119) {  // E acute
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -120) {  // E grave
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -117) {  // E diaeresis
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -118) {  // E circumflex
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -114) {  // I circumflex
            text[i] = 'I';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -113) {  // I diaeresis
            text[i] = 'I';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -108) {  // O circumflex
            text[i] = 'O';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -103) {  // U grave
            text[i] = 'U';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -101) {  // U circumflex
            text[i] = 'U';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -121) {  // C cedilla
            text[i] = 'C';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
    }
    return str;
}

// Maps a two-letter language code to its pack; unknown codes mean English.
int StringManager::GetLanguagePackId(const char* language)
{
    char code[3];
    code[2] = 0;
    code[0] = language[0];
    code[1] = language[1];
    if (strcmp(kEnglish, code) == 0)
        return 0;
    if (strcmp(kFrench, code) == 0)
        return 1;
    if (strcmp(kSpanish, code) == 0)
        return 3;
    if (strcmp(kGerman, code) == 0)
        return 2;
    if (strcmp(kItalian, code) == 0)
        return 4;
    if (strcmp(kJapanese, code) == 0)
        return 5;
    if (strcmp(kChinese, code) == 0)
        return 7;
    if (strcmp(kKorean, code) == 0)
        return 6;
    return 0;
}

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

void StringManager::unloadPack(unsigned int pack)
{
    if (isPackLoaded(pack)) {
        for (unsigned int sheet = 0; sheet < 13; ++sheet)
            unloadPackSheet(pack, sheet);
    }
}

// Destruction unloads all eight string packs.
StringManager::~StringManager()
{
    for (unsigned int pack = 0; pack < 8; ++pack)
        unloadPack(pack);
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
